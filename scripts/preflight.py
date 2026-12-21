#!/usr/bin/env python3
"""Typst Universe preflight & isolated template compilation checker for modern-cqu-thesis."""

from __future__ import annotations

import fnmatch
import glob
import os
import shutil
import subprocess
import sys
import tempfile
import tomllib
from pathlib import Path

from PIL import Image

REPO_ROOT = Path(__file__).resolve().parent.parent
MAX_THUMBNAIL_BYTES = 3 * 1024 * 1024  # 3 MiB
MIN_THUMBNAIL_PX = 1080
MAX_BUNDLE_BYTES = 5 * 1024 * 1024  # 5 MiB safety ceiling for lean Universe package


def fail(msg: str) -> None:
    print(f"[PREFLIGHT FAIL] {msg}", file=sys.stderr)
    sys.exit(1)


def info(msg: str) -> None:
    print(f"[PREFLIGHT] {msg}")


def parse_semver_tuple(ver: str) -> tuple[int, ...]:
    parts = []
    for chunk in ver.strip().split("."):
        digits = "".join(ch for ch in chunk if ch.isdigit())
        parts.append(int(digits) if digits else 0)
    return tuple(parts)


def is_excluded(rel_posix: str, patterns: list[str]) -> bool:
    for pat in patterns:
        pat_norm = pat.removeprefix("./")
        if pat_norm.endswith("/**"):
            prefix = pat_norm[:-3]
            if rel_posix == prefix or rel_posix.startswith(prefix + "/"):
                return True
        elif fnmatch.fnmatch(rel_posix, pat_norm):
            return True
        elif "/" not in pat_norm and fnmatch.fnmatch(Path(rel_posix).name, pat_norm):
            return True
    return False


def discover_fandol_font_paths() -> list[str]:
    candidates: list[str] = []
    env_paths = os.environ.get("TYPST_FONT_PATHS", "")
    if env_paths:
        for p in env_paths.split(os.pathsep):
            if p and Path(p).is_dir():
                candidates.append(p)

    patterns = [
        "/Library/TeX/Root/texmf-dist/fonts/opentype/public/fandol",
        "/Library/TeX/Root/texmf-dist/fonts/opentype/public/tex-gyre",
        "/Library/TeX/Root/texmf-dist/fonts/opentype/public/newcomputermodern",
        "/usr/local/texlive/*/texmf-dist/fonts/opentype/public/fandol",
        "/usr/local/texlive/*/texmf-dist/fonts/opentype/public/tex-gyre",
        "/usr/local/texlive/*/texmf-dist/fonts/opentype/public/newcomputermodern",
        "/usr/share/texlive/texmf-dist/fonts/opentype/public/fandol",
        "/usr/share/texlive/texmf-dist/fonts/opentype/public/tex-gyre",
        "/usr/share/texlive/texmf-dist/fonts/opentype/public/newcomputermodern",
        "/usr/share/texmf/fonts/opentype/public/tex-gyre",
        "/usr/share/fonts/opentype/tex-gyre",
        "/usr/share/fonts/opentype/fandol",
    ]
    for pat in patterns:
        for match in sorted(glob.glob(pat)):
            if Path(match).is_dir() and match not in candidates:
                candidates.append(match)
    return candidates


def has_required_fandol_fonts(font_paths: list[str], ignore_system: bool) -> bool:
    cmd = ["typst", "fonts"]
    if ignore_system:
        cmd.append("--ignore-system-fonts")
    for fp in font_paths:
        cmd.extend(["--font-path", fp])
    proc = subprocess.run(cmd, capture_output=True, text=True, check=False)
    if proc.returncode != 0:
        return False
    families = {line.strip() for line in proc.stdout.splitlines() if line.strip()}
    required = {"FandolSong", "FandolHei", "FandolKai", "FandolFang R", "TeX Gyre Termes", "TeX Gyre Heros"}
    return required.issubset(families)


