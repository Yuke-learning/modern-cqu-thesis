// Parameterized Matrix Test Fixture for modern-cqu-thesis
// Configured via `sys.inputs` (doctype, category, discipline-category, engineering,
// twoside, anonymous, bilingual-caption, bib-style, font-set, declaration-type).

#import "../lib.typ": (
  thesis,
  three-line-table,
  four-line-table,
  bilingual-caption,
  quote-block,
  inline-cite,
  appendix,
  achievements,
  dataset,
  acknowledgments,
  symbols-table,
  anonymize,
  theorem,
  definition,
  lemma,
  proof,
)

#let _parse-bool(val, default: false) = {
  if val == "true" { true } else if val == "false" { false } else { default }
}

#let doctype = sys.inputs.at("doctype", default: "bachelor")
#let raw-cat = sys.inputs.at("category", default: "auto")
#let category = if raw-cat == "auto" { auto } else { raw-cat }
#let discipline-category = sys.inputs.at("discipline-category", default: "science")
#let engineering = _parse-bool(sys.inputs.at("engineering", default: "false"))
#let twoside = _parse-bool(sys.inputs.at("twoside", default: "true"), default: true)
#let anonymous = _parse-bool(sys.inputs.at("anonymous", default: "false"))
#let raw-bilingual = sys.inputs.at("bilingual-caption", default: "auto")
#let bilingual-cap = if raw-bilingual == "auto" { auto } else { _parse-bool(raw-bilingual) }
#let bib-style = sys.inputs.at("bib-style", default: "numeric")
#let font-set = sys.inputs.at("font-set", default: "auto")
#let declaration-type = sys.inputs.at("declaration-type", default: "public")

#let is-humanities = (
  (doctype == "bachelor" and raw-cat in ("humanities", "liberal", "arts"))
    or (doctype != "bachelor" and discipline-category == "humanities")
)

#let info = if doctype == "bachelor" {
  (
    title: if is-humanities {
      "巴渝近代工业文化遗产保护的制度变迁与社会记忆研究"
    } else {
      "面向重庆大学本科毕业论文的自动排版系统设计与实现"
    },
    title-en: if is-humanities {
      "Institutional Change and Social Memory of Modern Bayu Industrial Heritage"
    } else {
      "A Modern Typst-Based Thesis Typesetting Specification System for Chongqing University"
    },
    author: "张三",
    author-en: "ZHANG San",
    student-id: "20220001",
    supervisor: "李四 教授",
    supervisor-en: "Prof. LI Si",
    college: if is-humanities { "人文社会科学高等研究院" } else { "计算机学院" },
    college-en: if is-humanities { "Institute for Advanced Studies in Humanities and Social Sciences" } else { "College of Computer Science" },
    major: if is-humanities { "汉语言文学" } else { "计算机科学与技术" },
    major-en: if is-humanities { "Chinese Language and Literature" } else { "Computer Science and Technology" },
    date: "2026年6月",
    date-en: "June 2026",
  )
} else {
  let is-prof = raw-cat == "professional"
  (
    title: if is-humanities {
      "成渝地区双城经济圈公共文化服务体系协同治理研究"
    } else {
      "面向大规模异构文档的声明式增量版面求解与排版引擎研究"
    },
    title-en: if is-humanities {
      "Collaborative Governance of Public Cultural Service Systems in the Chengdu-Chongqing Economic Circle"
    } else {
      "Declarative Incremental Layout Solving and Typesetting Engine for Large-Scale Heterogeneous Documents"
    },
    author: "王明",
    author-en: "WANG Ming",
    student-id: if doctype == "doctor" { "20231401001" } else { "20231402002" },
    supervisor: ("李四 教授", "赵六 研究员"),
    supervisor-en: ("Prof. LI Si", "Prof. ZHAO Liu"),
    external-supervisor: if is-prof { "陈工 高级工程师" } else { none },
    external-supervisor-en: if is-prof { "Senior Eng. CHEN Gong" } else { none },
    college: if is-humanities { "公共管理学院" } else { "计算机学院" },
    college-en: if is-humanities { "School of Public Policy and Administration" } else { "College of Computer Science" },
    discipline-class: if is-prof {
      if engineering { "电子信息" } else { "公共管理" }
    } else if is-humanities { "管理学" } else { "工学" },
    major: if is-prof {
      if engineering { "软件工程" } else { "地方政府治理" }
    } else if is-humanities { "公共管理" } else { "计算机科学与技术" },
    discipline-en: if is-prof {
      if engineering { "Electronic Information" } else { "Public Administration" }
    } else {
      if is-humanities { "Public Administration" } else { "Computer Science and Technology" }
    },
    research-field: if is-prof {
      if engineering { "软件工程" } else { "地方政府治理" }
    } else {
      if is-humanities { "文化治理与公共政策" } else { "文档排版与编译技术" }
    },
    research-field-en: if is-prof {
      if engineering { "Software Engineering" } else { "Local Government Governance" }
    } else {
      ""
    },
    chair: "周七 教授",
    date: "2026年6月",
    date-en: "June 2026",
    clc: "TP391",
    udc: "004.9",
    secret-level: if declaration-type == "secret" { "秘密" } else { "公开" },
    secret-years: if declaration-type == "secret" { 3 } else { none },
    declaration-type: declaration-type,
  )
}

