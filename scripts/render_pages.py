#!/usr/bin/env python3
"""Render PDF & page-by-page PNGs (150 ppi + 250 ppi thumbnail) and audit blank pages."""

from __future__ import annotations

import argparse
import glob
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
from dataclasses import dataclass
from pathlib import Path

from PIL import Image

REPO_ROOT = Path(__file__).resolve().parent.parent
OUT_ROOT = REPO_ROOT / "build" / "rendered"


@dataclass
class SuiteSpec:
    name: str
    entry: Path
    inputs: dict[str, str]
    twoside: bool
    is_template: bool = False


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


def get_pdf_page_count(pdf_path: Path) -> int:
    if shutil.which("pdfinfo"):
        proc = subprocess.run(["pdfinfo", str(pdf_path)], capture_output=True, text=True, check=False)
        if proc.returncode == 0:
            m = re.search(r"^Pages:\s+(\d+)", proc.stdout, re.MULTILINE)
            if m:
                return int(m.group(1))
    # Fallback: count form feeds from pdftotext
    proc = subprocess.run(["pdftotext", str(pdf_path), "-"], capture_output=True, text=True, check=True)
    return proc.stdout.count("\f")


def audit_pdf_pages(pdf_path: Path, page_count: int, twoside: bool) -> dict:
    blank_pages: list[int] = []
    non_empty_pages: list[int] = []
    errors: list[str] = []

    for p in range(1, page_count + 1):
        proc = subprocess.run(
            ["pdftotext", "-f", str(p), "-l", str(p), str(pdf_path), "-"],
            capture_output=True,
            text=False,
            check=True,
        )
        # Strip form-feed and whitespace to check whether any glyph/header/footer leaked
        cleaned = proc.stdout.replace(b"\x0c", b"").strip()
        if len(cleaned) == 0:
            blank_pages.append(p)
            if not twoside:
                errors.append(f"Unexpected blank page {p} in single-sided (twoside=false) PDF")
            elif p % 2 == 1:
                errors.append(f"Unexpected blank ODD page {p} in twoside=true PDF")
        else:
            non_empty_pages.append(p)

    return {
        "page_count": page_count,
        "blank_even_pages": blank_pages,
        "non_empty_page_count": len(non_empty_pages),
        "errors": errors,
    }


def prepare_temp_package(tmp_root: Path) -> Path:
    manifest = tomllib.loads((REPO_ROOT / "typst.toml").read_text(encoding="utf-8"))
    pkg = manifest["package"]
    pkg_root = tmp_root / "packages"
    pkg_dest = pkg_root / "preview" / pkg["name"] / pkg["version"]
    pkg_dest.mkdir(parents=True, exist_ok=True)
    for item in ("typst.toml", "LICENSE", "README.md", pkg["entrypoint"], "thumbnail.png"):
        src = REPO_ROOT / item
        if src.is_file():
            shutil.copy2(src, pkg_dest / item)
    for subdir in ("src", "assets"):
        src_dir = REPO_ROOT / subdir
        if src_dir.is_dir():
            shutil.copytree(src_dir, pkg_dest / subdir)
    return pkg_root


def build_cmd_base(font_set: str, font_paths: list[str], pkg_root: Path | None = None) -> list[str]:
    cmd = ["typst", "compile"]
    if pkg_root is not None:
        cmd.extend(["--package-path", str(pkg_root)])
    else:
        cmd.extend(["--root", str(REPO_ROOT)])
    for fp in font_paths:
        cmd.extend(["--font-path", fp])
    cmd.extend(["--input", f"font-set={font_set}"])
    return cmd


