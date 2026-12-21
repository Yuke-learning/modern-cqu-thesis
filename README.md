<div align="center">

<a href="https://github.com/Yuke-learning/modern-cqu-thesis">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/banner.png" alt="modern-cqu-thesis — 重庆大学学位论文 Typst 排版模板" width="100%" />
</a>

# modern-cqu-thesis：重庆大学学位论文 Typst 模板

[![Typst](https://img.shields.io/badge/Typst-%E2%89%A50.14.0-00479D?style=flat-square&logo=typst&logoColor=white)](https://typst.app/)
[![GitHub release](https://img.shields.io/github/v/release/Yuke-learning/modern-cqu-thesis?style=flat-square&color=1B64B8&label=Release)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest)
[![CI](https://img.shields.io/github/actions/workflow/status/Yuke-learning/modern-cqu-thesis/ci.yml?style=flat-square&label=CI)](https://github.com/Yuke-learning/modern-cqu-thesis/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE)

**非官方**重庆大学（Chongqing University, CQU）学位论文 [Typst](https://typst.app/) 排版模板，依据**2023/2024 公开官方规范、本科官方 Word 模板及研究生 MIS 声明原件**编写，覆盖**普通本科**、**硕士**与**博士**学位论文。

[English README](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/README-en.md) ·
[中文使用指南](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) ·
[English Guide](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) ·
[规范差异说明](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) ·
[官方合规清单](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) ·
[官方原件归档](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references)

</div>

---

## 模板特性

- **全学位与培养类别覆盖**：
  - **普通本科（`"bachelor"`）**：对照《重庆大学普通本科毕业论文（设计）撰写规范化要求（2023年修订）》及官方 Word 模板；支持理工（`"science"`）与人文社科（`"humanities"`，2023 统一 `第一章` / `第一节` / `一、` / `（一）` 体系）、无下划线黑体封面、单双面页眉与末尾无页码原创性声明页。
  - **硕士（`"master"`）/ 博士（`"doctor"`）**：对照《重庆大学博士、硕士学位论文格式标准（2023年修订）》与 G2/G3/G4 题名页要求；支持学术（`"academic"`）与专业学位（`"professional"`，自动区分工程类 G4 与非工程类 G3）、2023 MIS 常规 / 缓公开 / 涉密三版声明与授权书、中英双语图表题注及 23+1 项学位论文数据集。
- **单双面印刷与空白页控制（`twoside`）**：
  - `twoside: true`：自动应用 `inside: 35mm / outside: 25mm` 装订线、主要板块奇数右页起排、奇偶居中页眉，并自动隐藏空白偶数页的页眉与页码；封面、题名页及声明页保持单面边距（`left: 35mm, right: 25mm`）。
  - `twoside: false`：采用 `left: 35mm / right: 25mm` 与左校名右章名页眉、不插空白页，适合电子审阅以及本科 <30 页 / 硕博 <70 页的单面打印。
- **一键盲审脱敏（`anonymous: true`）**：
  - 对照《重庆大学博士、硕士学位论文评阅管理办法（2024年修订）》（重大校发〔2025〕4号），自动将作者、学号、各级导师、答辩主席脱敏为 `***` 并保持版面稳定，自动隐藏声明页、致谢与数据集（同步从目录移除），清空 PDF 作者元数据，并提供 `#anonymize[...]` 内联脱敏辅助函数。
- **中文排版细节与极简依赖**：
  - 面向 Typst `>= 0.14.0`（已在 `0.15.1` 实测），正文（12pt）与表格/参考文献/附录（10.5pt）统一锁定 `20.0pt` 固定行距；提供 `2em` 首行缩进、跨页自动重复表头的三线表/四线表、按页重排的圆圈脚注（`①–⑩` 及超 10 条平滑降级）与 `GB/T 7714-2015` 参考文献体例。
  - 仅锁定引入单一轻量依赖 `@preview/cuti:0.4.0`（2.4 KB，MIT）处理中文字体伪粗体/伪斜体，支持校园内网离线缓存。
- **跨平台字体预设与友好参数校验**：
  - 内置 `"windows"` / `"mac"` / `"linux"` / `"fandol"` / `"auto"` / `"custom"` 字体预设，无 Windows 商业字体亦可正常编译；参数拼写或类型错误将给出明确的中英双语报错提示。

---

## 渲染效果预览

> 点击任意预览图可查看大图；完整示例 PDF（硕士默认模板、本科理工双面、本科人文单面、博士盲审版）可在 [GitHub Releases](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) 直接下载。

### 1. 封面、盲审脱敏与英文题名页

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-covers.png" alt="本科封面、博士盲审封面与工程类专业学位英文题名页预览" width="100%" />
</p>

### 2. 理工双语图表与人文社科正文排版

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-interior.png" alt="理工双语图表公式三线表与人文社科统一标题圆圈脚注预览" width="100%" />
</p>

### 3. 2023 MIS 声明授权书、三级目录与参考文献

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-modes.png" alt="2023 MIS 独创性声明授权书、三级目录与 GB/T 7714-2015 参考文献预览" width="100%" />
</p>

---

## 快速上手

### 第 1 步：安装 Typst（要求 `>= 0.14.0`）

```bash
# Windows (PowerShell)
winget install Typst.Typst

# macOS (Homebrew)
brew install typst

# Linux (Cargo) 或直接在浏览器使用 https://typst.app/
cargo install --locked typst-cli
```

> 推荐搭配 **VS Code + [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)** 扩展，支持实时预览与 `@key` 参考文献补全。

### 第 2 步：克隆仓库直接编译（当前推荐）

仓库内提供了开箱即用的 `examples/bachelor.typ`（本科）与 `examples/master.typ`（硕博）本地入口，克隆后一条命令即可编译出 PDF（按本机系统选择 `font-set=windows` / `mac` / `linux` / `fandol` 可避免缺失字体警告）：

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# 本科毕业论文（macOS / Linux 请将 font-set=windows 改为 font-set=mac 或 font-set=linux）
typst compile --root . --input font-set=windows examples/bachelor.typ thesis-bachelor.pdf

# 硕士 / 博士学位论文
typst compile --root . --input font-set=windows examples/master.typ thesis-master.pdf

# 一键导出盲审版（也支持 --input twoside=false 切换单面电子版）
typst compile --root . --input font-set=windows --input anonymous=true examples/master.typ thesis-master-blind.pdf
```

> 首次编译验证通过后，用 VS Code 打开仓库文件夹并启用 Tinymist 扩展，即可直接编辑 `examples/bachelor.typ` 或 `examples/master.typ` 并获得实时预览（完整 Tinymist 配置见 [中文使用指南 §2](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md#2-vs-code--tinymist-与实时预览配置)）。

<details>
<summary><b>将本仓库链接到本地 <code>@preview</code> 缓存以直接编译 <code>template/main.typ</code></b></summary>

```bash
# macOS
mkdir -p ~/Library/Caches/typst/packages/preview/modern-cqu-thesis
ln -s "$(pwd)" ~/Library/Caches/typst/packages/preview/modern-cqu-thesis/0.1.0

# Linux
mkdir -p ~/.cache/typst/packages/preview/modern-cqu-thesis
ln -s "$(pwd)" ~/.cache/typst/packages/preview/modern-cqu-thesis/0.1.0

# 链接后可直接编译 template/main.typ（支持 font-set / anonymous / twoside 参数）
typst compile --input font-set=mac template/main.typ thesis.pdf
typst compile --input font-set=mac --input anonymous=true template/main.typ thesis-blind.pdf
```

Windows PowerShell 可将本仓库复制到 `%LOCALAPPDATA%\typst\packages\preview\modern-cqu-thesis\0.1.0\`。离线环境缓存 `@preview/cuti:0.4.0` 详见 [中文使用指南](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md#5-离线--网络受限环境用法previewcuti040)。

</details>

### 第 3 步：Typst Universe 上架后一键初始化

上架 [Typst Universe](https://typst.app/universe/) 后，无需克隆仓库，直接运行：

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile --input font-set=windows main.typ
```

<details>
<summary><b>最小可运行示例（零外部文件依赖，可直接复制运行）</b></summary>

在仓库根目录新建 `my-thesis.typ`（若已通过 `@preview` 安装，将首行改为 `#import "@preview/modern-cqu-thesis:0.1.0": *`）：

```typst
#import "lib.typ": *

#show: thesis.with(
  doctype: "bachelor",        // 本科 "bachelor" | 硕士 "master" | 博士 "doctor"
  category: "science",        // 本科: "science" | "humanities"；硕博: "academic" | "professional"
  twoside: false,             // 电子审阅或不足 30 页建议 false；双面打印改为 true（会插入空白偶数页）
  anonymous: false,           // 设为 true 即一键盲审脱敏
  font-set: "windows",        // 按系统选用: "windows" | "mac" | "linux" | "fandol" | "auto"
  info: (
    title: "面向重庆大学本科毕业论文的自动排版系统设计与实现",
    title-en: "Design and Implementation of an Automated Thesis Typesetting System for CQU",
    author: "张三",
    author-en: "Zhang San",
    student-id: "20220001",
    supervisor: "李四 教授",
    supervisor-en: "Prof. Li Si",
    college: "计算机学院",
    college-en: "College of Computer Science",
    major: "计算机科学与技术",
    major-en: "Computer Science and Technology",
    date: "2026年6月",
    date-en: "June 2026",
  ),
  abstract-zh: [这里是中文摘要正文。],
  keywords-zh: ("重庆大学", "毕业论文", "Typst"),
  abstract-en: [This is the English abstract.],
  keywords-en: ("Chongqing University", "Thesis", "Typst"),
  acknowledgments: [衷心感谢导师与同学在论文撰写过程中的指导与帮助。],
)

= 绪论

== 研究背景

正文段落自动应用小四号宋体、20pt 固定行距与 2 字符首行缩进。
```

保存后在仓库根目录运行（macOS / Linux 请先将 `font-set: "windows"` 改为 `"mac"` 或 `"linux"` 以消除缺字警告）：

```bash
typst compile my-thesis.typ
```

> 撰写**硕士 / 博士**论文时，将 `doctype` 改为 `"master"` 或 `"doctor"`、`category` 改为 `"academic"` 或 `"professional"`，并在 `info` 中补充 `discipline-class`、`discipline-en`、`research-field`、`chair`、`clc`、`declaration-type: "public"`（完整示例见 [`examples/master.typ`](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/examples/master.typ) 与 [`template/main.typ`](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/template/main.typ)）。如需参考文献，添加 `bibliography: std.bibliography("refs.bib")` 即可。

</details>

<details>
<summary><b>从 CQUThesis (LaTeX) 迁移对照速查</b></summary>

| 常见需求 | CQUThesis (LaTeX) | `modern-cqu-thesis` (Typst) |
|---|---|---|
| 双语图表题注 | `\bicaption{中文}{English}` | `caption: bilingual-caption("中文", "English")` |
| 上标 / 行内引用 | `\cite{key}` / `\textcite{key}` | `@key`（或 `#cite(<key>)`）/ `#inline-cite(<key>)` |
| 参考文献库 | `.bib` + `bibtex` / `biber` | 直接复用原 `.bib`：`bibliography: std.bibliography("refs.bib")` |
| 分章组织 | `\include{contents/chap1}` | `#include "chapters/chap1.typ"` |
| 三线表 / 四线表 | `booktabs` (`\toprule` / `\midrule` / `\bottomrule`) | `#three-line-table(...)` / `#four-line-table(...)`（跨页自动重复表头） |
| 盲审脱敏 | `blind` 文档类选项 | `anonymous: true`（或 `--input anonymous=true`）+ `#anonymize[...]` |
| 附录 / 成果 / 数据集 | `\appendix` / 自定义环境 | `appendices: appendix[...]` / `achievements: achievements[...]` / `dataset: (...)` |

</details>

---

## 核心参数与字体速查

### 常用模板参数

| 参数 | 可选值 | 默认值 | 说明 |
|---|---|---|---|
| `doctype` | `"bachelor"` \| `"master"` \| `"doctor"` | `"bachelor"` | 学位级别 |
| `category` | 本科：`"science"` \| `"humanities"`<br>硕博：`"academic"` \| `"professional"` | `auto` | 自动映射为本科 `"science"` 或硕博 `"academic"` |
| `discipline-category` | `"science"` \| `"humanities"` | `"science"` | 硕博英文学位名（`Master of Science` / `Arts`）与人文社科章标题（`第一章`） |
| `engineering` | `bool` | `false` | 仅限硕博 `"professional"`：区分工程类（G4，含领域）与非工程类（G3，不填领域） |
| `twoside` | `bool` | `true` | 双面装订边距、奇偶页眉、右页起排与空白页抑制 / 单面电子版 |
| `anonymous` | `bool` | `false` | 一键盲审脱敏（隐去 PII、声明、致谢、数据集及 PDF 元数据） |
| `bilingual-caption` | `auto` \| `bool` | `auto` | `auto` 时本科默认仅中文（`false`），硕博默认中英双语（`true`） |
| `show-toc` / `show-lof` / `show-lot` | `bool` | `true` / `false` / `false` | 控制目录、插图清单与附表清单（双语模式下自动生成英文 LOF/LOT） |
| `symbols` | `content` \| `array` | `none` | 主要符号及缩略词对照表（支持内容块或 `((符号, 说明), ...)` 二元组数组） |
| `appendices` | `content` | `none` | 附录内容（配合 `appendix[...]` 自动切换 `附录 A` / `图 A.1` / `式 (A.1)`） |
| `achievements` / `dataset` | `content` / `dictionary` | `none` | 硕博攻读学位期间创新成果、23+1 项学位论文数据集（盲审默认自动隐藏） |
| `info.declaration-type` / `info.declaration-scan` | `"public"` \| `"delayed"` \| `"secret"` / `image(...)` | `"public"` / `none` | 硕博 2023 MIS 三版声明切换，或在 `info` 中直接嵌入已签字声明扫描件 |
| `bib-style` / `bib-csl` | `"numeric"` \| `"author-date"` \| `"note"` | `"numeric"` | GB/T 7714-2015 文献体例，支持 `bib-csl: read("custom.csl", encoding: none)` 覆盖 |
| `font-set` / `fonts` | `"auto"` \| `"windows"` \| `"mac"` \| `"linux"` \| `"fandol"` \| `"custom"` | `"auto"` | 跨平台字体预设，支持 `fonts: (...)` 局部覆写 |

### 跨平台字体预设

| `font-set` | 宋体 (Songti) | 黑体 (Heiti) | 楷体 (Kaiti) | 仿宋 (FangSong) | 西文衬线 (Serif) | 伪粗体 (`fakebold`) |
|---|---|---|---|---|---|---|
| `"windows"` | `SimSun` | `SimHei` | `KaiTi` | `FangSong` | `Times New Roman` | 默认开启 |
| `"mac"` | `Songti SC` | `Heiti SC` | `Kaiti SC` | `STFangsong` | `Times New Roman` | 默认开启 |
| `"linux"` | `Noto Serif CJK SC` | `Noto Sans CJK SC` | `LXGW WenKai` | `FandolFang R` | `Liberation Serif` | 默认关闭（原生粗体） |
| `"fandol"` | `FandolSong` | `FandolHei` | `FandolKai` | `FandolFang R` | `TeX Gyre Termes` | 默认关闭（原生粗体） |
| `"auto"` | Windows → macOS → Linux/Fandol 三层回退 | 三层回退 | 三层回退 | 三层回退 | `Times New Roman` → 开源 | 默认开启 |

> **终稿印刷提示**：日常写作可直接使用对应操作系统的零警告预设（`"mac"` / `"linux"` / `"fandol"`）；提交打印装订终稿时，建议在 Windows 环境使用 `font-set: "windows"`（中易宋体/黑体 + Times New Roman），或在 macOS/Linux 安装对应字体并通过 `--font-path` 加载，以与学校 Word 模板字形保持一致。

---

## 文档与官方规范归档

为便于核对各项排版依据，本仓库归档了 10 份无隐私水印的重庆大学公开规范与官方模板原件（位于 [`docs/references/`](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references)，已在 `typst.toml` 中排除，不计入 Typst Universe 包体积）：

| 文档 / 目录 | 说明 |
|---|---|
| [中文使用指南 (`docs/guide-zh.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) | 环境配置、VS Code Tinymist、Web App、离线包缓存与完整 API 契约 |
| [English Guide (`docs/guide-en.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) | Full English documentation, API reference, font presets, and troubleshooting |
| [规范差异说明 (`docs/spec-diff.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) | 重庆大学 2023/2024 最新官方规范 vs 2007 旧版 vs `CQUThesis`（LaTeX）逐项对照 |
| [官方合规清单 (`docs/compliance-checklist.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) | 逐条官方要求 → 代码实现 → Word XML / 自动测试 / 视觉核对追溯表 |
| [官方原件归档 (`docs/references/`)](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references) | 含 2023 本科撰写规范化要求 PDF、官方本科 `.doc` 模板、2023 研究生 MIS 三版声明与附件 1–4 共 10 份原件 |
| [示例 PDF (`Releases`)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) | 开箱查阅本科理工/人文、硕士学术、博士盲审版完整输出 PDF |

---

## 反馈与贡献

- 遇到学院补充格式要求、规范更新或排版 Bug，欢迎提交 [GitHub Issues](https://github.com/Yuke-learning/modern-cqu-thesis/issues)（附最小复现代码或学院通知截图更佳）。
- 欢迎通过 Pull Request 参与改进，提交前请阅读 [CONTRIBUTING.md](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/CONTRIBUTING.md) 并运行 `bash tests/run_tests.sh && python3 scripts/preflight.py`（含全学位回归矩阵、22 项参数校验与 Typst Universe 打包预检）。

---

## 致谢 / Acknowledgements

- 诚挚感谢重庆大学经典 LaTeX 毕业论文模板 [`nanmu42/CQUThesis`](https://github.com/nanmu42/CQUThesis) 原作者李振南及社区贡献者（含 [`Yuke-learning/CQUThesis`](https://github.com/Yuke-learning/CQUThesis)），本项目在规范条目梳理与文档结构上深受启发；
- 感谢 [Typst](https://typst.app/) 开发团队、[`@preview/cuti`](https://typst.app/universe/package/cuti) 作者，以及 `modern-nju-thesis`、`modern-sjtu-thesis`、`modern-pku-thesis` 等中文高校 Typst 社区项目的宝贵实践；
- 感谢重庆大学蓝盟与 [重庆大学开源软件镜像站](https://mirrors.cqu.edu.cn/) 长期为开源社区提供的基础设施支持。

---

## 声明与开源协议

1. **独立原创实现**：`CQUThesis` 采用 LPPL 协议发布。`modern-cqu-thesis` 是基于重庆大学公开规范与 Typst 原生能力独立编写的 MIT 开源模板，未复制或移植任何受 LPPL 约束的 LaTeX 代码。
2. **非官方免责声明**：本项目为学生与社区维护的**非官方开源模板**，与重庆大学官方无隶属或背书关系。各学院可能存在年度补充细则（含书脊与查重阈值，见 [合规清单](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md)），提交终稿前请务必对照本学院当年通知与学校官方系统要求复核。
3. **开源协议与官方资产除外条款**：本项目源码采用 [MIT License](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE) 开源；其中 `assets/cqu-emblem.png` 为重庆大学校徽注册商标/VI 资产（见 [`assets/README.md`](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/assets/README.md)），`docs/references/` 内归档文件版权归重庆大学所有，上述非原创官方资产均**不包含在 MIT 授权范围内**，仅限重庆大学学位论文排版与规范对照使用。
