<div align="center">

<a href="https://github.com/Yuke-learning/modern-cqu-thesis">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/banner-en.png" alt="modern-cqu-thesis — Modern Typst Thesis Template for Chongqing University" width="100%" />
</a>

# modern-cqu-thesis: Typst Thesis Template for Chongqing University

[![Typst](https://img.shields.io/badge/Typst-%E2%89%A50.14.0-00479D?style=flat-square&logo=typst&logoColor=white)](https://typst.app/)
[![GitHub release](https://img.shields.io/github/v/release/Yuke-learning/modern-cqu-thesis?style=flat-square&color=1B64B8&label=Release)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest)
[![CI](https://img.shields.io/github/actions/workflow/status/Yuke-learning/modern-cqu-thesis/ci.yml?style=flat-square&label=CI)](https://github.com/Yuke-learning/modern-cqu-thesis/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE)

An **unofficial**, clean-room [Typst](https://typst.app/) thesis and dissertation template for **Chongqing University (CQU)** covering **Bachelor's**, **Master's**, and **Doctoral** degrees, aligned with CQU's **2023/2024 official specifications, official undergraduate Word `.doc` measurements, and 2023 graduate MIS declaration originals**.

[中文 README](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/README.md) ·
[中文使用指南](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) ·
[English Guide](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) ·
[Spec Diff](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) ·
[Compliance Checklist](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) ·
[Official Reference Archive](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references)

</div>

---

## Key Features

- **Full Degree & Track Coverage**:
  - **Bachelor (`"bachelor"`)**: Aligned with the *2023 Revised Undergraduate Thesis Specification* and Microsoft Word OOXML measurements of the official `.doc` template; supports Science/Engineering (`"science"`) and Humanities/Social Sciences (`"humanities"`, unified 2023 `第一章 / 第一节 / 一、 / （一）` hierarchy), underline-free Heiti cover, single/double-sided headers, and unnumbered end declaration.
  - **Master (`"master"`) & Doctor (`"doctor"`)**: Aligned with the *2023 Revised Graduate Thesis Format Standard* and official G2/G3/G4 title page directives; supports Academic (`"academic"`) and Professional (`"professional"`, distinguishing Engineering G4 vs. Non-Engineering G3), verbatim 2023 MIS Public / Delayed / Secret declarations, bilingual captions & LOF/LOT, and the 23+1 graduate dataset.
- **Double-Sided Printing & Single-Sided Digital Modes (`twoside`)**:
  - `twoside: true`: `inside: 35mm / outside: 25mm` binding margins, odd-page major section starts, even/odd centered headers, and automatic header/footer suppression on inserted blank even pages (while keeping covers, title pages, and declarations single-sided at `left: 35mm, right: 25mm`).
  - `twoside: false`: `left: 35mm / right: 25mm` with left/right headers and no blank pages for digital review or shorter theses (<30 pages bachelor / <70 pages graduate).
- **One-Click Blind Review (`anonymous: true`)**:
  - Follows CQU's *2024 Revised Graduate Thesis Review Regulations* (`重大校发〔2025〕4号`): masks author, student ID, supervisors, and defense chair (`"***"`) without collapsing layouts, omits declarations, acknowledgments, and dataset (removing them from the TOC), strips PDF author metadata, and provides `#anonymize[...]`.
- **Chinese Micro-Typography & Minimal Dependency**:
  - Targets Typst `>= 0.14.0` (verified on `0.15.1`) with exact `20.0pt` fixed baseline-to-baseline leading across 12pt body and 10.5pt tables/bibliography/appendices, `2em` first-line indents, breakable three-line & four-line tables with repeating headers, per-page circled footnotes (`①–⑩` with graceful `[11]` fallback), and built-in `GB/T 7714-2015` styles.
  - Only one small pinned dependency: `@preview/cuti:0.4.0` (2.4 KB, MIT) for CJK fake-bold / fake-italic synthesis, with documented offline caching.
- **Cross-Platform Font Presets & Bilingual Validation**:
  - Built-in `"windows"`, `"mac"`, `"linux"`, `"fandol"`, `"auto"`, and `"custom"` font sets, plus explicit bilingual `assert` diagnostics for parameter typos or invalid degree combinations.

---

## Visual Showcase

> Click any board to inspect at full resolution; compiled sample PDFs (Master template, Bachelor Science/Humanities, Doctoral Blind Review) are attached to [GitHub Releases](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest).

### 1. Covers, Blind Review & English Title Page

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-covers-en.png" alt="Bachelor Cover, Doctoral Blind-Review Cover, and Engineering G4 English Title Page" width="100%" />
</p>

### 2. Science Bilingual Figures & Humanities Body Typography

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-interior-en.png" alt="Science Bilingual Figure, Equation, Three-Line Table and Humanities Headings with Circled Footnotes" width="100%" />
</p>

### 3. English Abstract, 3-Level TOC & GB/T 7714-2015 Bibliography

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-modes-en.png" alt="English Abstract, 3-Level Table of Contents, and GB/T 7714-2015 Bibliography" width="100%" />
</p>

---

## Quickstart

### 1. Install Typst (`>= 0.14.0`)

```bash
# Windows (PowerShell)
winget install Typst.Typst

# macOS (Homebrew)
brew install typst

# Linux (Cargo) or use https://typst.app/ in the browser
cargo install --locked typst-cli
```

### 2. Compile Locally from This Repository (Recommended Today)

Ready-to-run local starters (`examples/bachelor.typ` and `examples/master.typ`) compile in a single command right after cloning. Pick the `font-set` matching your OS (`windows` / `mac` / `linux` / `fandol`) for zero-warning builds:

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# Bachelor's thesis (use font-set=mac on macOS, font-set=linux or font-set=fandol on Linux)
typst compile --root . --input font-set=windows examples/bachelor.typ thesis-bachelor.pdf

# Master's / Doctoral thesis
typst compile --root . --input font-set=windows examples/master.typ thesis-master.pdf

# One-click blind-review export (also supports --input twoside=false)
typst compile --root . --input font-set=windows --input anonymous=true examples/master.typ thesis-master-blind.pdf
```

> Open the cloned folder in **VS Code** with the [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension to edit `examples/bachelor.typ` or `examples/master.typ` with live preview.

### 3. Initialize via Typst CLI (Once Published on Typst Universe)

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile --input font-set=windows main.typ
```

See [English Guide](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) for local `@preview` cache linking, VS Code Tinymist setup, Typst Web App usage, offline caching of `@preview/cuti:0.4.0`, and the complete API contract.

<details>
<summary><b>Migrating from <code>CQUThesis</code> (LaTeX) Quick Reference</b></summary>

| Common Task | `CQUThesis` (LaTeX) | `modern-cqu-thesis` (Typst) |
|---|---|---|
| Bilingual captions | `\bicaption{中文}{English}` | `caption: bilingual-caption("中文", "English")` |
| Superscript / inline cite | `\cite{key}` / `\textcite{key}` | `@key` (or `#cite(<key>)`) / `#inline-cite(<key>)` |
| Bibliography database | `.bib` + `bibtex` / `biber` | Reuse your existing `.bib`: `bibliography: std.bibliography("refs.bib")` |
| Multi-file chapters | `\include{contents/chap1}` | `#include "chapters/chap1.typ"` |
| Three/four-line tables | `booktabs` (`\toprule` / `\midrule` / `\bottomrule`) | `#three-line-table(...)` / `#four-line-table(...)` (repeating headers across pages) |
| Blind review | `blind` class option | `anonymous: true` (or `--input anonymous=true`) + `#anonymize[...]` |
| Appendices / achievements / dataset | `\appendix` / custom envs | `appendices: appendix[...]` / `achievements: achievements[...]` / `dataset: (...)` |

</details>

---

## Core Parameters & Font Presets

### Key Parameters

| Parameter | Allowed Values | Default | Notes |
|---|---|---|---|
| `doctype` | `"bachelor"` \| `"master"` \| `"doctor"` | `"bachelor"` | Degree level |
| `category` | Bachelor: `"science"` \| `"humanities"`<br>Graduate: `"academic"` \| `"professional"` | `auto` | Auto-resolves to `"science"` (bachelor) or `"academic"` (grad) |
| `discipline-category` | `"science"` \| `"humanities"` | `"science"` | Graduate English degree (`Science` vs. `Arts`) & humanities chapters (`第一章`) |
| `engineering` | `bool` | `false` | Graduate `"professional"` only: Engineering (G4, with domain) vs. Non-Engineering (G3) |
| `twoside` | `bool` | `true` | Double-sided binding, odd starts & blank-page suppression vs. single-sided digital mode |
| `anonymous` | `bool` | `false` | Blind-review redaction (PII, declaration, acknowledgments, dataset, PDF metadata) |
| `bilingual-caption` | `auto` \| `bool` | `auto` | `false` for `bachelor`, `true` for `master`/`doctor` when `auto` |
| `show-toc` / `show-lof` / `show-lot` | `bool` | `true` / `false` / `false` | Table of Contents, List of Figures, List of Tables (bilingual when enabled) |
| `symbols` | `content` \| `array` | `none` | Symbols & abbreviations table (`content` or `((sym, desc), ...)` pairs) |
| `appendices` | `content` | `none` | Appendices passed via `appendix[...]` (auto-switches `附录 A` / `图 A.1` / `(A.1)`) |
| `achievements` / `dataset` | `content` / `dictionary` | `none` | Graduate innovative achievements & 23+1 archive dataset (auto-hidden when `anonymous: true`) |
| `info.declaration-type` / `info.declaration-scan` | `"public"` \| `"delayed"` \| `"secret"` / `image(...)` | `"public"` / `none` | Verbatim 2023 MIS declarations or drop-in signed scan inside `info` |
| `bib-style` / `bib-csl` | `"numeric"` \| `"author-date"` \| `"note"` | `"numeric"` | Built-in `GB/T 7714-2015` styles; pass `read("custom.csl", encoding: none)` to override |
| `font-set` / `fonts` | `"auto"` \| `"windows"` \| `"mac"` \| `"linux"` \| `"fandol"` \| `"custom"` | `"auto"` | Cross-platform font presets with optional per-family overrides |

### Cross-Platform Font Presets

| `font-set` | Songti | Heiti | Kaiti | FangSong | Latin Serif | Fake Bold (`fakebold`) |
|---|---|---|---|---|---|---|
| `"windows"` | `SimSun` | `SimHei` | `KaiTi` | `FangSong` | `Times New Roman` | Enabled by default |
| `"mac"` | `Songti SC` | `Heiti SC` | `Kaiti SC` | `STFangsong` | `Times New Roman` | Enabled by default |
| `"linux"` | `Noto Serif CJK SC` | `Noto Sans CJK SC` | `LXGW WenKai` | `FandolFang R` | `Liberation Serif` | Disabled (native bold) |
| `"fandol"` | `FandolSong` | `FandolHei` | `FandolKai` | `FandolFang R` | `TeX Gyre Termes` | Disabled (native bold) |
| `"auto"` | Windows → macOS → Linux/Fandol 3-tier fallback | 3-tier fallback | 3-tier fallback | 3-tier fallback | `Times New Roman` → OSS | Enabled by default |

> **Final Print Submission Tip**: Use your native OS preset (`"mac"` / `"linux"` / `"fandol"`) for zero-warning drafting; for final printed submission, compile on Windows with `font-set: "windows"` (SimSun/SimHei + Times New Roman) or load equivalent fonts via `--font-path` to match CQU's Word templates.

---

## Documentation & Archived Official Sources

For transparent verification, 10 clean, PII-free official CQU specifications and template originals are archived under [`docs/references/`](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references) (excluded from the Typst Universe bundle via `typst.toml`):

| Resource | Description |
|---|---|
| [English Guide (`docs/guide-en.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) | Setup, VS Code Tinymist, Web App, offline usage, full API & FAQ |
| [中文使用指南 (`docs/guide-zh.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) | Complete Chinese guide & API reference |
| [Spec Diff (`docs/spec-diff.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) | Detailed comparison of 2023/2024 CQU rules vs. 2007 legacy spec & `CQUThesis` |
| [Compliance Checklist (`docs/compliance-checklist.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) | Item-by-item requirement traceability & verification matrix |
| [Official Reference Archive (`docs/references/`)](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references) | 2023 undergrad spec PDF, undergrad `.doc`, and 2023 graduate MIS declarations & Appendices 1–4 |
| [Sample PDFs (`Releases`)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) | Downloadable compiled PDFs across degree & blind-review modes |

---

## Feedback & Contributing

- Found a college-specific formatting update or bug? Please open a [GitHub Issue](https://github.com/Yuke-learning/modern-cqu-thesis/issues) with a minimal reproduction or policy excerpt.
- Pull requests are welcome! See [CONTRIBUTING.md](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/CONTRIBUTING.md) and run `bash tests/run_tests.sh && python3 scripts/preflight.py` before submitting.

---

## Acknowledgements & License

- Grateful acknowledgement to [`nanmu42/CQUThesis`](https://github.com/nanmu42/CQUThesis) (and [`Yuke-learning/CQUThesis`](https://github.com/Yuke-learning/CQUThesis)) for pioneering CQU thesis automation, the [Typst](https://typst.app/) & `@preview/cuti` communities, and the [CQU Open Source Mirror](https://mirrors.cqu.edu.cn/).
- **Clean-Room Originality**: `modern-cqu-thesis` is written independently from scratch in native Typst under the [MIT License](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE) with zero LPPL code copied from `CQUThesis`.
- **Unofficial Disclaimer & Asset Exclusions**: This template is **unofficial** and not affiliated with or endorsed by Chongqing University. `assets/cqu-emblem.png` (CQU registered emblem/VI; see [`assets/README.md`](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/assets/README.md)) and official reference files in `docs/references/` remain the property of Chongqing University and are **excluded from the MIT License**.
