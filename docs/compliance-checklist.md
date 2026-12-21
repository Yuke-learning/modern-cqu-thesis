# 重庆大学官方规范合规核对清单 (`compliance-checklist.md`)

> **核对范围**：对照重庆大学研究生院（G1–G5，2023/2024）、教务处与各学院（U1–U4，2017–2025）公开最新规范及官方 Word 模板实测参数，建立“官方条目 → 实现文件与导出/公开符号 → 自动化或人工核验手段 → 当前状态”的完整追溯表。  
> **状态说明**：
> - `✅ 已核对`：已核实官方规范依据，代码符号与实际实现已通过 `bash tests/run_tests.sh`、`python3 scripts/preflight.py` 及 `python3 scripts/render_pages.py` 逐页导出与盲区/边距/行距核验。
> - `⚠️ [待人工核对]`：因校内权限隔离（MIS 系统/内网）、旧版二进制 `.doc` 精度限制或官方条文留白而无法从公开渠道获取精确参数，请用户提交前按学院/MIS 系统核验。

---

## 1. 纸张、页边距与单双面印刷

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 纸张尺寸 A4 (`210×297 mm`) | G1 `P217`, U2 `.doc` 二进制实测 | `src/config/constants.typ` (`PAGE-PAPER`, `PAGE-WIDTH`, `PAGE-HEIGHT`), `src/layouts/page.typ` (`apply-frontmatter-page`, `apply-mainmatter-page`) | `tests/run_tests.sh` (`pdftotext -bbox-layout` 校验 595.28×841.89 pt) | ✅ 已核对 |
| 页边距上 `30 mm`、下 `25 mm`、左/右 `25 mm`、装订线左 `10 mm`（内/左 `35 mm`，外/右 `25 mm`） | G1 `P217`（纠正 `.docx` 自身 1.01mm 疏漏）, U2 `SEP` 实测 | `src/config/constants.typ` (`PAGE-MARGINS-TWOSIDE`, `PAGE-MARGINS-ONESIDE`), `src/layouts/page.typ` (`apply-frontmatter-page`, `apply-mainmatter-page`) | `tests/run_tests.sh` (`pdftotext -bbox-layout`), `scripts/render_pages.py` | ✅ 已核对 |
| 封面/题名页/声明页单面印刷保持左 `35 mm` 右 `25 mm` | G1 单面印刷要求 | `src/layouts/page.typ` (`apply-unnumbered-page`, `apply-bachelor-end-declaration-page`), `src/pages/cover.typ` (`render-cover`), `src/pages/title-en.typ` (`render-title-en`), `src/pages/declaration.typ` (`render-declaration`) | `scripts/render_pages.py` 逐页视觉核验 | ✅ 已核对 |
| 双面空白偶数页自动抑制页眉与页码 | G1 空白页要求, U2 双面模板 | `src/utils/blank-page.typ` (`ep-start-marker`, `ep-end-marker`, `smart-pagebreak`, `is-page-empty`), `src/layouts/page.typ` (`thesis-header`, `thesis-footer`) | `scripts/render_pages.py` (`pdftotext` 断言空白偶数页 0 字节) | ✅ 已核对 |
| 成品裁切尺寸 `207×291 mm`（印厂裁切参考） | G1 `P217` | `docs/spec-diff.md` 说明（PDF 输出保持标准 A4） | 文档核对 | ✅ 已核对 |

---

