#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
OUT_DIR="$REPO_ROOT/tests/output"
mkdir -p "$OUT_DIR"

# ---------------------------------------------------------------------------
# 1. Tooling & Font Path Auto-Detection (macOS TeX Live vs Linux TeX Live)
# ---------------------------------------------------------------------------
if ! command -v typst >/dev/null 2>&1; then
  echo "[FAIL] typst CLI not found on PATH" >&2
  exit 1
fi
if ! command -v pdftotext >/dev/null 2>&1; then
  echo "[FAIL] pdftotext (poppler-utils) not found on PATH" >&2
  exit 1
fi
if ! command -v python3 >/dev/null 2>&1; then
  echo "[FAIL] python3 not found on PATH" >&2
  exit 1
fi

FONT_FLAGS=()
collect_font_dir() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    FONT_FLAGS+=("--font-path" "$dir")
  fi
}

if [[ -n "${TYPST_FONT_PATHS:-}" ]]; then
  IFS=':' read -ra _env_dirs <<< "$TYPST_FONT_PATHS"
  for d in "${_env_dirs[@]}"; do
    collect_font_dir "$d"
  done
fi

for d in \
  /Library/TeX/Root/texmf-dist/fonts/opentype/public/fandol \
  /Library/TeX/Root/texmf-dist/fonts/opentype/public/tex-gyre \
  /Library/TeX/Root/texmf-dist/fonts/opentype/public/newcomputermodern \
  /usr/local/texlive/*/texmf-dist/fonts/opentype/public/fandol \
  /usr/local/texlive/*/texmf-dist/fonts/opentype/public/tex-gyre \
  /usr/local/texlive/*/texmf-dist/fonts/opentype/public/newcomputermodern \
  /usr/share/texlive/texmf-dist/fonts/opentype/public/fandol \
  /usr/share/texlive/texmf-dist/fonts/opentype/public/tex-gyre \
  /usr/share/texlive/texmf-dist/fonts/opentype/public/newcomputermodern \
  /usr/share/texmf/fonts/opentype/public/tex-gyre \
  /usr/share/fonts/opentype/tex-gyre \
  /usr/share/fonts/opentype/fandol; do
  collect_font_dir "$d"
done

ISOLATED_FANDOL_FLAGS=()
if typst fonts --ignore-system-fonts "${FONT_FLAGS[@]}" 2>/dev/null | grep -q "^FandolSong$" && \
   typst fonts --ignore-system-fonts "${FONT_FLAGS[@]}" 2>/dev/null | grep -q "^TeX Gyre Termes$"; then
  ISOLATED_FANDOL_FLAGS=("--ignore-system-fonts" "${FONT_FLAGS[@]}")
else
  ISOLATED_FANDOL_FLAGS=("${FONT_FLAGS[@]}")
fi

PASS_COUNT=0
FAIL_COUNT=0

pass() {
  PASS_COUNT=$((PASS_COUNT + 1))
  echo "[PASS] $1"
}

fail() {
  FAIL_COUNT=$((FAIL_COUNT + 1))
  echo "[FAIL] $1" >&2
}

# Compile helper: compile_ok <label> <entry> <out_pdf> <warn_mode: zero|allow_font> [extra typst args...]
compile_ok() {
  local label="$1"
  local entry="$2"
  local out_pdf="$3"
  local warn_mode="$4"
  shift 4

  local err_log="$OUT_DIR/last_compile.stderr"
  if ! typst compile --root "$REPO_ROOT" "$@" "$entry" "$out_pdf" 2>"$err_log"; then
    cat "$err_log" >&2
    fail "$label (typst compile exited non-zero)"
    return 1
  fi

  if [[ "$warn_mode" == "zero" ]]; then
    if grep -q "warning:" "$err_log"; then
      cat "$err_log" >&2
      fail "$label (unexpected warnings in zero-warning mode)"
      return 1
    fi
  elif [[ "$warn_mode" == "allow_font" ]]; then
    if grep "warning:" "$err_log" | grep -qv "unknown font family"; then
      cat "$err_log" >&2
      fail "$label (unexpected non-font warnings)"
      return 1
    fi
  fi

  pass "$label"
}

echo "=== 1. Matrix Compilation Suite (font-set=fandol, 0 warnings) ==="

MATRIX_CASES=(
  "bachelor_sci_two|doctype=bachelor|category=science|twoside=true|anonymous=false"
  "bachelor_sci_one|doctype=bachelor|category=science|twoside=false|anonymous=false"
  "bachelor_sci_anon|doctype=bachelor|category=science|twoside=true|anonymous=true"
  "bachelor_hum_two|doctype=bachelor|category=humanities|twoside=true|anonymous=false"
  "bachelor_hum_one|doctype=bachelor|category=humanities|twoside=false|anonymous=false"
  "bachelor_alias_eng|doctype=bachelor|category=engineering|twoside=false|anonymous=false"
  "bachelor_alias_arts|doctype=bachelor|category=arts|twoside=false|anonymous=false"
  "master_acad_two|doctype=master|category=academic|twoside=true|anonymous=false"
  "master_acad_one|doctype=master|category=academic|twoside=false|anonymous=false"
  "master_acad_anon|doctype=master|category=academic|twoside=true|anonymous=true"
  "master_prof_g3|doctype=master|category=professional|engineering=false|twoside=true|anonymous=false"
  "master_prof_g4|doctype=master|category=professional|engineering=true|twoside=true|anonymous=false"
  "master_hum_two|doctype=master|category=academic|discipline-category=humanities|twoside=true|anonymous=false"
  "doctor_acad_two|doctype=doctor|category=academic|twoside=true|anonymous=false"
  "doctor_acad_one|doctype=doctor|category=academic|twoside=false|anonymous=false"
  "doctor_acad_anon|doctype=doctor|category=academic|twoside=true|anonymous=true"
  "doctor_prof_g3|doctype=doctor|category=professional|engineering=false|twoside=true|anonymous=false"
  "doctor_prof_g4|doctype=doctor|category=professional|engineering=true|twoside=true|anonymous=false"
  "doctor_hum_two|doctype=doctor|category=academic|discipline-category=humanities|twoside=true|anonymous=false"
  "master_bib_authordate|doctype=master|category=academic|bib-style=author-date|twoside=false|anonymous=false"
  "master_bib_note|doctype=master|category=academic|bib-style=note|twoside=false|anonymous=false"
  "master_decl_delayed|doctype=master|category=academic|declaration-type=delayed|twoside=true|anonymous=false"
  "master_decl_secret|doctype=master|category=academic|declaration-type=secret|twoside=true|anonymous=false"
  "bachelor_bilingual_on|doctype=bachelor|category=science|bilingual-caption=true|twoside=false|anonymous=false"
)

for spec in "${MATRIX_CASES[@]}"; do
  IFS='|' read -ra parts <<< "$spec"
  name="${parts[0]}"
  args=("${ISOLATED_FANDOL_FLAGS[@]}" "--input" "font-set=fandol")
  for kv in "${parts[@]:1}"; do
    args+=("--input" "$kv")
  done
  compile_ok "matrix:$name (fandol)" "$REPO_ROOT/tests/test_matrix.typ" "$OUT_DIR/matrix_${name}.pdf" "zero" "${args[@]}"
done

echo "=== 2. Font Preset Verification (auto + native OS if available) ==="

compile_ok "matrix:master_auto (font-set=auto)" \
  "$REPO_ROOT/tests/test_matrix.typ" \
  "$OUT_DIR/matrix_master_auto.pdf" \
  "allow_font" \
  "${FONT_FLAGS[@]}" \
  --input font-set=auto --input doctype=master --input category=academic --input twoside=true

if [[ "$(uname -s)" == "Darwin" ]]; then
  if typst fonts 2>/dev/null | grep -q "^Songti SC$" && \
     typst fonts 2>/dev/null | grep -q "^Times New Roman$"; then
    compile_ok "matrix:bachelor_mac (font-set=mac, 0 warnings)" \
      "$REPO_ROOT/tests/test_matrix.typ" \
      "$OUT_DIR/matrix_bachelor_mac.pdf" \
      "zero" \
      --input font-set=mac --input doctype=bachelor --input category=science --input twoside=true
    compile_ok "matrix:master_mac (font-set=mac, 0 warnings)" \
      "$REPO_ROOT/tests/test_matrix.typ" \
      "$OUT_DIR/matrix_master_mac.pdf" \
      "zero" \
      --input font-set=mac --input doctype=master --input category=academic --input twoside=true
  fi
elif [[ "$(uname -s)" == "Linux" ]]; then
  if typst fonts 2>/dev/null | grep -q "^Noto Serif CJK SC$" && \
     typst fonts 2>/dev/null | grep -q "^LXGW WenKai$" && \
     typst fonts 2>/dev/null | grep -q "^FandolFang R$"; then
    compile_ok "matrix:master_linux (font-set=linux, 0 warnings)" \
      "$REPO_ROOT/tests/test_matrix.typ" \
      "$OUT_DIR/matrix_master_linux.pdf" \
      "zero" \
      "${FONT_FLAGS[@]}" \
      --input font-set=linux --input doctype=master --input category=academic --input twoside=true
  fi
fi

echo "=== 3. Stress Test Suite ==="

compile_ok "stress:doctor_full" \
  "$REPO_ROOT/tests/test_stress.typ" \
  "$OUT_DIR/stress_doctor_full.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" \
  --input font-set=fandol --input doctype=doctor --input empty_opt=false --input twoside=true

compile_ok "stress:master_empty_opt" \
  "$REPO_ROOT/tests/test_stress.typ" \
  "$OUT_DIR/stress_master_empty_opt.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" \
  --input font-set=fandol --input doctype=master --input empty_opt=true --input twoside=true

compile_ok "stress:bachelor_empty_opt_oneside" \
  "$REPO_ROOT/tests/test_stress.typ" \
  "$OUT_DIR/stress_bachelor_empty_opt.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" \
  --input font-set=fandol --input doctype=bachelor --input empty_opt=true --input twoside=false

echo "=== 4. pdftotext -bbox Line-Spacing (20.0pt) & Margin Verification ==="

python3 - "$OUT_DIR/matrix_master_acad_two.pdf" "$OUT_DIR/matrix_bachelor_sci_one.pdf" <<'PYEOF'
import collections
import subprocess
import sys
import xml.etree.ElementTree as ET


def analyze_pdf(pdf_path: str, twoside: bool) -> None:
    xml_bytes = subprocess.check_output(
        ["pdftotext", "-bbox-layout", pdf_path, "-"],
        stderr=subprocess.DEVNULL,
    )
    root = ET.fromstring(xml_bytes)
    ns = {"x": "http://www.w3.org/1999/xhtml"}
    pages = root.findall(".//x:page", ns)
    assert len(pages) >= 8, f"{pdf_path}: expected >=8 pages, got {len(pages)}"

    body_deltas: list[float] = []
    small_deltas: list[float] = []  # 10.5pt bibliography / appendix / table text
    header_y_positions: list[float] = []
    footer_y_positions: list[float] = []

    for p_idx, page in enumerate(pages, start=1):
        width = float(page.attrib["width"])
        height = float(page.attrib["height"])
        # Verify A4 geometry (~595.28 x 841.89 pt)
        assert abs(width - 595.28) < 1.5, f"{pdf_path} p{p_idx}: unexpected width {width}"
        assert abs(height - 841.89) < 1.5, f"{pdf_path} p{p_idx}: unexpected height {height}"

        lines = []
        for flow in page.findall("x:flow", ns):
            for block in flow.findall("x:block", ns):
                for line in block.findall("x:line", ns):
                    words = [w.text or "" for w in line.findall("x:word", ns)]
                    text = "".join(words).strip()
                    if not text:
                        continue
                    x_min = float(line.attrib["xMin"])
                    y_min = float(line.attrib["yMin"])
                    x_max = float(line.attrib["xMax"])
                    y_max = float(line.attrib["yMax"])
                    lines.append((x_min, y_min, x_max, y_max, text))

        if not lines:
            if not twoside:
                raise AssertionError(f"{pdf_path} p{p_idx}: unexpected blank page in oneside mode")
            if p_idx % 2 == 1:
                raise AssertionError(f"{pdf_path} p{p_idx}: unexpected blank odd page in twoside mode")
            continue

        # Check margins on body pages (skip cover/title pages first 4 pages)
        if p_idx >= 5:
            if twoside and p_idx % 2 == 0:
                min_left, max_right = 68.0, 499.0
            else:
                min_left, max_right = 96.0, 527.5
            for x0, y0, x1, y1, txt in lines:
                if y0 < 60.0:
                    header_y_positions.append(y1)
                    continue
                if y0 > 780.0:
                    footer_y_positions.append(y1)
                    continue
                cjk_open_hang = 6.5 if txt and txt[0] in "（《“‘「『【〔" else 0.0
                cjk_close_hang = 6.5 if txt and txt[-1] in "）》”’」』】〕。，、；：！？" else 0.0
                assert x0 >= min_left - 2.0 - cjk_open_hang, f"{pdf_path} p{p_idx}: left margin violation xMin={x0:.2f} < {min_left} ({txt!r})"
                assert x1 <= max_right + 2.0 + cjk_close_hang, f"{pdf_path} p{p_idx}: right margin violation xMax={x1:.2f} > {max_right} ({txt!r})"

        # Collect vertical baseline-proxy deltas within body region (excluding headers/footers)
        body_region = [l for l in lines if 80.0 <= l[1] <= 770.0]
        body_region.sort(key=lambda t: (round(t[1], 1), t[0]))
        full_text = " ".join(l[4] for l in body_region)
        is_small_section = ("参考文献" in full_text or "附录A" in full_text or "附录 A" in full_text)

        for i in range(len(body_region) - 1):
            y1_curr = body_region[i][3]
            y1_next = body_region[i + 1][3]
            h_curr = body_region[i][3] - body_region[i][1]
            h_next = body_region[i + 1][3] - body_region[i + 1][1]
            dy = y1_next - y1_curr
            # Normal consecutive paragraph lines have delta ~20pt and comparable line heights
            if 17.5 <= dy <= 22.5 and abs(h_curr - h_next) < 2.0:
                if is_small_section and h_curr < 11.5:
                    small_deltas.append(round(dy, 1))
                elif h_curr >= 11.0:
                    body_deltas.append(round(dy, 1))

    assert body_deltas, f"{pdf_path}: failed to collect body line-spacing samples"
    body_mode = collections.Counter(body_deltas).most_common(1)[0][0]
    assert abs(body_mode - 20.0) <= 0.3, f"{pdf_path}: body line-spacing mode {body_mode}pt != 20.0pt (samples={body_deltas[:15]})"

    if small_deltas:
        small_mode = collections.Counter(small_deltas).most_common(1)[0][0]
        assert abs(small_mode - 20.0) <= 0.4, f"{pdf_path}: 10.5pt section line-spacing mode {small_mode}pt != 20.0pt (samples={small_deltas[:15]})"

    assert header_y_positions, f"{pdf_path}: no header text detected on body pages"
    assert footer_y_positions, f"{pdf_path}: no footer page numbers detected on body pages"
    print(
        f"[BBOX OK] {pdf_path}: pages={len(pages)}, body_leading_mode={body_mode}pt"
        + (f", small_leading_mode={collections.Counter(small_deltas).most_common(1)[0][0]}pt" if small_deltas else "")
    )


analyze_pdf(sys.argv[1], twoside=True)
analyze_pdf(sys.argv[2], twoside=False)
PYEOF
pass "pdftotext -bbox 20.0pt leading & margin verification"

echo "=== 5. Semantic & Regression Assertions ==="

python3 - "$OUT_DIR" <<'PYEOF'
import glob
import os
import subprocess
import sys

out_dir = sys.argv[1]

# 5.1 Zero doubled reference prefixes across all rendered matrix & stress PDFs
bad_patterns = ["第 小节", "图 图", "表 表", "式 式", "图图", "表表", "式式"]
pdfs = sorted(glob.glob(os.path.join(out_dir, "matrix_*.pdf")) + glob.glob(os.path.join(out_dir, "stress_*.pdf")))
assert pdfs, "No matrix_*.pdf or stress_*.pdf found for semantic checks"

for pdf in pdfs:
    txt = subprocess.check_output(["pdftotext", pdf, "-"], text=True)
    for bad in bad_patterns:
        assert bad not in txt, f"{pdf} contains doubled reference prefix {bad!r}"
print(f"[SEMANTIC OK] Checked {len(pdfs)} PDFs for zero doubled reference prefixes")

def norm_pdf_text(fname: str) -> str:
    raw = subprocess.check_output(["pdftotext", os.path.join(out_dir, fname), "-"], text=True)
    return " ".join(raw.split())

# 5.2 Professional engineering (G4) CN + EN fields
g4_txt = norm_pdf_text("matrix_master_prof_g4.pdf")
for token in ("电子信息", "软件工程", "the professional degree of Master of Electronic Information", "(Software Engineering)"):
    assert token in g4_txt, f"matrix_master_prof_g4.pdf missing {token!r}"

# 5.3 Professional non-engineering (G3) & Humanities (G2) EN phrasing
g3_txt = norm_pdf_text("matrix_master_prof_g3.pdf")
for token in ("the professional degree of Public Administration", "(Local Government Governance)"):
    assert token in g3_txt, f"matrix_master_prof_g3.pdf missing {token!r}"
assert "领 域：" not in g3_txt and "领域：" not in g3_txt, "matrix_master_prof_g3.pdf must omit 领域 for non-engineering professional degree"

# 5.3b Verbatim 2023 MIS Graduate Declarations (public, delayed, secret)
pub_decl_txt = norm_pdf_text("matrix_master_acad_two.pdf").replace(" ", "")
for token in ("学位论文独创性声明", "学位论文使用授权书", "复印件和电子版", "数字媒体形式公开出版", "研究生学号："):
    assert token in pub_decl_txt, f"matrix_master_acad_two.pdf missing MIS public declaration token {token!r}"
del_decl_txt = norm_pdf_text("matrix_master_decl_delayed.pdf").replace(" ", "")
for token in ("缓公开学位论文到期后应遵守此规定", "缓公开申请表原件"):
    assert token in del_decl_txt, f"matrix_master_decl_delayed.pdf missing MIS delayed declaration token {token!r}"
sec_decl_txt = norm_pdf_text("matrix_master_decl_secret.pdf").replace(" ", "")
for token in ("涉密论文不签署“授权书”", "涉密学位论文定密审批表原件"):
    assert token in sec_decl_txt, f"matrix_master_decl_secret.pdf missing MIS secret declaration token {token!r}"
assert "学位论文使用授权书" not in sec_decl_txt, "matrix_master_decl_secret.pdf must not include 使用授权书"

hum_txt = norm_pdf_text("matrix_master_hum_two.pdf")
for token in ("the degree of Master of Arts in Public Administration", "第一章", "第一节"):
    assert token in hum_txt, f"matrix_master_hum_two.pdf missing {token!r}"

bhum_txt = norm_pdf_text("matrix_bachelor_hum_two.pdf")
for token in ("第一章", "第一节", "一、", "（一）"):
    assert token in bhum_txt, f"matrix_bachelor_hum_two.pdf missing 2023 undergrad humanities heading {token!r}"

doc_txt = norm_pdf_text("matrix_doctor_acad_two.pdf")
assert "the degree of Doctor of Philosophy in Computer Science and Technology" in doc_txt, "matrix_doctor_acad_two.pdf missing Doctor of Philosophy phrase"

# 5.4 Anonymous zero-PII leak checks across bachelor, master, doctor
anon_specs = [
    ("matrix_bachelor_sci_anon.pdf", ["张三", "20220001", "李四", "原创性声明", "致谢"]),
    ("matrix_master_acad_anon.pdf", ["王明", "20231402002", "李四", "赵六", "周七", "独创性声明", "学位论文数据集"]),
    ("matrix_doctor_acad_anon.pdf", ["王明", "20231401001", "李四", "赵六", "周七", "独创性声明", "学位论文数据集"]),
]
for fname, leaks in anon_specs:
    txt = subprocess.check_output(["pdftotext", os.path.join(out_dir, fname), "-"], text=True)
    assert "***" in txt, f"{fname} missing blind-review '***' masking"
    for pii in leaks:
        assert pii not in txt, f"{fname} leaked PII/omitted section {pii!r}"

# 5.5 Stress checks: footnotes ①..⑩ + [11]/[12] fallback & consecutive appendix A -> B
stress_txt = subprocess.check_output(["pdftotext", os.path.join(out_dir, "stress_doctor_full.pdf"), "-"], text=True)
for circle in ("①", "②", "③", "④", "⑤", "⑥", "⑦", "⑧", "⑨", "⑩", "[11]", "[12]"):
    assert circle in stress_txt, f"stress_doctor_full.pdf missing footnote marker {circle!r}"
for app_tok in ("附录 A", "附录 B", "图 A.1", "图 B.1", "表 B.1", "(A.1)"):
    assert app_tok in stress_txt, f"stress_doctor_full.pdf missing appendix token {app_tok!r}"

print("[SEMANTIC OK] G2/G3/G4 phrasing, professional CN fields, anonymous PII redaction, footnotes, and appendix A->B verified")
PYEOF
pass "semantic & regression assertions on matrix/stress PDFs"

# 5.6 Regression: bib-csl as bytes via read(..., encoding: none)
cat <<'CSLEOF' > "$OUT_DIR/reg_custom.csl"
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0">
  <info>
    <title>Minimal Test CSL</title>
    <id>http://example.org/minimal-test-csl</id>
    <updated>2026-01-01T00:00:00+00:00</updated>
  </info>
  <citation>
    <layout prefix="[" suffix="]" delimiter=", ">
      <text variable="citation-number"/>
    </layout>
  </citation>
  <bibliography>
    <layout>
      <text variable="citation-number" prefix="[" suffix="] "/>
      <text variable="title"/>
    </layout>
  </bibliography>
</style>
CSLEOF

cat <<'TYPEOF' > "$OUT_DIR/reg_bib_csl_bytes.typ"
#import "../../lib.typ": thesis
#show: thesis.with(
  doctype: "bachelor",
  font-set: "fandol",
  bib-csl: read("reg_custom.csl", encoding: none),
  info: (title: "CSL Bytes 回归测试", author: "张三", student-id: "20220001", supervisor: "李四"),
  abstract-zh: [测试 `bib-csl` 传入 `bytes` 时的编译兼容。],
  keywords-zh: ("  ", ""),
  bibliography: bibliography("../fixtures/refs.bib"),
)
= 测试章节
引用文献 @cn-journal-single 测试。
TYPEOF

compile_ok "regression:bib_csl_bytes_and_ws_keywords" \
  "$OUT_DIR/reg_bib_csl_bytes.typ" \
  "$OUT_DIR/reg_bib_csl_bytes.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}"

python3 - "$OUT_DIR/reg_bib_csl_bytes.pdf" <<'PYEOF'
import subprocess, sys
txt = subprocess.check_output(["pdftotext", sys.argv[1], "-"], text=True)
assert "基于现代排版引擎的中文科技文献自动化生成方法" in txt, "Custom bytes CSL did not render bibliography entry"
assert "关键词：；" not in txt and "关键词： ;" not in txt, "Whitespace-only keywords rendered orphan separator"
print("[REGRESSION OK] bib-csl bytes & whitespace-only keywords verified")
PYEOF
pass "regression:bib-csl bytes & whitespace-only keywords check"

# 5.7 Regression: local starter examples + template/main.typ blind-review sys.inputs
compile_ok "example:bachelor_normal" \
  "$REPO_ROOT/examples/bachelor.typ" \
  "$OUT_DIR/example_bachelor.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" --input font-set=fandol

compile_ok "example:bachelor_anon" \
  "$REPO_ROOT/examples/bachelor.typ" \
  "$OUT_DIR/example_bachelor_anon.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" --input font-set=fandol --input anonymous=true

compile_ok "example:master_normal" \
  "$REPO_ROOT/examples/master.typ" \
  "$OUT_DIR/example_master.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" --input font-set=fandol

compile_ok "example:master_anon" \
  "$REPO_ROOT/examples/master.typ" \
  "$OUT_DIR/example_master_anon.pdf" \
  "zero" \
  "${ISOLATED_FANDOL_FLAGS[@]}" --input font-set=fandol --input anonymous=true

python3 - "$REPO_ROOT" "$OUT_DIR" "${ISOLATED_FANDOL_FLAGS[@]}" <<'PYEOF'
import os, shutil, subprocess, sys, tempfile, tomllib
from pathlib import Path

repo_root = Path(sys.argv[1])
out_dir = Path(sys.argv[2])
font_flags = sys.argv[3:]

# Verify examples blind-review redaction
b_anon = subprocess.check_output(["pdftotext", str(out_dir / "example_bachelor_anon.pdf"), "-"], text=True)
assert "***" in b_anon, "example_bachelor_anon.pdf missing '***' masking"
for pii in ("张三", "20220001", "李四", "原创性声明", "致谢"):
    assert pii not in b_anon, f"example_bachelor_anon.pdf leaked {pii!r}"

m_anon = subprocess.check_output(["pdftotext", str(out_dir / "example_master_anon.pdf"), "-"], text=True)
assert "***" in m_anon, "example_master_anon.pdf missing '***' masking"
for pii in ("张明", "20230001", "李华", "王建国", "独创性声明", "致谢"):
    assert pii not in m_anon, f"example_master_anon.pdf leaked {pii!r}"

# Verify template/main.typ honors --input anonymous=true in isolated @preview package root
manifest = tomllib.loads((repo_root / "typst.toml").read_text(encoding="utf-8"))
pkg = manifest["package"]
with tempfile.TemporaryDirectory(prefix="cqu_tpl_anon_") as tmp:
    pkg_root = Path(tmp) / "packages"
    pkg_dest = pkg_root / "preview" / pkg["name"] / pkg["version"]
    pkg_dest.mkdir(parents=True, exist_ok=True)
    for item in ("typst.toml", "LICENSE", "README.md", pkg["entrypoint"], "thumbnail.png"):
        src = repo_root / item
        if src.is_file():
            shutil.copy2(src, pkg_dest / item)
    for subdir in ("src", "assets"):
        shutil.copytree(repo_root / subdir, pkg_dest / subdir)

    tpl_pdf = out_dir / "template_anon.pdf"
    cmd = [
        "typst", "compile",
        "--package-path", str(pkg_root),
        *font_flags,
        "--input", "font-set=fandol",
        "--input", "anonymous=true",
        str(repo_root / "template" / "main.typ"),
        str(tpl_pdf),
    ]
    res = subprocess.run(cmd, capture_output=True, text=True, check=False)
    assert res.returncode == 0, f"template/main.typ anonymous compile failed:\n{res.stderr}"
    assert "warning:" not in res.stderr, f"template/main.typ anonymous emitted warnings:\n{res.stderr}"
    t_anon = subprocess.check_output(["pdftotext", str(tpl_pdf), "-"], text=True)
    assert "***" in t_anon, "template_anon.pdf missing '***' masking"
    for pii in ("张明", "20230001", "李华", "王建国", "独创性声明", "致谢"):
        assert pii not in t_anon, f"template_anon.pdf leaked {pii!r}"

print("[REGRESSION OK] examples/bachelor, examples/master, and template/main.typ blind-review sys.inputs verified")
PYEOF
pass "regression:examples & template blind-review sys.inputs check"

echo "=== 6. Negative Validation Suite ==="

VALIDATION_CASES=(
  "invalid-doctype"
  "invalid-category-bachelor"
  "invalid-category-grad"
  "invalid-discipline-category"
  "engineering-on-bachelor"
  "engineering-on-academic"
  "missing-title"
  "empty-title"
  "missing-author"
  "missing-supervisor"
  "missing-student-id-bachelor"
  "unknown-info-key"
  "unknown-fonts-key"
  "unknown-dataset-key"
  "bad-type-twoside"
  "bad-type-keywords"
  "bad-type-symbols"
  "invalid-bib-style"
  "invalid-font-set"
  "invalid-secret-level"
  "invalid-declaration-type"
  "bad-type-fonts-value"
)

for vcase in "${VALIDATION_CASES[@]}"; do
  err_log="$OUT_DIR/val_${vcase}.stderr"
  if typst compile --root "$REPO_ROOT" "${ISOLATED_FANDOL_FLAGS[@]}" \
      --input "case=$vcase" \
      "$REPO_ROOT/tests/test_validation.typ" \
      "$OUT_DIR/val_${vcase}.pdf" 2>"$err_log"; then
    fail "validation:$vcase (expected failure, but succeeded!)"
  else
    if grep -q "modern-cqu-thesis 参数错误 / Parameter Error" "$err_log"; then
      pass "validation:$vcase (rejected with bilingual error)"
    else
      cat "$err_log" >&2
      fail "validation:$vcase (failed without expected bilingual parameter error message)"
    fi
  fi
done

echo ""
echo "=========================================="
echo "Test Summary: PASS=$PASS_COUNT, FAIL=$FAIL_COUNT"
echo "=========================================="

if [[ "$FAIL_COUNT" -ne 0 ]]; then
  exit 1
fi