#show: thesis.with(
  doctype: doctype,
  category: category,
  discipline-category: discipline-category,
  engineering: engineering,
  twoside: twoside,
  anonymous: anonymous,
  bilingual-caption: bilingual-cap,
  bib-style: bib-style,
  font-set: font-set,
  info: info,
  abstract-zh: [
    本文针对重庆大学学位论文在传统排版流程中存在的跨平台字体不一致、行距与装订边距偏移以及盲审脱敏易遗漏等问题，设计并实现了一套基于现代排版引擎的自动化排版系统。实验结果表明，系统在本科、硕士与博士多个培养层次下均能够稳定输出符合官方规范的高质量 PDF 文档，兼具良好的可维护性与跨平台一致性。
  ],
  keywords-zh: ("重庆大学", "学位论文", "Typst", "版面规范"),
  abstract-en: [
    To address cross-platform font inconsistency, line-spacing drift, binding margin offsets, and incomplete blind-review redaction in traditional thesis workflows, this thesis presents an automated typesetting specification system built on a modern layout engine. Experimental results demonstrate consistent, standards-compliant PDF generation across bachelor, master, and doctoral programs.
  ],
  keywords-en: ("Chongqing University", "Thesis", "Typst", "Typesetting Specification"),
  show-toc: true,
  show-lof: true,
  show-lot: true,
  symbols: (
    ([$Re$], [雷诺数 (Reynolds number)]),
    ([$"CQU"$], [重庆大学 (Chongqing University)]),
    ([$cal(L)$], [拉格朗日目标泛函 (Lagrangian objective)]),
  ),
  bibliography: bibliography("fixtures/refs.bib"),
  appendices: appendix[
    = 补充公式与实验参数 <app:params>

    本附录给出正文中对比实验的补充数学描述与超参数配置，用于验证附录章编号（附录 A）、图表编号（图 A.1、表 A.1）以及公式编号（A.1）的自动切换与 20pt 固定行距。

    $ cal(L)(theta) = - sum_(i=1)^N y_i log hat(y)_i + lambda norm(theta)_2^2 $ <eq:app-loss>

    #figure(
      image("fixtures/sample-fig.svg", width: 65%),
      caption: bilingual-caption("附录补充收敛图", "Supplementary convergence plot in appendix"),
    ) <fig:app-conv>

    #figure(
      three-line-table(
        columns: 3,
        header: ([超参数], [取值], [说明]),
        [初始学习率], [`1e-3`], [采用余弦退火策略调度],
        [批处理大小], [`64`], [单 GPU 同步批量大小],
        [正则化系数], [`1e-4`], [权重衰减系数 $lambda$],
      ),
      caption: bilingual-caption("附录超参数配置表", "Appendix hyperparameter configuration"),
    ) <tab:app-hparams>
  ],
  achievements: if doctype != "bachelor" {
    achievements[
      + #anonymize[王明, 李四]. 面向大规模异构文档的增量版面求解方法[J]. 软件学报, 2026, 37(1): 12--25.（导师一作，本人二作）
      + #anonymize[重庆大学计算机学院]. 一种自适应中文科技论文排版引擎: CN116205432A[P]. 2025-11-18.
    ]
  } else {
    none
  },
  dataset: if doctype != "bachelor" {
    (
      study-years: "3年",
      degree-year: "2026",
      supervisor-title: "教授",
    )
  } else {
    none
  },
  acknowledgments: acknowledgments[
    时光荏苒，重庆大学求学岁月即将画上句号。衷心感谢导师在学术研究与论文撰写过程中给予的悉心指导与大力支持，同时感谢实验室同门与家人多年来的鼓励与陪伴。
  ],
)

= 绪论 <sec:intro>

== 研究背景与意义

随着高校学位论文数字化归档与双盲评审制度的全面实施，学位论文对版面几何精度、跨平台字体一致性以及敏感信息自动化脱敏提出了更高要求@cn-journal-single @cn-journal-multi。传统基于文字处理软件或早期宏包体系的排版方式在多栏复杂表格分页、行距精确锁定以及跨环境复现等方面存在明显局限@en-journal-single @en-journal-multi。