def main() -> int:
    parser = argparse.ArgumentParser(description="Export PDF/PNGs and audit twoside blank pages.")
    parser.add_argument("--font-set", default="fandol", help="Font preset to pass via sys.inputs.font-set (default: fandol)")
    parser.add_argument("--ppi", type=int, default=150, help="PNG render DPI for suite pages (default: 150)")
    parser.add_argument("--thumb-ppi", type=int, default=250, help="PNG render DPI for thumbnail (default: 250)")
    parser.add_argument("--write-thumbnail", action="store_true", help="Also overwrite root thumbnail.png at --thumb-ppi")
    args = parser.parse_args()

    if not shutil.which("typst") or not shutil.which("pdftotext"):
        print("[RENDER FAIL] Both `typst` and `pdftotext` must be installed on PATH", file=sys.stderr)
        return 1

    font_paths = discover_fandol_font_paths()
    OUT_ROOT.mkdir(parents=True, exist_ok=True)

    suites = [
        SuiteSpec(
            name="template",
            entry=REPO_ROOT / "template" / "main.typ",
            inputs={},
            twoside=True,
            is_template=True,
        ),
        SuiteSpec(
            name="bachelor_science_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "bachelor", "category": "science", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="bachelor_humanities_oneside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "bachelor", "category": "humanities", "twoside": "false"},
            twoside=False,
        ),
        SuiteSpec(
            name="master_academic_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "master", "category": "academic", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="master_prof_eng_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "master", "category": "professional", "engineering": "true", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="master_humanities_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "master", "category": "academic", "discipline-category": "humanities", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="doctor_academic_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "doctor", "category": "academic", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="doctor_anonymous_twoside",
            entry=REPO_ROOT / "tests" / "test_matrix.typ",
            inputs={"doctype": "doctor", "category": "academic", "anonymous": "true", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="stress_doctor_full",
            entry=REPO_ROOT / "tests" / "test_stress.typ",
            inputs={"doctype": "doctor", "empty_opt": "false", "twoside": "true"},
            twoside=True,
        ),
        SuiteSpec(
            name="stress_master_empty_opt",
            entry=REPO_ROOT / "tests" / "test_stress.typ",
            inputs={"doctype": "master", "empty_opt": "true", "twoside": "true"},
            twoside=True,
        ),
    ]

    manifest_entries: list[dict] = []
    all_errors: list[str] = []

    with tempfile.TemporaryDirectory(prefix="cqu_render_") as tmp:
        pkg_root = prepare_temp_package(Path(tmp))

        for suite in suites:
            suite_dir = OUT_ROOT / suite.name
            if suite_dir.exists():
                shutil.rmtree(suite_dir)
            suite_dir.mkdir(parents=True, exist_ok=True)

            pdf_path = suite_dir / f"{suite.name}.pdf"
            cmd_pdf = build_cmd_base(args.font_set, font_paths, pkg_root if suite.is_template else None)
            for k, v in suite.inputs.items():
                cmd_pdf.extend(["--input", f"{k}={v}"])
            cmd_pdf.extend([str(suite.entry), str(pdf_path)])

            res_pdf = subprocess.run(cmd_pdf, capture_output=True, text=True, check=False)
            if res_pdf.returncode != 0:
                all_errors.append(f"{suite.name} PDF compile failed:\n{res_pdf.stderr}")
                continue
            if args.font_set == "fandol" and "warning:" in res_pdf.stderr:
                all_errors.append(f"{suite.name} emitted warnings under font-set=fandol:\n{res_pdf.stderr}")

            # Render PNG pages at 150 ppi
            png_pattern = suite_dir / "page-{0p}.png"
            cmd_png = build_cmd_base(args.font_set, font_paths, pkg_root if suite.is_template else None)
            for k, v in suite.inputs.items():
                cmd_png.extend(["--input", f"{k}={v}"])
            cmd_png.extend(["--format", "png", "--ppi", str(args.ppi), str(suite.entry), str(png_pattern)])

            res_png = subprocess.run(cmd_png, capture_output=True, text=True, check=False)
            if res_png.returncode != 0:
                all_errors.append(f"{suite.name} PNG render failed:\n{res_png.stderr}")
                continue

            # Render 250 ppi thumbnail candidate for template page 1
            thumb_out = None
            if suite.is_template:
                thumb_candidate = suite_dir / "thumbnail_250ppi.png"
                cmd_thumb = build_cmd_base(args.font_set, font_paths, pkg_root)
                cmd_thumb.extend(
                    ["--format", "png", "--ppi", str(args.thumb_ppi), "--pages", "1", str(suite.entry), str(thumb_candidate)]
                )
                res_thumb = subprocess.run(cmd_thumb, capture_output=True, text=True, check=False)
                if res_thumb.returncode != 0:
                    all_errors.append(f"template 250ppi thumbnail render failed:\n{res_thumb.stderr}")
                else:
                    thumb_out = str(thumb_candidate.relative_to(REPO_ROOT))
                    if args.write_thumbnail:
                        shutil.copy2(thumb_candidate, REPO_ROOT / "thumbnail.png")

            page_count = get_pdf_page_count(pdf_path)
            audit = audit_pdf_pages(pdf_path, page_count, suite.twoside)
            for err in audit["errors"]:
                all_errors.append(f"{suite.name}: {err}")

            png_files = sorted(suite_dir.glob("page-*.png"))
            sample_dim = None
            if png_files:
                with Image.open(png_files[0]) as im:
                    sample_dim = f"{im.size[0]}x{im.size[1]}"

            entry = {
                "suite": suite.name,
                "twoside": suite.twoside,
                "pdf": str(pdf_path.relative_to(REPO_ROOT)),
                "page_count": page_count,
                "png_count": len(png_files),
                "png_dimensions": sample_dim,
                "blank_even_pages": audit["blank_even_pages"],
                "png_dir": str(suite_dir.relative_to(REPO_ROOT)),
                "thumbnail_250ppi": thumb_out,
            }
            manifest_entries.append(entry)
            print(
                f"[RENDER OK] {suite.name}: {page_count} pages ({len(png_files)} PNGs @ {sample_dim}), "
                f"blank_even_pages={audit['blank_even_pages']}"
            )

    (OUT_ROOT / "manifest.json").write_text(json.dumps(manifest_entries, indent=2, ensure_ascii=False), encoding="utf-8")

    md_lines = [
        "# Visual Audit Page Manifest",
        "",
        "| Suite | Twoside | Pages | PNGs | Resolution | Blank Even Pages (0-byte verified) | Directory |",
        "|---|---|---|---|---|---|---|",
    ]
    for e in manifest_entries:
        blanks = ", ".join(map(str, e["blank_even_pages"])) if e["blank_even_pages"] else "none"
        md_lines.append(
            f"| `{e['suite']}` | `{e['twoside']}` | {e['page_count']} | {e['png_count']} | {e['png_dimensions']} | {blanks} | `{e['png_dir']}` |"
        )
    (OUT_ROOT / "MANIFEST.md").write_text("\n".join(md_lines) + "\n", encoding="utf-8")

    if all_errors:
        print("\n[RENDER AUDIT FAILURES]", file=sys.stderr)
        for err in all_errors:
            print(f" - {err}", file=sys.stderr)
        return 1

    print(f"\n[RENDER] Manifest written to {OUT_ROOT.relative_to(REPO_ROOT)}/MANIFEST.md")
    return 0


if __name__ == "__main__":
    sys.exit(main())
