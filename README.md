<div align="center">

<a href="https://github.com/Yuke-learning/modern-cqu-thesis">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/banner.png" alt="modern-cqu-thesis — 重庆大学学位论文现代 Typst 模板" width="100%" />
</a>

# modern-cqu-thesis：重庆大学学位论文 Typst 模板

[![Typst](https://img.shields.io/badge/Typst-%E2%89%A50.14.0%20(verified%200.15.1)-239dad?style=flat-square&logo=typst&logoColor=white)](https://typst.app/)
[![GitHub release](https://img.shields.io/github/v/release/Yuke-learning/modern-cqu-thesis?style=flat-square&color=00479D&label=Release)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest)
[![CI](https://img.shields.io/github/actions/workflow/status/Yuke-learning/modern-cqu-thesis/ci.yml?style=flat-square&label=CI%20Matrix)](https://github.com/Yuke-learning/modern-cqu-thesis/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE)
[![Stars](https://img.shields.io/github/stars/Yuke-learning/modern-cqu-thesis?style=flat-square&color=f59e0b)](https://github.com/Yuke-learning/modern-cqu-thesis/stargazers)

**非官方**重庆大学（Chongqing University, CQU）学位论文现代 [Typst](https://typst.app/) 排版模板，基于**2023/2024 最新官方规范与 Word/MIS 原件实测**从零原创实现，完整覆盖**普通本科**、**硕士**与**博士**学位论文。

[English README](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/README-en.md) ·
[中文使用指南](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) ·
[English Guide](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) ·
[规范差异说明](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) ·
[官方合规清单](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) ·
[官方原件归档](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references)

</div>

---

## 模板特色

- **全学位与培养类别覆盖**：
  - **普通本科 (`"bachelor"`)**：严格对齐《重庆大学普通本科毕业论文（设计）撰写规范化要求（2023年修订）》及官方 Word 模板实测；支持理工（`"science"`）与人文社科（`"humanities"`，采用 2023 统一 `第一章`/`第一节`/`一、`/`（一）` 体系）、无下划线黑体封面、单双面页眉与末尾无页码声明页。
  - **硕士 (`"master"`) / 博士 (`"doctor"`)**：严格对齐《重庆大学博士、硕士学位论文格式标准（2023年修订）》与 G2/G3/G4 题名页通知；支持学术（`"academic"`）与专业（`"professional"`，区分工程类/非工程类）、**2023 MIS 常规 / 缓公开 / 涉密三版逐字声明与授权书**、中英双语图表题注及 23+1 项学位论文数据集。
- **单双面印刷与空白页智能抑制 (`twoside`)**：
  - `twoside: true`：自动设置 `inside: 35mm / outside: 25mm` 装订线留白、章与主要板块奇数（右）页起排、奇偶居中页眉，并自动抑制空白偶数页的页眉与页码；封面、题名页及声明页强制保持单面装订边距（`left: 35mm, right: 25mm`）。
  - `twoside: false`：采用 `left: 35mm / right: 25mm` 与左校名右章名页眉、无空白页，适合电子审阅及 <30 页（本科）/ <70 页（硕博）单面打印。
- **一键盲审脱敏 (`anonymous: true`)**：
  - 依据《重庆大学博士、硕士学位论文评阅管理办法（2024年修订）》（重大校发〔2025〕4号），自动将作者、学号、各级导师、答辩主席脱敏为 `***` 且不破坏封面排版，自动隐藏声明页、致谢与数据集（同步从目录剔除），并清除 PDF 作者元数据、提供 `anonymize(...)` 内联脱敏辅助函数。
- **毫秒级编译、精确中文排版与极简依赖**：
  - 基于 Typst `>= 0.14.0`（在 `0.15.1` 实测校准），锁定 **`20.0pt` 精确固定行距**（12pt 正文与 10.5pt 表格/文献/附录统一）、全段 `2em` 首行缩进、中文标点避头尾、可跨页重复表头的三线表/四线表（支持线宽覆写）、每页独立重排的圆圈脚注（`①–⑩` 及超 10 条平滑降级）与内置 `GB/T 7714-2015` 参考文献体例。
  - **仅锁定唯一轻量依赖 `@preview/cuti:0.4.0`**（2.4 KB，MIT）处理传统中文字体伪粗体/伪斜体，无其他冗余第三方依赖。
- **三层跨平台字体回退 + 强参数校验 + 全矩阵 CI**：
  - 内置 `"auto"` / `"windows"` / `"mac"` / `"linux"` / `"fandol"`（纯开源零警告 CI 预设）与 `"custom"` 字体方案；`validate.typ` 提供 22 项中英双语显式 `assert` 校验，每次提交由 GitHub Actions 自动执行全学位 54 项回归测试与 Typst Universe 预检。

---

## 渲染效果预览

### 1. 封面与中英文题名页（本科 / 硕博 / 专业学位 G4）

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-covers.png" alt="封面与中英文题名页预览" width="100%" />
</p>

### 2. 2023 MIS 声明授权书、三级目录与正文排版

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-interior.png" alt="声明页、目录与正文排版预览" width="100%" />
</p>

### 3. 人文社科标题、一键盲审脱敏与跨页长表压力测试

<p align="center">
  <img src="https://raw.githubusercontent.com/Yuke-learning/modern-cqu-thesis/main/docs/images/preview-modes.png" alt="人文社科、盲审与跨页长表预览" width="100%" />
</p>

> 完整示例 PDF（硕士默认模板、本科理工双面、本科人文单面、博士盲审版）可直接前往 [GitHub Releases](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) 下载查阅；或在本地执行 `python3 scripts/render_pages.py` 导出全部 10 套测试集逐页高清 PNG。

---

## 获取与快速上手

### 方式一：通过 Typst CLI 初始化（Typst Universe 上架后）

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile main.typ
```

### 方式二：克隆本仓库本地编译（当前推荐）

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# 默认自动字体回退编译
typst compile --package-path .. template/main.typ thesis.pdf

# 匹配操作系统零警告编译（windows / mac / linux / fandol）
typst compile --package-path .. --input font-set=mac template/main.typ thesis.pdf

# 一键导出盲审版 PDF
typst compile --package-path .. --input anonymous=true template/main.typ thesis-blind.pdf
```

> 推荐使用 **VS Code + [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)** 获得实时预览与 `@cite` 参考文献补全；离线/校园内网环境及 Typst Web App 配置方法请见 [中文使用指南](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md)。

<details>
<summary><b>点击展开：最小可运行论文示例（<code>main.typ</code>）</b></summary>

```typst
#import "@preview/modern-cqu-thesis:0.1.0": (
  thesis, three-line-table, four-line-table, bilingual-caption, appendix, acknowledgments,
)

#show: thesis.with(
  doctype: "master",              // "bachelor" | "master" | "doctor"
  category: "academic",           // 本科: "science" | "humanities"；硕博: "academic" | "professional"
  discipline-category: "science", // "science" | "humanities"
  twoside: true,                  // true: 双面装订与奇偶页眉；false: 单面电子版
  anonymous: false,               // true: 一键盲审脱敏
  font-set: "auto",               // "auto" | "windows" | "mac" | "linux" | "fandol" | "custom"
  info: (
    title: "现代 Typst 重庆大学学位论文排版规范研究",
    title-en: "Research on Modern Typst Typesetting Specification for Chongqing University Theses",
    author: "张三",
    author-en: "ZHANG San",
    student-id: "20230001",
    supervisor: "李四 教授",
    supervisor-en: "Prof. LI Si",
    college: "计算机学院",
    college-en: "College of Computer Science",
    discipline-class: "工学",
    major: "计算机科学与技术",
    discipline-en: "Computer Science and Technology",
    research-field: "文档排版与编译技术",
    chair: "王五 教授",
    date: "2026年6月",
    date-en: "June 2026",
    clc: "TP391",
    declaration-type: "public",   // 硕博三版 MIS 声明: "public" | "delayed" | "secret"
  ),
  abstract-zh: [这里是中文摘要正文……],
  keywords-zh: ("重庆大学", "学位论文", "Typst", "排版规范"),
  abstract-en: [This is the English abstract...],
  keywords-en: ("Chongqing University", "Thesis", "Typst", "Typesetting"),
  bibliography: bibliography("refs.bib"),
  acknowledgments: acknowledgments[感谢导师与家人……],
)

= 绪论
正文内容……
```

</details>

---

## 核心参数与字体速查

### 学位与模式参数

| 参数 | 可选值 | 默认值 | 说明 |
|---|---|---|---|
| `doctype` | `"bachelor"` \| `"master"` \| `"doctor"` | `"bachelor"` | 论文学位级别 |
| `category` | 本科：`"science"` \| `"humanities"`<br>硕博：`"academic"` \| `"professional"` | `auto` | 自动映射为本科 `"science"` 或硕博 `"academic"` |
| `discipline-category` | `"science"` \| `"humanities"` | `"science"` | 硕博英文学位名（`Master of Science` / `Arts`）与人文社科章标题（`第一章`） |
| `engineering` | `bool` | `false` | 仅限硕博 `"professional"`：区分工程类（G4，含领域）与非工程类（G3，不填领域） |
| `twoside` | `bool` | `true` | 双面装订边距、奇偶页眉、右页起排与空白页抑制 / 单面电子版 |
| `anonymous` | `bool` | `false` | 一键盲审脱敏（隐去 PII、声明、致谢、数据集及 PDF 元数据） |
| `bilingual-caption` | `auto` \| `bool` | `auto` | `auto` 时本科默认仅中文（`false`），硕博默认中英双语（`true`） |
| `bib-style` / `bib-csl` | `"numeric"` \| `"author-date"` \| `"note"` | `"numeric"` | GB/T 7714-2015 文献体例，支持 `bib-csl: read("custom.csl", encoding: none)` 覆盖 |
| `font-set` / `fonts` | `"auto"` \| `"windows"` \| `"mac"` \| `"linux"` \| `"fandol"` \| `"custom"` | `"auto"` | 三层跨平台字体回退预设，支持 `fonts: (...)` 局部覆写 |

### 跨平台字体预设

| `font-set` | 宋体 (Songti) | 黑体 (Heiti) | 楷体 (Kaiti) | 仿宋 (FangSong) | 西文衬线 (Serif) | 伪粗体 (`fakebold`) |
|---|---|---|---|---|---|---|
| `"windows"` | `SimSun` | `SimHei` | `KaiTi` | `FangSong` | `Times New Roman` | 默认开启 |
| `"mac"` | `Songti SC` | `Heiti SC` | `Kaiti SC` | `STFangsong` | `Times New Roman` | 默认开启 |
| `"linux"` | `Noto Serif CJK SC` | `Noto Sans CJK SC` | `LXGW WenKai` | `FandolFang R` | `Liberation Serif` | 默认关闭（原生粗体） |
| `"fandol"` | `FandolSong` | `FandolHei` | `FandolKai` | `FandolFang R` | `TeX Gyre Termes` | 默认关闭（原生粗体） |
| `"auto"` | Windows → macOS → Linux/Fandol 三层回退 | 三层回退 | 三层回退 | 三层回退 | `Times New Roman` → 开源 | 默认开启 |

---

## 文档与官方原件证据库

为便于导师、学院教务老师及同学快速核对每一项排版依据，本仓库保留了全部无隐私水印的官方规范与原始模板文件（归档于 [`docs/references/`](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references)，并在 `typst.toml` 中排除，不影响 Typst Universe 包体积）：

| 文档 / 目录 | 说明 |
|---|---|
| [中文使用指南 (`docs/guide-zh.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-zh.md) | 完整上手教程、VS Code Tinymist、Web App、离线缓存与全量 API 契约 |
| [English Guide (`docs/guide-en.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/guide-en.md) | Full English documentation, API reference, font presets, and troubleshooting |
| [规范差异说明 (`docs/spec-diff.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/spec-diff.md) | 重庆大学 2023/2024 最新官方规范 vs 2007 旧版 vs `CQUThesis`（LaTeX）逐项对照 |
| [官方合规清单 (`docs/compliance-checklist.md`)](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md) | 逐条官方要求 → 实现符号 → 测试/Word XML/视觉验证状态追溯表 |
| [官方原件归档 (`docs/references/`)](https://github.com/Yuke-learning/modern-cqu-thesis/tree/main/docs/references) | 含 2023 本科撰写规范化要求 PDF、官方本科 `.doc` 模板、2023 研究生 MIS 三版声明与附件 1–4 共 10 份零隐私原件 |
| [编译示例 PDF (`Releases`)](https://github.com/Yuke-learning/modern-cqu-thesis/releases/latest) | 开箱查阅本科理工/人文、硕士学术、博士盲审版完整输出 PDF |

---

## 提问、反馈与贡献

- 遇到排版细则更新、学院特殊规范或 Bug，欢迎提交 [GitHub Issues](https://github.com/Yuke-learning/modern-cqu-thesis/issues)（附最小复现代码与学院通知截图更佳）。
- 欢迎通过 Pull Request 参与维护，提交前请阅读 [CONTRIBUTING.md](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/CONTRIBUTING.md) 并运行 `bash tests/run_tests.sh && python3 scripts/preflight.py`。

---

## 致谢 / Acknowledgements

- 诚挚感谢重庆大学经典 LaTeX 毕业论文模板 [`nanmu42/CQUThesis`](https://github.com/nanmu42/CQUThesis) 原作者李振南及社区贡献者（含 [`Yuke-learning/CQUThesis`](https://github.com/Yuke-learning/CQUThesis)），本项目在规范条目梳理与仓库展示设计上深受启发；
- 感谢 [Typst](https://typst.app/) 开发团队、[`@preview/cuti`](https://typst.app/universe/package/cuti) 作者，以及 `modern-nju-thesis`、`modern-sjtu-thesis`、`modern-pku-thesis` 等中文高校 Typst 开源社区探索的宝贵经验；
- 感谢母校重庆大学蓝盟与 [重庆大学开源软件镜像站](https://mirrors.cqu.edu.cn/) 长期为开源社区提供的基础设施支持。

---

## 原创声明、免责声明与开源协议

1. **100% 净室原创声明**：`CQUThesis` 采用 LPPL 协议发布。`modern-cqu-thesis` 是基于重庆大学官方公开规范与 Typst 原生排版能力**从零独立编写（clean-room implementation）**的 MIT 开源项目，未复制或移植任何受 LPPL 约束的 LaTeX 代码。
2. **非官方免责声明**：本项目为学生与社区维护的**非官方开源模板**，与重庆大学官方无隶属或背书关系。各学院可能存在年度补充细则（含书脊与查重阈值，见 [合规清单](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/docs/compliance-checklist.md)），提交终稿前请务必对照本学院当年通知与学校官方系统要求进行人工终审。
3. **开源协议与商标/官方原件除外条款**：本项目源码采用 [MIT License](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/LICENSE) 开源；其中 `assets/cqu-emblem.png` 为重庆大学校徽注册商标/VI 资产（见 [`assets/README.md`](https://github.com/Yuke-learning/modern-cqu-thesis/blob/main/assets/README.md)），`docs/references/` 内归档文件版权归重庆大学所有，上述非原创官方资产均**不包含在 MIT 授权范围内**，仅限重庆大学学位论文排版与规范对照使用。
