<div align="center">

<a href="https://github.com/Yuke-learning/modern-cqu-thesis">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/banner.png" alt="modern-cqu-thesis — Modern Typst Thesis Template for Chongqing University" width="100%" />
</a>

# modern-cqu-thesis: Modern Typst Thesis Template for Chongqing University

[![Typst](https://img.shields.io/badge/Typst-%E2%89%A50.14.0%20(verified%200.15.1)-239dad?style=flat-square&logo=typst&logoColor=white)](https://typst.app/)
[![GitHub release](https://img.shields.io/github/v/release/Yuke-learning/modern-cqu-thesis?style=flat-square&color=00479D&label=Release)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest)
[![CI](https://img.shields.io/github/actions/workflow/status/Yuke-learning/modern-cqu-thesis/ci.yml?style=flat-square&label=CI%20Matrix)](https://github.com/Yuke-learning/modern-cqu-thesis/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square)](LICENSE)
[![Stars](https://img.shields.io/github/stars/Yuke-learning/modern-cqu-thesis?style=flat-square&color=f59e0b)](https://github.com/Yuke-learning/modern-cqu-thesis/stargazers)

An **unofficial**, clean-room [Typst](https://typst.app/) thesis & dissertation template for **Chongqing University (CQU)** covering **Bachelor's**, **Master's**, and **Doctoral** degrees, built from scratch against CQU's **2023/2024 official specifications, Word `.doc` OOXML measurements, and 2023 MIS declaration originals**.

[中文 README](README.md) ·
[中文使用指南](docs/guide-zh.md) ·
[English Guide](docs/guide-en.md) ·
[Spec Diff](docs/spec-diff.md) ·
[Compliance Checklist](docs/compliance-checklist.md) ·
[Official Reference Archive](docs/references/README.md)

</div>

---

## Highlights

- **Full Degree & Track Coverage**:
  - **Bachelor (`"bachelor"`)**: Aligned with the *2023 Revised Undergraduate Thesis Specification* and Microsoft Word OOXML measurements of the official `.doc` template; supports Science/Engineering (`"science"`) and Humanities/Social Sciences (`"humanities"`, using the unified 2023 `第一章 / 第一节 / 一、 / （一）` hierarchy), underline-free Heiti cover, single/double-sided headers, and unnumbered end declaration.
  - **Master (`"master"`) & Doctor (`"doctor"`)**: Aligned with the *2023 Revised Graduate Thesis Format Standard* and official G2/G3/G4 title page directives; supports Academic (`"academic"`) and Professional (`"professional"`, distinguishing Engineering G4 vs. Non-Engineering G3), **verbatim 2023 MIS Public / Delayed / Secret declarations**, bilingual captions & LOF/LOT, and the 23+1 graduate dataset.
- **Double-Sided Printing & Single-Sided Digital Modes (`twoside`)**:
  - `twoside: true`: `inside: 35mm / outside: 25mm` binding margins, odd-page section starts, even/odd centered headers, and automatic header/footer suppression on inserted blank pages (while keeping covers, title pages, and declarations single-sided at `left: 35mm, right: 25mm`).
  - `twoside: false`: `left: 35mm / right: 25mm` with left/right headers and no blank pages for digital review or short theses.
- **One-Click Blind Review (`anonymous: true`)**:
  - Implements CQU's *2024 Revised Graduate Thesis Review Regulations* (`重大校发〔2025〕4号`): masks author, student ID, supervisors, and defense chair (`"***"`) without collapsing layouts, omits declarations, acknowledgments, and dataset (removing them from the TOC), strips PDF author metadata, and provides `anonymize(...)`.
- **Exact Chinese Micro-Typography & Minimal Dependency**:
  - Calibrated on Typst `0.15.1` (`>= 0.14.0`) for exact **`20.0pt` fixed baseline-to-baseline leading** across 12pt body and 10.5pt tables/bibliography/appendices, `2em` first-line indents, CJK punctuation rules, breakable three-line & four-line tables with repeating headers and configurable stroke widths, per-page circled footnotes (`①–⑩` with graceful `[11]` fallback), and built-in `GB/T 7714-2015` styles.
  - **Only one tiny pinned dependency**: `@preview/cuti:0.4.0` (2.4 KB, MIT) for CJK fake-bold / fake-italic synthesis.
- **3-Tier Cross-Platform Font Fallbacks & Strict Validation**:
  - Built-in `"auto"`, `"windows"`, `"mac"`, `"linux"`, `"fandol"` (zero-warning CI preset), and `"custom"` font sets, plus 22 explicit bilingual `assert` checks and a 54-case automated CI regression matrix.

---

## Visual Showcase

### 1. Covers & Bilingual Title Pages (Bachelor / Graduate / Engineering G4)

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-covers.png" alt="Covers and Title Pages Preview" width="100%" />
</p>

### 2. Verbatim 2023 MIS Declaration, 3-Level TOC & Body Typography

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-interior.png" alt="Declaration, TOC and Body Preview" width="100%" />
</p>

### 3. Unified 2023 Humanities Headings, Blind Review & Multi-Page Tables

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-modes.png" alt="Humanities, Blind Review and Stress Test Preview" width="100%" />
</p>

> Pre-built sample PDFs (Master template, Bachelor Science/Humanities, Doctoral Blind Review) are attached to [GitHub Releases](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest).

---

## Quickstart

### 1. Initialize via Typst CLI (once published on Typst Universe)

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile main.typ
```

### 2. Local Repository Compilation

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# Compile with automatic 3-tier font fallback
typst compile --package-path .. template/main.typ thesis.pdf

# Compile with zero warnings using open-source Fandol + TeX Gyre fonts
typst compile --package-path .. --input font-set=fandol template/main.typ thesis.pdf

# Export a blind-review PDF
typst compile --package-path .. --input anonymous=true template/main.typ thesis-blind.pdf
```

See [English Guide](docs/guide-en.md) for VS Code Tinymist setup, Typst Web App usage, offline caching of `@preview/cuti:0.4.0`, and full API documentation.

---

## Documentation & Archived Official Sources

For transparent verification, 10 clean, PII-free official CQU specifications and template originals are archived under [`docs/references/`](docs/references/README.md) (excluded from the Typst Universe bundle via `typst.toml`):

| Resource | Description |
|---|---|
| [English Guide (`docs/guide-en.md`)](docs/guide-en.md) | Setup, VS Code Tinymist, Web App, offline usage, full API & FAQ |
| [中文使用指南 (`docs/guide-zh.md`)](docs/guide-zh.md) | Complete Chinese guide & API reference |
| [Spec Diff (`docs/spec-diff.md`)](docs/spec-diff.md) | Detailed comparison of 2023/2024 CQU rules vs. 2007 legacy spec & `CQUThesis` |
| [Compliance Checklist (`docs/compliance-checklist.md`)](docs/compliance-checklist.md) | Item-by-item requirement traceability & verification matrix |
| [Official Reference Archive (`docs/references/`)](docs/references/README.md) | 2023 undergrad spec PDF, undergrad `.doc`, and 2023 graduate MIS declarations & Appendices 1–4 |
| [Sample PDFs (`Releases`)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) | Downloadable compiled PDFs across degree & blind-review modes |

---

## Acknowledgements & License

- Grateful acknowledgement to [`nanmu42/CQUThesis`](https://github.com/nanmu42/CQUThesis) (and [`Yuke-learning/CQUThesis`](https://github.com/Yuke-learning/CQUThesis)) for pioneering CQU thesis automation, the [Typst](https://typst.app/) & `@preview/cuti` communities, and the [CQU Open Source Mirror](https://mirrors.cqu.edu.cn/).
- **Clean-Room Originality**: `modern-cqu-thesis` is written 100% from scratch in native Typst under the [MIT License](LICENSE) with zero LPPL code copied from `CQUThesis`.
- **Unofficial Disclaimer & Asset Exclusions**: This template is **unofficial** and not affiliated with or endorsed by Chongqing University. `assets/cqu-emblem.png` (CQU registered emblem/VI; see [`assets/README.md`](assets/README.md)) and official reference files in `docs/references/` remain the property of Chongqing University and are **excluded from the MIT License**.
