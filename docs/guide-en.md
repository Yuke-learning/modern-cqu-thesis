# `modern-cqu-thesis` English User Guide

This guide covers installation, editor setup, CLI compilation, Typst Web App usage, offline `@preview/cuti:0.4.0` package caching, the full public API, cross-platform font configuration, and troubleshooting for `modern-cqu-thesis`.

---

## Table of Contents

1. [Installation & Quickstart](#1-installation--quickstart)
2. [VS Code + Tinymist & Live Preview](#2-vs-code--tinymist--live-preview)
3. [Typst CLI Workflows](#3-typst-cli-workflows)
4. [Typst Web App Usage](#4-typst-web-app-usage)
5. [Offline / Restricted-Network Setup (`@preview/cuti:0.4.0`)](#5-offline--restricted-network-setup-previewcuti040)
6. [API Reference](#6-api-reference)
7. [Cross-Platform Fonts & Micro-Typography](#7-cross-platform-fonts--micro-typography)
8. [FAQ](#8-faq)

---

## 1. Installation & Quickstart

### 1.1 Install Typst

`modern-cqu-thesis` requires **Typst `>= 0.14.0`** (verified on **`0.15.1`**).

- **macOS (Homebrew)**: `brew install typst`
- **Windows (winget)**: `winget install Typst.Typst`
- **Linux / Cargo**: `cargo install --locked typst-cli`

### 1.2 Initialize from Typst Universe

Once published to Typst Universe:

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile main.typ
```

### 1.3 Compile Directly from a Local Clone (Recommended Before Universe Listing)

Before Typst Universe publication (or during local development), compile the ready-to-run starters under `examples/` directly from the repository root:

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# Bachelor's thesis (use font-set=windows on Windows, font-set=fandol for pure open-source fonts)
typst compile --root . --input font-set=mac examples/bachelor.typ thesis-bachelor.pdf

# Master's / Doctoral thesis and blind-review output
typst compile --root . --input font-set=mac examples/master.typ thesis-master.pdf
typst compile --root . --input font-set=mac --input anonymous=true examples/master.typ thesis-master-blind.pdf
```

> To compile `template/main.typ` directly locally via `@preview/modern-cqu-thesis:0.1.0`, symlink or copy this repository to `<PACKAGE_CACHE>/preview/modern-cqu-thesis/0.1.0/` as shown in Section 5, then run `typst compile --input font-set=mac template/main.typ thesis.pdf`.

---

## 2. VS Code + Tinymist & Live Preview

Install the official **[Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)** extension in VS Code for diagnostics, `@key` citation autocompletion, and instant preview (`typst-preview`).

### 2.1 Passing `sys.inputs` in `.vscode/settings.json`

`template/main.typ` supports CLI/editor overrides via `sys.inputs` (such as `font-set` and `anonymous`):

```json
{
  "tinymist.compileStatus": "enable",
  "tinymist.typstExtraArgs": [
    "--input", "font-set=mac",
    "--input", "anonymous=false"
  ],
  "tinymist.preview.partialRendering": true
}
```

> Replace `"font-set=mac"` with `"font-set=windows"` or `"font-set=linux"` as appropriate. When opening `examples/bachelor.typ` or `examples/master.typ`, include `"--root", "."`. Once symlinked into `<PACKAGE_CACHE>/preview/modern-cqu-thesis/0.1.0/` (Section 5), `template/main.typ` works with zero extra path flags.

### 2.2 Bibliography Autocomplete

Because `thesis(bibliography: bibliography("refs.bib"))` accepts native `std.bibliography(...)` content, Tinymist automatically indexes `.bib` entries and provides `@key` completion inside your thesis body.

---

## 3. Typst CLI Workflows

```bash
# Standard build with automatic cross-platform font fallback
typst compile main.typ

# Blind-review or single-sided digital output (built into template/main.typ and examples/*.typ)
typst compile --input anonymous=true main.typ thesis-blind.pdf
typst compile --input twoside=false main.typ thesis-oneside.pdf

# Zero-warning build using platform or pure open-source Fandol fonts
typst compile --input font-set=windows main.typ
typst compile --input font-set=fandol --ignore-system-fonts \
  --font-path /usr/share/texlive/texmf-dist/fonts/opentype/public/fandol \
  --font-path /usr/share/texlive/texmf-dist/fonts/opentype/public/tex-gyre \
  main.typ

# Archival PDF/A-2b and high-DPI PNG page export
typst compile --pdf-standard a-2b main.typ thesis-archive.pdf
typst compile --ppi 150 main.typ "preview-{p}.png"
```

---

## 4. Typst Web App Usage

Cloud Linux containers on [typst.app](https://typst.app/) do not ship proprietary Windows fonts (`SimSun`, `SimHei`, `KaiTi`, `FangSong`, `Times New Roman`) by default. Choose one of the following:

1. **Open-source preset**: Select `font-set: "linux"` or `font-set: "fandol"`, or inspect available fonts in the Web App font panel and override via `fonts: (...)`.
2. **Upload custom fonts**: Upload your `.ttf`/`.otf` files (subject to your font license) into a `fonts/` directory inside your Web App project and configure `font-set: "windows"` or `fonts: (...)`.

---

## 5. Offline / Restricted-Network Setup (`@preview/cuti:0.4.0`)

`modern-cqu-thesis` depends **only** on **`@preview/cuti:0.4.0`** (2.4 KB, MIT) for CJK fake-bold / fake-italic rendering on traditional CJK fonts lacking native bold/italic faces.

### 5.1 Default Package Cache Locations

| OS | Default `preview` Package Directory |
|---|---|
| **Linux** | `~/.cache/typst/packages/preview/` |
| **macOS** | `~/Library/Caches/typst/packages/preview/` |
| **Windows** | `%LOCALAPPDATA%\typst\packages\preview\` |

### 5.2 Offline Pre-Caching

1. Fetch `@preview/cuti:0.4.0` once on an online machine (or download `cuti` `0.4.0` from the official Typst Packages repository).
2. Place it under the `preview/` cache directory on your offline machine:
   ```text
   <PACKAGE_ROOT>/
   └── preview/
       ├── cuti/
       │   └── 0.4.0/
       │       ├── typst.toml
       │       └── lib.typ
       └── modern-cqu-thesis/      # Optional if installing template offline too
           └── 0.1.0/
               └── ...
   ```
3. Or point `TYPST_PACKAGE_CACHE_PATH` (or `--package-path`) to your offline directory:
   ```bash
   export TYPST_PACKAGE_CACHE_PATH=/path/to/offline-cache
   typst compile main.typ
   ```

---

## 6. API Reference

### 6.1 Exported Symbols (`lib.typ`)

```typst
#import "@preview/modern-cqu-thesis:0.1.0": (
  thesis,
  three-line-table,
  four-line-table,
  bilingual-caption,
  quote-block,
  inline-cite,
  anonymize,
  symbols-table,
  appendix,
  achievements,
  dataset,
  acknowledgments,
  theorem, definition, lemma, proposition, corollary, example, remark, proof,
)
```

### 6.2 `thesis(...)` Parameters

| Parameter | Type | Default | Allowed Values & Behavior |
|---|---|---|---|
| `doctype` | `str` | `"bachelor"` | `"bachelor"` \| `"master"` \| `"doctor"` |
| `category` | `str` | `auto` | `auto` → `"science"` (bachelor) / `"academic"` (grad).<br>Bachelor: `"science"` \| `"humanities"` (aliases `"engineering"` → `"science"`, `"liberal"`/`"arts"` → `"humanities"`).<br>Graduate: `"academic"` \| `"professional"`. |
| `discipline-category` | `str` | `"science"` | `"science"` \| `"humanities"`. Selects graduate English degree (`Master of Science` vs `Master of Arts`) and graduate humanities headings (`第一章` / `第一节` / `一、` / `（一）` / `1.`; undergraduate humanities uses `category: "humanities"` with the same 2023 unified numbering and Songti L4). |
| `engineering` | `bool` | `false` | Valid only when `doctype in ("master", "doctor")` and `category == "professional"`: `true` uses G4 engineering phrasing; `false` uses G3 non-engineering phrasing. Fails with a bilingual `assert` on `bachelor` or `academic`. |
| `twoside` | `bool` | `true` | `true`: `inside: 35mm, outside: 25mm`, odd-page major section starts, even/odd centered headers, and blank-page header/footer suppression (single-sided cover/title/declaration sheets keep `left: 35mm, right: 25mm`).<br>`false`: `left: 35mm, right: 25mm`, left/right headers, no blank pages. |
| `anonymous` | `bool` | `false` | Blind review: masks PII (`"***"`), omits declaration, acknowledgments, and dataset (excluding them from TOC), masks `anonymize(...)` blocks, and hides `achievements` when `show-achievements` is `auto`. |
| `bilingual-caption` | `auto \| bool` | `auto` | `auto` resolves to `false` for `bachelor` and `true` for `master`/`doctor`. |
| `bib-style` | `str` | `"numeric"` | `"numeric"` (`gb-7714-2015-numeric`) \| `"author-date"` (`gb-7714-2015-author-date`) \| `"note"` (`gb-7714-2015-note`). |
| `bib-csl` | `none \| str \| bytes` | `none` | Custom `.csl` style overriding `bib-style`. When using the Typst Universe package, pass `read("custom.csl", encoding: none)` (`bytes`) so it resolves from your project directory. |
| `font-set` | `str` | `"auto"` | `"auto"` \| `"windows"` \| `"mac"` \| `"linux"` \| `"fandol"` \| `"custom"`. |
| `fonts` | `dictionary` | `(:)` | Partial or full override keys: `songti`, `heiti`, `kaiti`, `fangsong`, `serif`, `sans`, `mono`, `math` (`str` or `array` of `str`). |
| `fakebold` | `auto \| bool` | `auto` | `auto` enables `show-cn-fakebold` for `"windows"`, `"mac"`, `"auto"`, `"custom"` and preserves native bold on `"fandol"` and `"linux"`. |
| `fakeitalic` | `bool` | `false` | Enables `show-cn-fakeitalic` for CJK glyphs lacking native italic faces. |
| `emblem` | `auto \| none \| content` | `auto` | `auto` embeds `assets/cqu-emblem.png` (`35mm` wide); accepts custom `image(...)` or `none`. |
| `header-size` | `auto \| length` | `auto` | `auto` resolves to `9pt` for `bachelor` and `10.5pt` for `master`/`doctor` (per G1 `P218`). |
| `info` | `dictionary` | `(:)` | Metadata dictionary (see §6.3). |
| `abstract-zh` | `none \| content` | `none` | Chinese abstract body. |
| `keywords-zh` | `array` | `()` | Chinese keywords array (joined by `；`, no trailing punctuation). |
| `abstract-en` | `none \| content` | `none` | English abstract body. |
| `keywords-en` | `array` | `()` | English keywords array (joined by `; `, no trailing punctuation). |
| `show-toc` | `bool` | `true` | Render Table of Contents. |
| `show-lof` | `bool` | `false` | Render List of Figures (and English `List of Figures` when `bilingual-caption` is `true`). |
| `show-lot` | `bool` | `false` | Render List of Tables (and English `List of Tables` when `bilingual-caption` is `true`). |
| `symbols` | `none \| content \| array` | `none` | Symbols/abbreviations content or `((sym, desc), ...)` pairs. |
| `bibliography` | `none \| content` | `none` | Native `std.bibliography(...)` content. |
| `appendices` | `none \| content` | `none` | Appendices content passed to `thesis(...)` via `appendices: appendix[...]` (placed after Bibliography, auto-formatted as `附录 A` / `图 A.1` / `(A.1)`). |
| `achievements` | `none \| content` | `none` | Graduate innovative achievements list. |
| `show-achievements` | `auto \| bool` | `auto` | `auto` hides achievements when `anonymous: true`; set `true` with `anonymize(...)` to keep redacted achievements during blind review. |
| `dataset` | `none \| dictionary \| content` | `none` | Graduate 23+1 field dataset (auto-fills shared metadata from `info`; omitted when `anonymous: true`). |
| `acknowledgments` | `none \| content` | `none` | Acknowledgments section (omitted when `anonymous: true`). |
| `body` | `content` | (positional) | Main thesis body passed via `#show: thesis.with(...)`. |

### 6.3 `info` Dictionary Schema

Unknown keys inside `info`, `fonts`, or `dataset` fail immediately with bilingual `assert` diagnostics.

| Key | Type | Requirement / Default | Description |
|---|---|---|---|
| `title` / `subtitle` | `str \| content` | `title` **required**; `subtitle` `none` | Chinese title & subtitle |
| `title-en` / `subtitle-en` | `str \| content` | `""` / `none` | English title & subtitle |
| `author` / `author-en` | `str` | `author` **required** (unless `anonymous`); `""` | Author name (e.g., `"ZHANG San"`) |
| `student-id` | `str` | **Required for `bachelor`** (unless `anonymous`) | Student ID |
| `supervisor` / `supervisor-en` | `str \| array` | `supervisor` **required** (unless `anonymous`) | Primary supervisor(s) |
| `assistant-supervisor` / `assistant-supervisor-en` | `none \| str \| array` | `none` | Assistant / co-supervisor(s) |
| `external-supervisor` / `external-supervisor-en` | `none \| str` | `none` | External / industry supervisor |
| `college` / `college-en` | `str` | `""` | School / College name |
| `major` / `major-en` | `str` | `""` | Major name |
| `discipline-class` / `discipline-en` | `str` | `""` | Chinese discipline class (e.g., `"工学"`) & English 1st-level discipline / professional category |
| `research-field` / `research-field-en` | `str` | `""` | Research field / professional domain |
| `chair` | `str` | `""` | Defense committee chair |
| `date` / `date-en` | `str` | `""` | Submission/degree date (`"2026年6月"` / `"June 2026"`) |
| `clc` / `udc` / `school-code` | `str` | `""` / `""` / `"10611"` | CLC, UDC, and CQU institution code (`10611`) |
| `secret-level` / `secret-years` | `str` / `none \| int \| str` | `"公开"` / `none` | `"公开"` \| `"内部"` \| `"秘密"` \| `"机密"` and years |
| `equivalent-education` | `bool` | `false` | Equivalent-education graduate applicant marker |
| `declaration-type` | `str` | `"public"` | `"public"` \| `"delayed"` \| `"secret"` |
| `declaration-scan` | `none \| content` | `none` | Signed declaration scan image replacing the generated declaration page |

### 6.4 `dataset` 23+1 Fields (2023 Graduate Appendix 4)

Passing a `dictionary` to `dataset` supports these exact 24 keys (auto-inheriting shared fields from `info` when omitted):
`keywords`, `secret-level` (delayed maps to `"公开"`), `clc`, `degree-grantor` (`"重庆大学"`), `degree-grantor-code` (`"10611"`), `degree-category`, `degree-level`, `title`, `subtitle`, `language` (`"中文"`), `author`, `student-id`, `training-unit` (`"重庆大学"`), `training-unit-code` (`"10611"`), `major`, `research-field`, `study-years`, `degree-year`, `submit-date`, `total-pages` (`auto`), `supervisor`, `supervisor-title`, `chair`, and `electronic-format` (`"文本"`).

### 6.5 Component Usage Examples

```typst
// 1. Breakable three-line table with bilingual caption
#figure(
  three-line-table(
    columns: 3,
    header: ([Method], [Accuracy], [Latency (ms)]),
    [Baseline], [91.2%], [14.5],
    [Proposed], [96.8%], [11.2],
  ),
  caption: bilingual-caption("不同方法性能对比", "Performance comparison of different methods"),
) <tab:perf>

// 2. Standalone quote block & inline citation
#quote-block[Indented 4-character Kaiti standalone quotation block.]

See Ref. #inline-cite(<key1>) and Chapter @sec:intro.

// 3. Pass appendices & achievements as named arguments to thesis.with(...)
#show: thesis.with(
  // ...
  appendices: appendix[
    = Supplementary Experimental Data <app:data>
    Figures and equations here automatically number as 图 A.1 and (A.1).
  ],
  achievements: achievements[
    + #anonymize[Zhang San, Li Si]. Automated Typesetting Research[J]. Computer Science, 2026.
  ],
)
```

---

## 7. Cross-Platform Fonts & Micro-Typography

1. **Eliminating Unknown-Font Warnings**: `font-set: "auto"` chains Windows, macOS, and Linux/Fandol fonts so any host compiles without errors, though Typst prints warnings for missing families earlier in the tuple. Set `font-set` to `"windows"`, `"mac"`, `"linux"`, or `"fandol"` for **0-warning** builds.
2. **Fake Bold vs. Native Bold**: `fakebold: auto` activates `@preview/cuti:0.4.0` `show-cn-fakebold` for `"windows"`, `"mac"`, `"auto"`, and `"custom"` (where `SimSun`/`KaiTi`/`FangSong` lack bold weights), while preserving true native Bold weights on `"fandol"` (`FandolSong-Bold`) and `"linux"` (`Noto Serif CJK SC Bold`).
3. **Exact `20pt` Fixed Leading**: Both `12pt` body text and `10.5pt` tables/bibliography/appendices lock `top-edge: 0.88em, bottom-edge: -0.12em` with `leading: 20pt - 1em` to keep a strict `20.0pt` baseline-to-baseline rhythm.

---

## 8. FAQ

- **Q1: Why do English multi-author (>3) bibliography entries print `等` instead of `et al.`, and how should I pass a custom CSL?**  
  In Typst `0.15.1`, built-in `gb-7714-2015-*` CSL styles follow the document's `lang: "zh"` setting and render `, 等.` on English >3-author works (and `卷 XX` on proceedings). If your department strictly requires `et al.`, override the style via `bib-csl`.  
  **Important path note**: When importing `@preview/modern-cqu-thesis:0.1.0` from Typst Universe, passing a string path to `bib-csl` resolves relative to `src/utils/bib.typ` inside the package cache instead of your project folder. Always pass `bytes` via `read("custom.csl", encoding: none)` from your own `.typ` file:
  ```typst
  #show: thesis.with(
    // ...
    bib-csl: read("custom.csl", encoding: none),
    bibliography: bibliography("refs.bib"),
  )
  ```
- **Q2: Why are blank even pages appearing in `twoside: true` mode?**  
  CQU double-sided printing requires chapters and major front/back sections to begin on odd (right-hand) pages. Blank even pages automatically suppress headers and page numbers via metadata queries. Set `twoside: false` for digital review without blank pages.
- **Q3: What happens if a page has more than 10 footnotes?**  
  Footnotes `1`–`10` render per-page as `①`–`⑩`; footnotes `11+` fall back gracefully to `[11]` instead of throwing a fatal error.
- **Q4: How do I handle MIS-internal cover or declaration variations?**  
  Check `⚠️ [待人工核对]` items in [`compliance-checklist.md`](compliance-checklist.md). You can embed a signed official declaration scan via `info.declaration-scan` or omit the emblem with `emblem: none`.