def check_manifest() -> dict:
    toml_path = REPO_ROOT / "typst.toml"
    if not toml_path.is_file():
        fail("Missing typst.toml at repository root")

    with toml_path.open("rb") as f:
        data = tomllib.load(f)

    pkg = data.get("package")
    if not isinstance(pkg, dict):
        fail("Missing [package] section in typst.toml")

    required_pkg = ("name", "version", "entrypoint", "authors", "license", "description", "compiler", "categories")
    for key in required_pkg:
        val = pkg.get(key)
        if not val:
            fail(f"Missing or empty [package].{key} in typst.toml")

    if pkg["name"] != "modern-cqu-thesis":
        fail(f"Unexpected package name: {pkg['name']!r}")
    if pkg["license"] != "MIT":
        fail(f"Expected MIT license in typst.toml, got {pkg['license']!r}")
    if parse_semver_tuple(str(pkg["compiler"])) < (0, 14, 0):
        fail(f"Compiler requirement {pkg['compiler']!r} must be >= 0.14.0")
    if not isinstance(pkg.get("authors"), list) or not pkg["authors"]:
        fail("[package].authors must be a non-empty array")
    if not isinstance(pkg.get("categories"), list) or "thesis" not in pkg["categories"]:
        fail("[package].categories must contain 'thesis'")

    entrypoint = REPO_ROOT / pkg["entrypoint"]
    if not entrypoint.is_file():
        fail(f"Missing package entrypoint: {pkg['entrypoint']}")

    tpl = data.get("template")
    if not isinstance(tpl, dict):
        fail("Missing [template] section in typst.toml")

    for key in ("path", "entrypoint", "thumbnail"):
        if not tpl.get(key):
            fail(f"Missing or empty [template].{key} in typst.toml")

    tpl_dir = REPO_ROOT / tpl["path"]
    tpl_entry = tpl_dir / tpl["entrypoint"]
    thumb_path = REPO_ROOT / tpl["thumbnail"]
    if not tpl_dir.is_dir():
        fail(f"Missing [template].path directory: {tpl['path']}")
    if not tpl_entry.is_file():
        fail(f"Missing template entrypoint: {tpl_entry.relative_to(REPO_ROOT)}")
    if not thumb_path.is_file():
        fail(f"Missing template thumbnail: {tpl['thumbnail']}")

    info(f"typst.toml validated: {pkg['name']} v{pkg['version']} (compiler >= {pkg['compiler']})")
    return data


def check_license_and_assets() -> None:
    lic_path = REPO_ROOT / "LICENSE"
    if not lic_path.is_file():
        fail("Missing LICENSE file")
    lic_text = lic_path.read_text(encoding="utf-8")
    if "MIT License" not in lic_text:
        fail("LICENSE must contain MIT License text")
    if "cqu-emblem.png" not in lic_text or "Chongqing University" not in lic_text:
        fail("LICENSE must explicitly document Chongqing University trademark / cqu-emblem.png exclusion")

    emblem_path = REPO_ROOT / "assets" / "cqu-emblem.png"
    assets_readme = REPO_ROOT / "assets" / "README.md"
    if not emblem_path.is_file():
        fail("Missing assets/cqu-emblem.png")
    if not assets_readme.is_file():
        fail("Missing assets/README.md")
    readme_text = assets_readme.read_text(encoding="utf-8")
    if "cqu-emblem.png" not in readme_text or "Chongqing University" not in readme_text:
        fail("assets/README.md must document cqu-emblem.png provenance and trademark exclusion")

    info("LICENSE and assets/README.md trademark notices verified")


def check_thumbnail(thumb_rel: str) -> None:
    thumb_path = REPO_ROOT / thumb_rel
    size_bytes = thumb_path.stat().st_size
    if size_bytes > MAX_THUMBNAIL_BYTES:
        fail(f"Thumbnail {thumb_rel} is {size_bytes} bytes (> 3 MiB limit)")
    with Image.open(thumb_path) as img:
        w, h = img.size
    if min(w, h) < MIN_THUMBNAIL_PX:
        fail(f"Thumbnail {thumb_rel} dimensions {w}x{h} below {MIN_THUMBNAIL_PX}px minimum side")
    info(f"Thumbnail {thumb_rel} verified: {w}x{h} px, {size_bytes / 1024:.1f} KiB")


def check_excludes_and_collect_bundle(manifest: dict) -> list[Path]:
    excludes = manifest["package"].get("exclude", [])
    if not isinstance(excludes, list):
        fail("[package].exclude must be an array of glob strings")
    if not any(pat.removeprefix("./").rstrip("/") in ("build", "build/**") for pat in excludes):
        fail("[package].exclude in typst.toml must exclude build/** (or build) to prevent rendered artifact leakage")

    included: list[Path] = []
    excluded_rel: set[str] = set()

    for path in sorted(REPO_ROOT.rglob("*")):
        if not path.is_file():
            continue
        rel = path.relative_to(REPO_ROOT).as_posix()
        if is_excluded(rel, excludes):
            excluded_rel.add(rel)
        else:
            included.append(path)

    included_rel = {p.relative_to(REPO_ROOT).as_posix() for p in included}
    must_include = [
        "typst.toml",
        "LICENSE",
        "README.md",
        manifest["package"]["entrypoint"],
        manifest["template"]["thumbnail"],
        f"{manifest['template']['path']}/{manifest['template']['entrypoint']}",
        f"{manifest['template']['path']}/refs.bib",
        "assets/cqu-emblem.png",
        "assets/README.md",
    ]
    for req in must_include:
        if req not in included_rel:
            fail(f"Required package file was excluded by typst.toml exclude globs: {req}")

    if not any(r.startswith("src/") and r.endswith(".typ") for r in included_rel):
        fail("No src/*.typ files included in bundle")

    for dev_prefix in ("tests/", "docs/", "examples/", "scripts/", ".github/", ".git/", "build/"):
        leaked = [r for r in included_rel if r.startswith(dev_prefix)]
        if leaked:
            fail(f"Dev/CI files leaked past exclude globs: {leaked[:5]}")

    leaked_pdfs = [r for r in included_rel if r.endswith(".pdf")]
    if leaked_pdfs:
        fail(f"PDF files leaked past exclude globs: {leaked_pdfs}")

    total_bytes = sum(p.stat().st_size for p in included)
    if total_bytes > MAX_BUNDLE_BYTES:
        fail(f"Included package bundle too large: {total_bytes / (1024 * 1024):.2f} MiB")

    info(f"Exclude rules verified: {len(included)} files included, {total_bytes / 1024:.1f} KiB total")
    return included


