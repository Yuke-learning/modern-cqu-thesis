# `modern-cqu-thesis` 中文使用指南

本指南面向使用 [Typst](https://typst.app/) 撰写重庆大学本科毕业设计（论文）及硕士、博士学位论文的同学与研究者，涵盖环境配置、离线包缓存、完整 API 参数说明、跨平台字体调优与常见问题排查。

---

## 目录

1. [环境准备与快速上手](#1-环境准备与快速上手)
2. [VS Code + Tinymist 与实时预览配置](#2-vs-code--tinymist-与实时预览配置)
3. [Typst CLI 常用编译命令](#3-typst-cli-常用编译命令)
4. [Typst Web App 使用说明](#4-typst-web-app-使用说明)
5. [离线 / 网络受限环境用法（`@preview/cuti:0.4.0`）](#5-离线--网络受限环境用法previewcuti040)
6. [完整 API 参考](#6-完整-api-参考)
7. [跨平台字体、伪粗体与排版细节](#7-跨平台字体伪粗体与排版细节)
8. [常见问题 (FAQ)](#8-常见问题-faq)

---

## 1. 环境准备与快速上手

### 1.1 安装 Typst

本模板要求 **Typst `>= 0.14.0`**（已在 **`0.15.1`** 上完成全量校验）。

- **macOS (Homebrew)**：
  ```bash
  brew install typst
  ```
- **Windows (winget / scoop)**：
  ```powershell
  winget install Typst.Typst
  # 或 scoop install typst
  ```
- **Linux / Cargo**：
  ```bash
  cargo install --locked typst-cli
  ```

### 1.2 从 Typst Universe 初始化项目

上架 Typst Universe 后，可直接初始化独立论文工作目录：

```bash
typst init @preview/modern-cqu-thesis:0.1.0 my-cqu-thesis
cd my-cqu-thesis
typst compile main.typ
```

### 1.3 本地仓库直接编译（上架前推荐）

尚未上架 Typst Universe 或进行本地开发时，仓库根目录已提供开箱即用的 `examples/bachelor.typ`（本科）与 `examples/master.typ`（硕博）示例文件：

```bash
git clone https://github.com/Yuke-learning/modern-cqu-thesis.git
cd modern-cqu-thesis

# 本科论文（Windows 请将 font-set=mac 改为 font-set=windows）
typst compile --root . --input font-set=mac examples/bachelor.typ thesis-bachelor.pdf

# 硕士 / 博士论文与一键盲审版
typst compile --root . --input font-set=mac examples/master.typ thesis-master.pdf
typst compile --root . --input font-set=mac --input anonymous=true examples/master.typ thesis-master-blind.pdf
```

> 若希望直接本地编译引用 `@preview/modern-cqu-thesis:0.1.0` 的 `template/main.typ`，请先将本仓库软链接或复制到系统 `preview/modern-cqu-thesis/0.1.0/` 目录（详见第 5 节），随后直接运行 `typst compile --input font-set=mac template/main.typ thesis.pdf`。

---

## 2. VS Code + Tinymist 与实时预览配置

推荐使用 VS Code 安装官方扩展 **[Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)**（已集成语言服务、自动补全 `@key` 文献引用与 `typst-preview` 实时预览）。

### 2.1 `sys.inputs` 动态切换盲审与字体预设

`template/main.typ` 支持通过 `sys.inputs` 传参（无需反复修改源码即可切换盲审版或字体集），可在 `.vscode/settings.json` 中配置：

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

> Windows 用户可将 `"font-set=mac"` 改为 `"font-set=windows"`；若直接编译 `examples/bachelor.typ` 或 `examples/master.typ`，请额外加入 `"--root", "."`。若已通过第 5 节将仓库放入本地 `preview/modern-cqu-thesis/0.1.0/` 缓存，则无需任何额外路径参数即可打开 `template/main.typ`。

### 2.2 参考文献补全

由于 `thesis(bibliography: bibliography("refs.bib"))` 直接接收 Typst 原生 `std.bibliography(...)` 对象，Tinymist 能够正常解析 `.bib` 文件并在正文输入 `@` 时提供实时文献引用补全。

---

## 3. Typst CLI 常用编译命令

```bash
# 1. 标准编译（按系统自动回退字体）
typst compile main.typ

# 2. 导出盲审版本或单面电子版（template/main.typ 与 examples/*.typ 均内置支持）
typst compile --input anonymous=true main.typ thesis-blind.pdf
typst compile --input twoside=false main.typ thesis-oneside.pdf

# 3. 零警告编译（匹配当前系统或 CI 纯开源 Fandol 字体）
typst compile --input font-set=windows main.typ
typst compile --input font-set=mac main.typ
typst compile --input font-set=fandol --ignore-system-fonts --font-path /usr/local/texlive/2025/texmf-dist/fonts/opentype/public/fandol --font-path /usr/local/texlive/2025/texmf-dist/fonts/opentype/public/tex-gyre main.typ

# 4. 导出 PDF/A-2b 归档格式或高清 PNG 逐页核查
typst compile --pdf-standard a-2b main.typ thesis-archive.pdf
typst compile --ppi 150 main.typ "preview-{p}.png"
```

---

## 4. Typst Web App 使用说明

在 [typst.app](https://typst.app/) 在线编辑器中使用本模板时，需要注意云端 Linux 容器默认**不包含** Windows 私有商业字体（`SimSun`、`SimHei`、`KaiTi`、`FangSong`、`Times New Roman`）。

推荐二选一方案：

1. **零上传使用纯开源字体预设**（若云端环境预装或您上传了 Noto/Fandol 字体）：设置 `font-set: "linux"` 或 `font-set: "fandol"`，或查看 Web App 右侧字体面板可用字体并通过 `fonts: (...)` 指定。
2. **上传个人常用字体到项目目录**（注意字体版权许可）：将 `.ttf` / `.otf` 字体文件上传至项目 `fonts/` 目录，Typst Web App 会自动扫描项目内字体，随后搭配 `font-set: "windows"` 或 `fonts: (songti: ("Times New Roman", "SimSun"), ...)` 即可获得与桌面端完全一致的版式。

---

## 5. 离线 / 网络受限环境用法（`@preview/cuti:0.4.0`）

`modern-cqu-thesis` 坚持最小依赖原则，**仅锁定引入 `@preview/cuti:0.4.0`**（2.4 KB，MIT 协议）用于处理传统中文字体缺失原生粗体/斜体的问题。

在校园内网、无公网环境的构建机或容器中离线编译，只需将包缓存到本地对应目录即可。

### 5.1 各平台默认包缓存目录

| 操作系统 | 默认本地包目录（`preview` 命名空间） |
|---|---|
| **Linux** | `~/.cache/typst/packages/preview/` |
| **macOS** | `~/Library/Caches/typst/packages/preview/` |
| **Windows** | `%LOCALAPPDATA%\typst\packages\preview\` |

### 5.2 手动预置步骤

1. 在可联网环境执行一次任意引用 `@preview/cuti:0.4.0` 的编译（或从 Typst Packages 官方仓库下载 `cuti` 的 `0.4.0` 版本目录）。
2. 将 `cuti/0.4.0/` 文件夹复制至离线机器对应目录，使其结构满足：
   ```text
   <PACKAGE_ROOT>/
   └── preview/
       ├── cuti/
       │   └── 0.4.0/
       │       ├── typst.toml
       │       └── lib.typ
       └── modern-cqu-thesis/      # 若本地离线加载本模板，也可一并放入
           └── 0.1.0/
               └── ...
   ```
3. 或通过环境变量 / 命令行参数显式指定自定义缓存目录：
   ```bash
   # Linux / macOS
   export TYPST_PACKAGE_CACHE_PATH=/path/to/offline-cache
   typst compile main.typ

   # 或命令行单次指定（适用于本地开发加载 preview 命名空间）
   typst compile --package-path /path/to/offline-packages main.typ
   ```
   ```powershell
   # Windows PowerShell
   $env:TYPST_PACKAGE_CACHE_PATH = "D:\typst-offline-cache"
   typst compile main.typ
   ```

---

## 6. 完整 API 参考

### 6.1 `lib.typ` 导出符号总览

```typst
#import "@preview/modern-cqu-thesis:0.1.0": (
  // 主模板规则
  thesis,
  // 表格与图表题注
  three-line-table,
  four-line-table,
  bilingual-caption,
  // 正文引文与脱敏辅助
  quote-block,
  inline-cite,
  anonymize,
  // 前置与后置专用板块
  symbols-table,
  appendix,
  achievements,
  dataset,
  acknowledgments,
  // 定理环境
  theorem, definition, lemma, proposition, corollary, example, remark, proof,
)
```

### 6.2 `thesis(...)` 参数契约

| 参数名 | 类型 | 默认值 | 取值范围与行为说明 |
|---|---|---|---|
| `doctype` | `str` | `"bachelor"` | `"bachelor"`（本科）\| `"master"`（硕士）\| `"doctor"`（博士） |
| `category` | `str` | `auto` | `auto` 自动映射为本科 `"science"` 或硕博 `"academic"`。<br>本科允许：`"science"` \| `"humanities"`（别名 `"engineering"` → `"science"`，`"liberal"`/`"arts"` → `"humanities"`）。<br>硕博允许：`"academic"` \| `"professional"`。 |
| `discipline-category` | `str` | `"science"` | `"science"` \| `"humanities"`。控制硕博英文题名页学位名（`Master of Science` vs `Master of Arts`）及硕博人文社科章标题格式（`第一章` / `第一节` / `一、` / `（一）` / `1.`；本科人文社科通过 `category: "humanities"` 启用同套 2023 修订编号，L4 为宋体小四号）。 |
| `engineering` | `bool` | `false` | 仅当 `doctype` 为 `"master"`/`"doctor"` 且 `category == "professional"` 时生效：`true` 选用 G4 工程类英文表述，`false` 选用 G3 非工程类表述。在本科或学术学位下设为 `true` 将触发双语 `assert` 报错。 |
| `twoside` | `bool` | `true` | `true`：双面印刷（`inside: 35mm, outside: 25mm`，章与主要前置/后置页从奇数右页起排，奇偶居中页眉，自动抑制空白偶数页页眉页码；封面/题名页/声明页单面保持 `left: 35mm, right: 25mm`）。<br>`false`：单面电子版（`left: 35mm, right: 25mm`，左校名右章名页眉，无空白页）。 |
| `anonymous` | `bool` | `false` | 盲审模式：将作者、学号、导师、答辩主席脱敏为 `***` 或干净隐藏；自动省略声明页、致谢与数据集并从目录移除；遮蔽 `anonymize(...)` 内容并在 `show-achievements: auto` 时隐藏成果清单。 |
| `bilingual-caption` | `auto \| bool` | `auto` | `auto` 解析为本科 `false`（仅中文题注，符合 2024 模板）、硕博 `true`（中英双语题注，符合 2023 标准）。 |
| `bib-style` | `str` | `"numeric"` | `"numeric"`（`gb-7714-2015-numeric`）\| `"author-date"`（`gb-7714-2015-author-date`）\| `"note"`（`gb-7714-2015-note`）。 |
| `bib-csl` | `none \| str \| bytes` | `none` | 用户自定义 `.csl` 文件（推荐通过 `read("custom.csl", encoding: none)` 传入 `bytes`，见下方说明），设置后将覆盖 `bib-style`。 |
| `font-set` | `str` | `"auto"` | `"auto"` \| `"windows"` \| `"mac"` \| `"linux"` \| `"fandol"` \| `"custom"`。 |
| `fonts` | `dictionary` | `(:)` | 局部或完整覆写各字体族，允许键：`songti`、`heiti`、`kaiti`、`fangsong`、`serif`、`sans`、`mono`、`math`（值为 `str` 或 `array` of `str`）。 |
| `fakebold` | `auto \| bool` | `auto` | `auto` 时对 `"windows"` / `"mac"` / `"auto"` / `"custom"` 启用 `cuti` 的 `show-cn-fakebold`，对拥有原生粗体的 `"fandol"` / `"linux"` 保持关闭；亦可强制设为 `true` / `false`。 |
| `fakeitalic` | `bool` | `false` | 设为 `true` 时启用 `cuti` 的 `show-cn-fakeitalic` 合成中文斜体。 |
| `emblem` | `auto \| none \| content` | `auto` | `auto` 嵌入 `assets/cqu-emblem.png`（宽 `35mm`）；可传入自定义 `image(...)` 或 `none` 隐藏校徽。 |
| `header-size` | `auto \| length` | `auto` | `auto` 时本科为 `9pt`（小五号）、硕博为 `10.5pt`（五号，符合 G1 `P218`）。 |
| `info` | `dictionary` | `(:)` | 论文元数据字典（见 §6.3）。 |
| `abstract-zh` | `none \| content` | `none` | 中文摘要正文。 |
| `keywords-zh` | `array` | `()` | 中文关键词数组（自动以 `；` 连接，末尾无标点）。 |
| `abstract-en` | `none \| content` | `none` | 英文摘要正文。 |
| `keywords-en` | `array` | `()` | 英文关键词数组（自动以 `; ` 连接，末尾无标点）。 |
| `show-toc` | `bool` | `true` | 是否生成目录（`目  录` / `目    录`）。 |
| `show-lof` | `bool` | `false` | 是否生成插图清单（双语题注开启时同步生成英文 `List of Figures`）。 |
| `show-lot` | `bool` | `false` | 是否生成附表清单（双语题注开启时同步生成英文 `List of Tables`）。 |
| `symbols` | `none \| content \| array` | `none` | 主要符号及缩略词对照表内容，或传入 `((符号, 说明), ...)` 二元组数组。 |
| `bibliography` | `none \| content` | `none` | 接收原生 `bibliography("refs.bib")` 内容。 |
| `appendices` | `none \| content` | `none` | 附录内容（配合 `appendix(...)` 使用）。 |
| `achievements` | `none \| content` | `none` | 攻读学位期间取得的创新成果清单。 |
| `show-achievements` | `auto \| bool` | `auto` | `auto` 时在非盲审下显示、盲审时隐藏并从目录移除；若需盲审下保留脱敏成果列表，请设 `true` 并配合 `anonymize(...)`。 |
| `dataset` | `none \| dictionary \| content` | `none` | 硕博 23+1 项学位论文数据集（传字典时自动从 `info` 继承共有字段；盲审自动隐藏）。 |
| `acknowledgments` | `none \| content` | `none` | 致谢章节（盲审自动隐藏）。 |
| `body` | `content` | 位置参数 | 论文主体章节内容（通过 `#show: thesis.with(...)` 注入）。 |

### 6.3 `info` 元数据字典字段

> **注意**：`validate.typ` 会检测所有未知键名，拼写错误会直接中断编译并给出中英双语提示。

| 键名 | 类型 | 必填与默认值 | 说明 |
|---|---|---|---|
| `title` / `subtitle` | `str \| content` | `title` **必填**；`subtitle` 默认 `none` | 中文主标题与副标题（主副题名间按规范使用破折号连接） |
| `title-en` / `subtitle-en` | `str \| content` | 默认 `""` / `none` | 英文主标题与副标题 |
| `author` / `author-en` | `str` | `author` **必填**（盲审可免）；`author-en` 默认 `""` | 作者姓名与英文姓名（例 `"ZHANG San"`） |
| `student-id` | `str` | **本科必填**（盲审可免），硕博可选 | 学号 |
| `supervisor` / `supervisor-en` | `str \| array` | `supervisor` **必填**（盲审可免） | 指导教师（支持字符串或双导师数组） |
| `assistant-supervisor` / `assistant-supervisor-en` | `none \| str \| array` | 默认 `none` | 本科助理指导教师 / 硕博合作导师 |
| `external-supervisor` / `external-supervisor-en` | `none \| str` | 默认 `none` | 本科校外指导教师 / 硕博企业（行业）导师 |
| `college` / `college-en` | `str` | 默认 `""` | 学院全称（中/英文） |
| `major` / `major-en` | `str` | 默认 `""` | 专业名称（本科及学术型硕博使用） |
| `discipline-class` / `discipline-en` | `str` | 默认 `""` | 学术型学科门类（如 `"工学"`）及英文一级学科/专业学位类别名称（用于 G2/G3/G4 英文题名页） |
| `research-field` / `research-field-en` | `str` | 默认 `""` | 研究方向或专业学位领域名称 |
| `chair` | `str` | 默认 `""` | 答辩委员会主席（硕博中文题名页及数据集） |
| `date` / `date-en` | `str` | 默认 `""` | 授位/提交年月（如 `"2026年6月"` / `"June 2026"`） |
| `clc` / `udc` / `school-code` | `str` | `""` / `""` / `"10611"` | 中图分类号、UDC、学校代码（重庆大学 `10611`） |
| `secret-level` / `secret-years` | `str` / `none \| int \| str` | `"公开"` / `none` | 密级（允许 `"公开"` \| `"内部"` \| `"秘密"` \| `"机密"`）与保密年限 |
| `equivalent-education` | `bool` | `false` | 是否为“同等学力”申请硕博学位 |
| `declaration-type` | `str` | `"public"` | 硕博声明版本：`"public"`（公开）\| `"delayed"`（缓公开）\| `"secret"`（涉密） |
| `declaration-scan` | `none \| content` | `none` | 已签字声明扫描件（例如 `image("signed-decl.png", width: 100%)`），传入后替换默认文字声明页 |

### 6.4 `dataset` 23+1 字段字典（2023 研究生标准附件 4）

当 `dataset` 传入字典（也可传入 `( )` 自动继承全部默认字段）时，支持以下 24 个精确键名：

- 自动继承自 `info` / 全局参数的键：`keywords`（源自 `keywords-zh`）、`secret-level`（缓公开自动映射为 `"公开"`）、`clc`、`degree-grantor`（`"重庆大学"`）、`degree-grantor-code`（`"10611"`）、`degree-category`（`"学术学位"`/`"专业学位"`）、`degree-level`（`"硕士"`/`"博士"`）、`title`、`subtitle`、`language`（默认 `"中文"`）、`author`、`student-id`、`training-unit`（`"重庆大学"`）、`training-unit-code`（`"10611"`）、`major`、`research-field`、`submit-date`、`supervisor`、`chair`。
- 建议补充或可覆写的键：`study-years`（如 `"3年"`）、`degree-year`（如 `"2026"`，缺省尝试从 `info.date` 解析）、`total-pages`（默认 `auto` 自动读取总页数）、`supervisor-title`（导师职称）、`electronic-format`（默认 `"文本"`）。

### 6.5 组件使用示例

```typst
// 1. 三线表与四线表（自动跨页重复表头）
#figure(
  three-line-table(
    columns: 3,
    header: ([方法], [准确率], [耗时 (ms)]),
    [基线模型], [91.2%], [14.5],
    [本文方法], [96.8%], [11.2],
  ),
  caption: bilingual-caption("不同方法性能对比", "Performance comparison of different methods"),
) <tab:perf>

// 2. 含合计行的四线表（本科规范常用）
#figure(
  four-line-table(
    columns: 3,
    header: ([类别], [样本数], [占比]),
    [训练集], [8000], [80%],
    [测试集], [2000], [20%],
    [合计], [10000], [100%],
  ),
  caption: [数据集划分统计],
)

// 3. 独立引文块（人文社科）与正文行内引用
#quote-block[这里是左缩进 4 字符、小四号楷体、上下空一行的长段独立引文。]

详见文献 #inline-cite(<key1>) 以及第 @sec:intro 章。

// 4. 附录与脱敏成果清单（作为命名参数传入 thesis.with(...)，保证位于参考文献之后并受盲审控制）
#show: thesis.with(
  // ...其余元数据...
  appendices: appendix[
    = 补充实验数据 <app:data>
    本附录中的图表与公式自动编号为图 A.1、表 A.1 与 (A.1)。
  ],
  achievements: achievements[
    + #anonymize[张三, 李四]. 基于 Typst 的自动排版研究[J]. 计算机科学, 2026.
  ],
)
```

---

## 7. 跨平台字体、伪粗体与排版细节

1. **为什么建议使用明确的系统字体预设？**
   - Typst 编译器在遇到回退元组中不存在的字体名时会打印 `warning: unknown font family`。因此 `"auto"` 预设可以确保任意系统都能成功出 PDF，但会产生缺失平台字体的提示警告；指定 `"mac"`、`"windows"`、`"linux"` 或 `"fandol"` 即可实现 **0 警告** 编译。
2. **伪粗体与原生粗体**：
   - Windows `SimSun`/`KaiTi`/`FangSong` 与 macOS `STFangsong` 缺少原生 Bold 字重。本模板在 `fakebold: auto` 下自动对 `"windows"`、`"mac"`、`"auto"`、`"custom"` 启用 `@preview/cuti:0.4.0` 的 `show-cn-fakebold`（仅对汉字与中文标点描边加粗，不破坏 `Times New Roman` 原生粗体）；对自带原生粗体的 `"fandol"`（`FandolSong-Bold`）和 `"linux"`（`Noto Serif CJK SC Bold`）则保留原生字重。
3. **TeX Live 开源字体路径**：
   - 在 macOS 安装了 MacTeX / TeX Live 时，Fandol 与 TeX Gyre 字体通常位于 `/usr/local/texlive/<年份>/texmf-dist/fonts/opentype/public/{fandol,tex-gyre}`；在 Debian/Ubuntu 安装 `texlive-lang-chinese` 与 `texlive-fonts-recommended` 后通常位于 `/usr/share/texlive/texmf-dist/fonts/opentype/public/`。

---

## 8. 常见问题 (FAQ)

- **Q1：为什么英文多作者参考文献在 `lang: "zh"` 下显示 `等` 而不是 `et al.`？如何传入自定义 CSL？**  
  这是 Typst `0.15.1` 内置 `gb-7714-2015-*` CSL 样式在中文全局语言下的已知行为（同时会议录卷号可能渲染为 `卷 XX`）。若学院严格要求英文文献显示 `et al.`，可下载支持双语局部化的 GB/T 7714-2015 `.csl` 文件并通过 `bib-csl` 覆盖默认样式。  
  **重要路径提示**：当通过 Typst Universe（`#import "@preview/modern-cqu-thesis:0.1.0": ...`）使用模板时，若传入字符串路径，Typst 会相对包缓存内的 `src/utils/bib.typ` 解析路径，从而无法找到您项目目录里的 `.csl` 文件。因此**请务必使用 `read("your-gbt7714.csl", encoding: none)` 传入 `bytes`**，例如：
  ```typst
  #show: thesis.with(
    // ...
    bib-csl: read("your-gbt7714.csl", encoding: none),
    bibliography: bibliography("refs.bib"),
  )
  ```
- **Q2：双面打印时章节之间出现完全空白的偶数页是正常的吗？**  
  是的。按重庆大学双面排版规范，每章及主要前置/后置部分需从奇数（右）页开始。模板会自动通过 `<ep-start>` / `<ep-end>` 标记清除该空白偶数页的页眉与页码。如提交电子版审阅不需要空白页，将 `twoside` 设为 `false` 即可。
- **Q3：单页脚注超过 10 个会像旧版 LaTeX 模板那样报错崩溃吗？**  
  不会。第 1–10 个脚注按规范渲染为 `①`–`⑩`（每页独立重排），第 11 个起会平滑降级为 `[11]`，不会中断编译。
- **Q4：报错 `[modern-cqu-thesis 参数错误 / Parameter Error] ...` 如何排查？**  
  请直接阅读错误提示中的中英文说明：常见原因为 `info` 字典键名拼写错误（如 `proffesional` 应配置在 `category: "professional"`）、`bachelor` 未填写 `student-id`、或在本科/学术学位下误将 `engineering` 设为 `true`。
- **Q5：模板未涵盖学校 MIS 系统内的封面/声明最新变动怎么办？**  
  请对照 [官方规范合规清单](compliance-checklist.md) 中的 `⚠️ [待人工核对]` 条目。若仅需替换签字后的官方声明页，可直接传入 `info: (..., declaration-scan: image("scan.png", width: 100%))`；若需隐藏校徽并套印学校统一封皮，可传 `emblem: none`。