## 2. 封面、中英文题名页与书脊

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 本科封面内容顺序（标题、信息栏含双/助理/校外导师、学院、日期） | U2 2024-04-15 `.doc` | `src/pages/cover.typ` (`render-cover`) | `tests/run_tests.sh`, `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |
| 本科封面/中文题名页精确字号与无下划线信息栏（`18pt / 22pt / 35mm 校徽 / 16pt 黑体无下划线(学号 TNR 三号) / 18pt 学院 / 16pt 日期`） | U5 §4.2, U2b Microsoft Word XML 实测 | `src/pages/cover.typ` (`render-cover`) | 本机 Microsoft Word 转换 `.docx` XML 实测 + `scripts/render_pages.py` 逐页视觉核验 | ✅ 已核对 |
| 本科英文题名页 (`Undergraduate Thesis (Design) of Chongqing University` 等) | U2 2024-04-15 `.doc` | `src/config/constants.typ` (`THESIS-NAME-EN-BACHELOR`), `src/pages/title-en.typ` (`render-title-en`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 硕博封面分类号/密级/学校代码 `10611`/UDC/同等学力字段 | G1 `3.2.1`, 附件 4 | `src/config/constants.typ` (`SCHOOL-CODE`, `SECRET-LEVELS`), `src/pages/cover.typ` (`render-cover`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 硕博 MIS 正式封面精确视觉版式与字号间距 | G1 `3.2.1`（仅低清截图，原件在 MIS） | `src/pages/cover.typ` (`render-cover`) | 校内登录 `mis.cqu.edu.cn` 核对官方范本 | ⚠️ `[待人工核对]` |
| 硕博中文题名页（二号 30pt、一号 30pt、三号括号类别、三号 40pt 著录项、区分学术/专业字段） | G1 `3.2.2 (1)`, G2/G3/G4 | `src/pages/cover.typ` (`render-cover`), `src/config/constants.typ` (`DEGREE-CATEGORY-LABEL`) | `tests/run_tests.sh` (academic/professional 全矩阵), `scripts/render_pages.py` | ✅ 已核对 |
| 硕博英文题名页 G1 `3.2.2 (2)` 字号（22pt / 15pt / 18pt bold）与 G2/G3/G4 精确表述（`Dissertation` vs `Thesis`、`Master of Science` vs `Arts`、工程类 G4 vs 非工程类 G3） | G1 `3.2.2 (2)`, G2, G3, G4 | `src/pages/title-en.typ` (`render-title-en`), `src/config/constants.typ` (`grad-en-submission-line`, `grad-en-degree-phrase`), `src/config/validate.typ` (`validate-config`) | `tests/run_tests.sh`, `tests/test_validation.typ`, PNG 视觉复验 | ✅ 已核对 |
| 书脊（Spine）排版内容、字体、字号与朝向 | G1 未记载 | 文档未编造（未强制生成误导性书脊） | 校内登录 MIS / 档案馆印制规范核对 | ⚠️ `[待人工核对]` |

---

## 3. 独创性声明、版权使用授权书与盲审规范

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 本科声明置于全篇最末、无页眉页脚页码、使用 2024 逐字原文及勾选框 | U2 2024-04-15 `.doc` | `src/config/constants.typ` (`BACHELOR-DECL-*`), `src/pages/declaration.typ` (`render-declaration`), `src/layouts/page.typ` (`apply-bachelor-end-declaration-page`), `lib.typ` (`thesis`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 硕博声明置于英文题名页后/中文摘要前、支持公开/缓公开/涉密选择及扫描件替换 | G1 `3.2.3` | `src/config/constants.typ` (`DECLARATION-TYPES`, `GRAD-DECL-*`), `src/pages/declaration.typ` (`render-declaration`) | `tests/run_tests.sh` (`declaration-type=delayed/secret`), `scripts/render_pages.py` | ✅ 已核对 |
| 硕博三版声明（常规公开/缓公开/涉密）2023 MIS 官方逐字原文（含作者+导师双签名、涉密不签授权书、缓公开期限与封装说明，原件已归档至 `docs/references/graduate/`） | G1 `3.2.3` + 2023 MIS 三版官方 `.doc` | `src/config/constants.typ` (`GRAD-DECL-*`), `src/pages/declaration.typ` (`render-declaration`) | 2023 MIS 原件逐字对照 + `tests/run_tests.sh` 三版语义断言 + PNG 逐页视觉复验 | ✅ 已核对 |
| 硕博盲审脱敏（隐去作者/导师姓名、删除声明与致谢、数据集不填、成果清单支持脱敏） | G1 `P268`, G5 `重大校发〔2025〕4号` | `src/utils/helpers.typ` (`anonymize`, `anonymize-text`, `cqu-anonymous`), `src/config/validate.typ` (`validate-config`), `src/pages/cover.typ` (`render-cover`), `src/pages/title-en.typ` (`render-title-en`), `src/pages/declaration.typ` (`render-declaration`), `src/pages/outline.typ` (`render-outline`), `src/pages/achievements.typ` (`render-achievements`), `src/pages/dataset.typ` (`render-dataset`), `src/pages/acknowledgments.typ` (`render-acknowledgments`) | `tests/run_tests.sh` (`anonymous=true` 全矩阵), `scripts/render_pages.py` | ✅ 已核对 |
| 各学院本科内部盲审封面及查重率具体阈值 | U1 未统一规定 | `lib.typ` (`thesis` 参数 `anonymous`) | 按各学院当年本科答辩通知人工核对 | ⚠️ `[待人工核对]` |

---

## 4. 前置部分（摘要、目录、图表清单、符号表）

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 中英文摘要格式（本科 `摘  要`/`ABSTRACT`；硕博 `摘    要`/`Abstract` 三号居中前后空行；12pt 正文 20pt 行距） | G1, U2 | `src/config/constants.typ` (`ABSTRACT-TITLE-*`), `src/pages/abstract.typ` (`render-abstract-zh`, `render-abstract-en`) | `tests/run_tests.sh`, `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |
| 关键词格式（分号 `；` / `; ` 隔开，末尾无标点，上方空一行，引导词加粗） | G1, U2 | `src/utils/helpers.typ` (`format-keywords`), `src/pages/abstract.typ` (`render-abstract-zh`, `render-abstract-en`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 目录格式（本科 `目  录`、硕博 `目    录`；最多三级：14pt 粗体、10.5pt 粗体缩进 1em、10.5pt 缩进 2em；本科末列无页码声明） | G1, U2 | `src/config/constants.typ` (`TOC-TITLE-*`, `BACHELOR-DECL-TOC-TITLE`), `src/pages/outline.typ` (`render-outline`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 可选插图清单、附表清单（及硕博双语题注下的英文清单）与主要符号及缩略词对照表 | G1 `3.2.6`, `3.2.7` | `src/pages/outline.typ` (`render-outline`), `src/pages/symbols.typ` (`symbols-table`, `render-symbols`) | `tests/run_tests.sh`, `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |
| 本科正文字数与文献下限（理工正文 ≥1.5 万字、文献 ≥10 篇；其他专业 ≥1.0 万字、文献 ≥15 篇，外文 >1/3；硕博 3万/2万/5万） | U5 §1(3) & §6, G1 | `docs/spec-diff.md` 文档说明 | U5 2023 修订版原文核对 | ✅ 已核对 |

---

## 5. 页眉、页脚、页码与正文排版

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 页眉起始范围（摘要起至文末，含参考文献/附录/致谢，不含封面/题名页/声明页） | G1 `P218`, U2 | `src/layouts/page.typ` (`apply-unnumbered-page`, `apply-frontmatter-page`, `apply-mainmatter-page`, `apply-bachelor-end-declaration-page`) | `scripts/render_pages.py` 逐页检查 | ✅ 已核对 |
| 页眉字号、下划线（16mm）与对齐（本科 9pt、硕博 10.5pt；0.75pt 下边框与 Word `STYLE a5` `w:sz="6"` 实测一致；单面左右/双面奇偶居中） | G1 `P218`, U5 §2.2, U2b Word XML 实测 | `src/config/constants.typ` (`HEADER-ASCENT`, `HEADER-RULE-STROKE`), `src/layouts/page.typ` (`thesis-header`, `current-chapter-title`) | `tests/run_tests.sh` (`pdftotext -bbox-layout`), Word XML 核验, `scripts/render_pages.py` | ✅ 已核对 |
| 页码格式与位置（前置大写罗马 `I, II, III`，正文章 1 起阿拉伯 `1, 2, 3`，9pt TNR 居中距底 15mm，无“－”修饰） | G1, U2 | `src/config/constants.typ` (`FOOTER-DESCENT`), `src/layouts/page.typ` (`thesis-footer`, `apply-frontmatter-page`, `apply-mainmatter-page`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 正文字体字号、精确 20pt 固定行距、2em 全段落首行缩进与标点避头尾 | G1, U2 | `src/config/constants.typ` (`LINE-TOP-EDGE`, `LINE-BOTTOM-EDGE`, `LEADING-20PT`, `BODY-INDENT`), `src/layouts/body.typ` (`apply-body-style`) | `tests/run_tests.sh` (`pdftotext -bbox-layout` 断言 20.0pt 基线距) | ✅ 已核对 |
| 理工类与硕博人文社科类标题层级（L1–L5 字号、居中/居左、L4/L5 左缩进 2 字符、换页复位图表公式计数器） | G1 XML 实测, U5 §5.2 | `src/layouts/heading.typ` (`apply-heading-style`, `make-heading-numbering`), `src/utils/numbering.typ` (`reset-chapter-counters`) | `tests/run_tests.sh` (含 grad humanities), `scripts/render_pages.py` | ✅ 已核对 |
| 本科人文社科标题层级（2023 修订正式统一为 `第一章` / `第一节`(居中) / `一、`(缩进 2em) / `（一）`(宋体小四缩进 2em) / `1.`(宋体小四缩进 2em)） | U5 §5.2（废止 2007 旧版） | `src/layouts/heading.typ` (`apply-heading-style`, `make-heading-numbering`) | U5 原文核对 + `tests/run_tests.sh` 语义断言 + `scripts/render_pages.py` | ✅ 已核对 |

---

## 6. 图表、公式、脚注、参考文献与后置部分

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| 图表公式按章点号编号（`图1.1`, `表1.1`, `(1.1)` / `式(1.1)`） | G1, U2 | `src/utils/numbering.typ` (`figure-numbering`, `table-numbering`, `equation-numbering`, `dot-numbering`) | `tests/run_tests.sh`, `scripts/render_pages.py` | ✅ 已核对 |
| 本科单语中文题注 vs 硕博中英双语题注（图下表上，五号宋体/TNR） | G1, U2 | `src/components/caption.typ` (`bilingual-caption`, `with-caption-mode`, `set-bilingual-caption-enabled`), `src/pages/outline.typ` (`render-outline`) | `tests/run_tests.sh`, `tests/test_stress.typ` | ✅ 已核对 |
| 三线表、四线表（有合计行时）与跨页表自动重复表头（含 10.5pt 五号 20pt 行距） | G1, U2 | `src/components/tables.typ` (`three-line-table`, `four-line-table`), `src/layouts/body.typ` (`apply-body-style`) | `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |
| 本科官方 `.doc` 四线表边框线宽实测与可配线宽（Word 实测 `表3.2` 全 `0.500pt` 单线；模板默认国标 `1.5pt / 0.5pt / 1.5pt` 并支持 `top-stroke`/`mid-stroke`/`bottom-stroke` 覆写） | U5 §5.4.2, U2b Microsoft Word XML 实测 | `src/components/tables.typ` (`three-line-table`, `four-line-table`) | 本机 Microsoft Word 转换 `.docx` XML 实测 + `tests/test_stress.typ` | ✅ 已核对 |
| 每页独立编号圆圈脚注（`①②③…`，9pt，左对齐 1/4 页宽分隔线，>10 平滑降级）与独立引文块 | G1 `P198-210` | `src/components/footnote.typ` (`apply-footnote-style`, `FOOTNOTE-SEP-LINE`), `src/components/quote.typ` (`quote-block`) | `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |
| GB/T 7714-2015 参考文献（五号 20pt 行距悬挂缩进；支持顺序编码/著者-出版年/脚注制及 `bib-csl` 覆盖） | G1 附件 1/2, U2 2023-12-27 | `src/utils/bib.typ` (`resolve-bib-csl`, `render-bibliography`), `src/components/cite.typ` (`inline-cite`) | `tests/run_tests.sh`, `tests/fixtures/refs.bib`（英文多作者可通过 `bib-csl: read("...", encoding: none)` 覆盖） | ✅ 已核对 |
| 附录（`附录A`..`Z` 及 `A.1` 编号）、创新成果、23+1 学位论文数据集与致谢 | G1 `3.5`–`3.6`, 附件 4, U2 | `src/pages/appendix.typ` (`appendix`, `render-appendices`), `src/utils/numbering.typ` (`enter-appendix`), `src/layouts/heading.typ` (`make-appendix-heading-numbering`), `src/pages/achievements.typ` (`achievements`, `render-achievements`), `src/pages/dataset.typ` (`dataset`, `render-dataset`), `src/pages/acknowledgments.typ` (`acknowledgments`, `render-acknowledgments`) | `tests/run_tests.sh`, `tests/test_stress.typ`, `scripts/render_pages.py` | ✅ 已核对 |

---

## 7. 包规范、环境兼容性与开源合规

| 规范条目 | 官方来源 | 实现文件 & 符号 | 核对方式 | 状态 |
|---|---|---|---|---|
| Typst Universe 合规（`typst.toml` 元数据、`template/` 独立编译、`thumbnail.png >=1080px`、`exclude` 排除表） | `typst/packages` 官方要求 | `typst.toml`, `lib.typ` (`thesis`), `template/main.typ`, `thumbnail.png` | `python3 scripts/preflight.py` | ✅ 已核对 |
| 纯开源字体环境无缺字（`font-set: "fandol"` 0 Warning、0 Error）与三层字体回退 | `ORIGINAL_REQUEST.md`, `SPEC.md` §5.2 | `src/config/fonts.typ` (`FONT-SETS`, `resolve-fonts`, `should-fakebold`), `.github/workflows/ci.yml` | `bash tests/run_tests.sh`, GitHub Actions CI | ✅ 已核对 |
| 强参数校验（非法值/类型/未知键名输出中英双语 `assert` 错误） | `ORIGINAL_REQUEST.md`, `SPEC.md` §4.3 | `src/config/validate.typ` (`validate-config`) | `tests/test_validation.typ` (`22` 项负向断言全通过) | ✅ 已核对 |
| MIT 开源协议、零 LPPL 代码复用与校徽商标除外声明 | `ORIGINAL_REQUEST.md`, `SPEC.md` §3 | `LICENSE`, `assets/README.md`, `CONTRIBUTING.md` | 人工源码与协议审计 | ✅ 已核对 |