def run_isolated_template_compile(manifest: dict, included_files: list[Path]) -> None:
    pkg = manifest["package"]
    tpl = manifest["template"]
    pkg_name = pkg["name"]
    pkg_version = pkg["version"]
    tpl_entry_rel = Path(tpl["path"]) / tpl["entrypoint"]

    tpl_text = (REPO_ROOT / tpl_entry_rel).read_text(encoding="utf-8")
    expected_import = f"@preview/{pkg_name}:{pkg_version}"
    if expected_import not in tpl_text:
        fail(f"{tpl_entry_rel} must import {expected_import} (found no matching import)")

    font_paths = discover_fandol_font_paths()
    can_ignore_sys = has_required_fandol_fonts(font_paths, ignore_system=True)

    with tempfile.TemporaryDirectory(prefix="cqu_preflight_") as tmp:
        tmp_root = Path(tmp)
        pkg_root = tmp_root / "packages"
        pkg_dest = pkg_root / "preview" / pkg_name / pkg_version
        for src_file in included_files:
            rel = src_file.relative_to(REPO_ROOT)
            dest = pkg_dest / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src_file, dest)

        user_proj = tmp_root / "user_project"
        shutil.copytree(REPO_ROOT / tpl["path"], user_proj)
        entry_file = user_proj / tpl["entrypoint"]

        # 1. Default font-set=auto isolated build (0 errors, 0 non-font warnings)
        out_auto = tmp_root / "template_auto.pdf"
        cmd_auto = [
            "typst",
            "compile",
            "--package-path",
            str(pkg_root),
            str(entry_file),
            str(out_auto),
        ]
        res_auto = subprocess.run(cmd_auto, capture_output=True, text=True, check=False)
        if res_auto.returncode != 0:
            fail(f"Isolated template compile (font-set=auto) failed:\n{res_auto.stderr}")
        non_font_warns = [
            line
            for line in res_auto.stderr.splitlines()
            if "warning:" in line and "unknown font family" not in line
        ]
        if non_font_warns:
            fail("Isolated template compile (font-set=auto) emitted non-font warnings:\n" + "\n".join(non_font_warns))
        info("Isolated template compile (font-set=auto) passed with 0 errors and 0 non-font warnings")

        # 2. Pure open-source font-set=fandol isolated build (0 errors, 0 warnings)
        out_fandol = tmp_root / "template_fandol.pdf"
        cmd_fandol = [
            "typst",
            "compile",
            "--package-path",
            str(pkg_root),
            "--input",
            "font-set=fandol",
        ]
        if can_ignore_sys:
            cmd_fandol.append("--ignore-system-fonts")
        for fp in font_paths:
            cmd_fandol.extend(["--font-path", fp])
        cmd_fandol.extend([str(entry_file), str(out_fandol)])

        res_fandol = subprocess.run(cmd_fandol, capture_output=True, text=True, check=False)
        if res_fandol.returncode != 0:
            fail(f"Isolated template compile (font-set=fandol) failed:\n{res_fandol.stderr}")
        if "warning:" in res_fandol.stderr:
            fail(f"Isolated template compile (font-set=fandol) emitted warnings:\n{res_fandol.stderr}")

        # Verify pdftotext extraction on compiled template PDF
        if shutil.which("pdftotext"):
            txt = subprocess.run(["pdftotext", str(out_fandol), "-"], capture_output=True, text=True, check=False)
            if txt.returncode != 0 or len(txt.stdout.strip()) < 200 or "重庆大学" not in txt.stdout:
                fail("pdftotext verification on compiled template PDF failed or extracted insufficient text")

        info("Isolated template compile (font-set=fandol) passed with 0 errors and 0 warnings")


def main() -> int:
    manifest = check_manifest()
    check_license_and_assets()
    check_thumbnail(manifest["template"]["thumbnail"])
    included = check_excludes_and_collect_bundle(manifest)
    run_isolated_template_compile(manifest, included)
    info("ALL PREFLIGHT CHECKS PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
