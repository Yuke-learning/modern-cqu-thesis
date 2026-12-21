# Changelog

All notable changes to `modern-cqu-thesis` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-12-20

### Added

- **Typst Universe Package & Standalone Template**:
  - Added `typst.toml`, `lib.typ`, `template/main.typ`, `template/refs.bib`, and `thumbnail.png` targeting Typst `>= 0.14.0` (verified on `typst 0.15.1`).
  - Added MIT `LICENSE` with explicit Chongqing University Trademark / Visual Identity (VI) exclusion clause and `assets/README.md` provenance notice for `assets/cqu-emblem.png`.
- **Full Degree, Category, & Review Mode Support**:
  - `doctype`: `"bachelor"`, `"master"`, and `"doctor"`.
  - `category` & `discipline-category` & `engineering`: Bachelor `"science"` / `"humanities"`; Graduate `"academic"` / `"professional"`, supporting G2 (`Master of Science` vs `Master of Arts`, `Doctor of Philosophy`), G3 (non-engineering professional), and G4 (engineering professional) English title pages plus graduate humanities heading numbering (`第一章` / `第一节` / `一、` / `（一）`).
  - `twoside`: Double-sided layout (`inside: 35mm`, `outside: 25mm`, odd-page chapter/section starts, even/odd centered headers, `<ep-start>`/`<ep-end>` blank-page header/footer suppression) and single-sided electronic layout (`left: 35mm`, `right: 25mm`), while keeping single-sided front/end sheets (`left: 35mm`, `right: 25mm`).
  - `anonymous`: Blind review mode compliant with `重大校发〔2025〕4号` masking PII (`"***"`), omitting declarations, acknowledgments, and dataset (and excluding them from TOC), and providing `anonymize(...)` and `show-achievements`.
- **Typography, Layout, & Page Components**:
  - Exact `20pt` fixed baseline-to-baseline line leading across `12pt` body and `10.5pt` tables/bibliography/appendices (`top-edge: 0.88em, bottom-edge: -0.12em`), universal `2em` first-line indentation, Mainland Chinese punctuation compression, and dot-notation chapter numbering (`图1.1`, `表1.1`, `(1.1)` / `式(1.1)`).
  - Calibrated header (`16mm` bottom border) and footer (`15mm` baseline, `9pt` Times New Roman without dashes), uppercase Roman frontmatter (`I, II, III`), and Arabic mainmatter starting once at Chapter 1.
  - Bilingual captions (`bilingual-caption`) with separate Chinese `插图清单`/`附表清单` and optional English `List of Figures`/`List of Tables`, breakable `three-line-table` / `four-line-table` with repeating headers, per-page circled footnotes (`①`–`⑩` with graceful fallback for `>10`), `quote-block`, `inline-cite`, `symbols-table`, `appendix` (`附录A`..`Z` with `A.1` counters), `achievements`, `dataset` (`23+1` graduate Appendix 4 fields), `acknowledgments`, and chapter-numbered theorem environments.
  - Built-in `GB/T 7714-2015` support (`"numeric"`, `"author-date"`, `"note"`) plus `bib-csl` override.
- **Cross-Platform Fonts & Bilingual Validation**:
  - 3-tier font fallback presets (`"auto"`, `"windows"`, `"mac"`, `"linux"`, `"fandol"`, `"custom"`) with `fonts: (...)` partial overrides and `@preview/cuti:0.4.0` CJK fake-bold / fake-italic support.
  - Bilingual (Chinese + English) `assert` validators (`src/config/validate.typ`) catching invalid values, domain mismatches, and unknown dictionary keys.
- **Documentation, Testing, & CI**:
  - Added `docs/spec-diff.md`, `docs/compliance-checklist.md`, `docs/guide-zh.md`, `docs/guide-en.md`, `README.md`, `README-en.md`, and `CONTRIBUTING.md`.
  - Added `tests/` (full degree/mode matrix, extreme stress cases, negative validation assertions), `scripts/preflight.py`, `scripts/render_pages.py`, and `.github/workflows/ci.yml`.
