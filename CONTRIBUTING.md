# Contributing to `modern-cqu-thesis`

Thank you for helping improve `modern-cqu-thesis`! Please review the rules and workflow below before submitting an issue or pull request.

---

## 1. Strict Clean-Room & Licensing Rules

1. **Zero LPPL / GPL Code Copying**:
   - `modern-cqu-thesis` is licensed under the **MIT License**.
   - **Never copy, port, or translate** code, macros, `.bst` logic, or comments from `nanmu42/CQUThesis`, `Yuke-learning/CQUThesis` (which are licensed under **LPPL**), or any other LPPL/GPL/proprietary template repository.
   - All Typst code contributions must be **100% original clean-room implementations** derived directly from Chongqing University's official specifications, official `.docx`/`.doc` templates, or the Typst standard library.
2. **University Trademark / VI Assets**:
   - Do not submit proprietary, unlicensed, or internal-only files extracted from restricted university portals unless clearly public and properly attributed.
   - Chongqing University emblems/logos remain university trademarks and are excluded from the MIT license grant (see `assets/README.md`).
3. **Minimal Dependencies**:
   - Keep external `@preview/*` dependencies strictly minimal (currently pinned solely to `@preview/cuti:0.4.0`). Prefer native Typst `>= 0.14.0` features whenever possible.

---

## 2. Reporting Specification Discrepancies

If you discover a formatting difference between `modern-cqu-thesis` and an official Chongqing University requirement (especially items marked `[待人工核对]` in `docs/spec-diff.md` and `docs/compliance-checklist.md`):

- Please state the **degree level** (`bachelor` / `master` / `doctor`), **category** (`science` / `humanities` / `academic` / `professional`), and **effective year**.
- Attach or cite the **public official URL**, document number, or verified screenshot/measurements from an official CQU template (e.g., MIS portal templates, college-specific notices, or Word `.docx` XML parameters).
- Do not submit screenshots or text containing unredacted personal student information.

---

## 3. Local Development & Testing

### Prerequisites

- **Typst**: `>= 0.14.0` (verified on `typst 0.15.1`)
- **Python**: `3.10+`
- **Poppler utilities** (`pdftotext`, `pdftoppm`): required for `pdftotext -bbox` line-spacing/margin checks and blank-page verification.
- **Open-source fonts for CI parity** (`font-set=fandol`): TeX Live `fandol` (`FandolSong`, `FandolHei`, `FandolKai`, `FandolFang R`) and `tex-gyre` (`TeX Gyre Termes`, `TeX Gyre Heros`).

### Running the Verification Suite

Run all checks from the repository root:

```bash
# 1. Full degree/category/twoside/anonymous matrix, stress tests, and negative validation tests
bash tests/run_tests.sh

# 2. Typst Universe manifest, bundle size, exclude list, and isolated template compilation
python3 scripts/preflight.py

# 3. Export page-by-page PNGs and verify blank-page suppression via pdftotext
python3 scripts/render_pages.py
```

### Code & Documentation Conventions

- Keep parameter validation bilingual (`Chinese / English`) in `src/config/validate.typ` and reject unknown dictionary keys explicitly.
- Update `docs/spec-diff.md` and `docs/compliance-checklist.md` alongside any specification-related layout changes.
- Update `CHANGELOG.md` under `[Unreleased]` for user-visible features or fixes.
- Ensure `typst compile --package-path .. --input font-set=fandol template/main.typ` passes with **0 errors and 0 warnings**.