#quote-block[
  版面设计的首要任务在于构建清晰、克制而稳定的视觉秩序，使读者能够毫无阻碍地专注文本所承载的学术思想与论证脉络。
]

在中文科技文献著录规则方面，国家标准 GB/T 7714—2015 明确规定了顺序编码制与著者-出版年制的著录格式@cn-standard。此外，现代增量式排版引擎通过函数式标记语言与细粒度记忆化求值显著缩短了长文档的编译反馈周期#footnote[依据 2023 年修订版学位论文撰写规范，正文注释采用每页独立编号的圆圈数字（①–⑩），并与正文以 1/4 页宽细横线分隔。]，为学术写作提供了全新路径@en-conf @online-doc。

=== 国内外研究现状

已有研究围绕段落最优断行算法、约束驱动页码规划以及多语言混排微排版展开了深入探索@cn-book @en-book @cn-conf。与此同时，国内多所高校亦探索了面向对象或声明式模板工程化实践@cn-phd @en-master @cn-patent。详见文献#inline-cite(<en-journal-single>)中的经典动态规划模型。

==== 本文主要贡献

本文的主要贡献可概括为以下三个方面#footnote[人文社科与理工类论文在各级标题编号样式与参考文献著录细则上存在差异，模板通过培养类别参数自动切换。]：
+ 建立了覆盖本科、硕士与博士全层次的参数校验与跨平台三层字体回退机制；
+ 实现了 12pt 正文与 10.5pt 表格/参考文献/附录统一的 20pt 精确固定行距；
+ 提供了自动化盲审脱敏、双语图表清单分离以及可跨页重复表头的三线表/四线表组件。

#figure(
  image("fixtures/sample-fig.svg", width: 72%),
  caption: bilingual-caption("本文方法与基线方法收敛精度对比", "Convergence accuracy comparison between proposed and baseline methods"),
) <fig:conv>

如 @fig:conv 所示，本文方法在迭代 40 步后即达到较高收敛精度。如 @tab:perf 所示，系统在编译耗时与版面合规率指标上均优于基线方案。

#figure(
  three-line-table(
    columns: 4,
    header: ([对比方案], [编译耗时 (s)], [行距偏差 (pt)], [双面合规率]),
    [传统宏包方案], [8.4], [0.65], [92.0%],
    [通用模板方案], [3.1], [0.40], [95.5%],
    [本文规范方案], [0.8], [0.00], [100.0%],
  ),
  caption: bilingual-caption("不同排版方案综合性能对比", "Comprehensive performance comparison of typesetting schemes"),
) <tab:perf>

= 理论建模与实验分析 <sec:method>

== 形式化排版约束定义

#definition[
  设文档页内行盒集合为 $cal(H) = {h_1, h_2, dots, h_m}$，若任意相邻行基线间距恒满足 $Delta y(h_i, h_(i+1)) = 20.0"pt"$，则称该文档满足严格定行距约束。
]

#lemma[
  当正文与五号附属文本均锁定 `top-edge: 0.88em`、`bottom-edge: -0.12em` 且行距设为 `20pt - 1em` 时，任意字号切换均保持基线步长不变。
]

#theorem[
  在上述线盒归一化条件下，长段落跨页与跨章编号复位不会引入累积垂直误差。
]

#proof[
  由行盒高度 $h_"box" = 0.88"em" - (-0.12"em") = 1"em"$ 及 Typst 行间距定义，相邻基线距离恒为 $h_"box" + (20"pt" - 1"em") = 20"pt"$。证毕。
]

能量守恒与线性加权模型分别如 @eq:einstein 与 @eq:linear 所示：

$ E = m c^2 $ <eq:einstein>

$ f(x) = sum_(i=1)^n w_i x_i + b $ <eq:linear>

== 数据集划分与统计结果

为评估方法在不同学位类型与排版模式下的稳健性，@tab:split 给出了测试数据集的样本划分统计（采用四线表格式）。

#figure(
  four-line-table(
    columns: 4,
    header: ([数据子集], [中文样本数], [英文样本数], [占比]),
    [训练集], [6400], [1600], [80.0%],
    [验证集], [800], [200], [10.0%],
    [测试集], [800], [200], [10.0%],
    [合计], [8000], [2000], [100.0%],
  ),
  caption: bilingual-caption("测试数据集划分统计", "Test dataset split statistics"),
) <tab:split>

综上所述，#(if is-humanities { [@sec:intro 与 @sec:method] } else { [第 @sec:intro 章与第 @sec:method 章] })的完整验证表明，本文提出的排版架构能够满足多学科、多培养类型的规范要求。
