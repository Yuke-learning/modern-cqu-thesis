// Extreme Boundary Stress Test Fixture for modern-cqu-thesis
// Covers:
//   - Ultra-long CH/EN titles & subtitles
//   - Dual + assistant + external supervisors & long/multi-line college name
//   - Ultra-long multi-page ZH & EN abstracts
//   - Multi-page breakable three-line-table & four-line-table with repeating headers
//   - Consecutive figures/tables & complex multi-line equations
//   - >10 footnotes on a single page (verifies graceful fallback after ⑩)
//   - Appendices A.1 / B.1, full 23+1 dataset dictionary, quote-block, inline-cite
//   - Empty optional fields mode via `sys.inputs.empty_opt=true`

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
  proposition,
  corollary,
  example,
  remark,
  proof,
)

#let empty-opt = sys.inputs.at("empty_opt", default: "false") == "true"
#let doctype = sys.inputs.at("doctype", default: "doctor")
#let font-set = sys.inputs.at("font-set", default: "fandol")
#let twoside = sys.inputs.at("twoside", default: "true") == "true"

#let stress-info = (
  title: "面向超大规模跨尺度复杂工程系统全生命周期数字孪生与智能协同优化决策理论及高可靠自适应实时计算架构关键技术深度研究",
  subtitle: "兼论极端非线性多物理场强耦合边界条件下的高性能分布式增量求解器设计与验证",
  title-en: "In-Depth Investigation of Full-Lifecycle Digital Twin and Intelligent Collaborative Optimization Decision Theory with High-Reliability Adaptive Real-Time Computing Architecture for Ultra-Large-Scale Cross-Scale Complex Engineering Systems",
  subtitle-en: "On High-Performance Distributed Incremental Solver Design and Verification under Extreme Nonlinear Multi-Physics Strongly Coupled Boundary Conditions",
  author: "欧阳上官",
  author-en: "OUYANG Shangguan",
  student-id: "20231409009",
  supervisor: ("张一 教授", "李二 教授"),
  supervisor-en: ("Prof. ZHANG Yi", "Prof. LI Er"),
  assistant-supervisor: ("王三 副教授", "赵四 副研究员"),
  assistant-supervisor-en: ("Assoc. Prof. WANG San", "Assoc. Res. ZHAO Si"),
  external-supervisor: "钱五 首席科学家",
  external-supervisor-en: "Chief Scientist QIAN Wu",
  college: "大数据与软件学院\n（国家示范性软件学院）",
  college-en: "School of Big Data and Software Engineering (National Pilot School of Software)",
  discipline-class: "工学",
  major: "软件工程",
  discipline-en: "Software Engineering",
  research-field: "数字孪生与智能计算系统架构",
  research-field-en: "Digital Twin and Intelligent Computing Architecture",
  chair: "孙六 教授",
  date: "2026年6月",
  date-en: "June 2026",
  clc: "TP311.5",
  udc: "004.4",
  equivalent-education: true,
  declaration-type: "delayed",
)

#let long-para-zh = [
  在现代大型复杂工程系统（如智慧能源互联网、先进制造数字孪生平台以及高并发分布式科学计算集群）的设计与运行维护过程中，系统往往呈现出多尺度强耦合、动态时变非线性和海量异构数据并发涌入等典型特征。传统基于单机集中式求解或经验近似假设的建模方法难以在毫秒级响应约束下同时兼顾全局最优性与数值稳定性，更难以满足全生命周期可追溯、跨平台可复现的工程严苛需求。针对上述关键科学问题与工程瓶颈，本文系统性地构建了融合物理守恒约束与数据驱动表征的统一数学框架，并设计了面向异构硬件拓扑的增量式自适应调度引擎。
]

#let long-para-en = [
  In the design, operation, and lifecycle maintenance of modern ultra-large-scale complex engineering systems—such as smart energy grids, digital twin platforms for advanced manufacturing, and high-throughput distributed scientific computing clusters—systems routinely exhibit multi-scale strong coupling, time-varying nonlinear dynamics, and massive concurrent heterogeneous data streams. Conventional centralized solvers or heuristic approximation methods struggle to guarantee both global optimality and numerical stability under millisecond-level latency budgets while preserving deterministic reproducibility across platforms.
]

#let long-abstract-zh = [
  #long-para-zh
  #long-para-zh
  #long-para-zh
  #long-para-zh
  #long-para-zh
  #long-para-zh
]

#let long-abstract-en = [
  #long-para-en
  #long-para-en
  #long-para-en
  #long-para-en
  #long-para-en
  #long-para-en
]

#let full-dataset = (
  keywords: ("数字孪生", "增量求解", "多物理场耦合", "分布式计算"),
  secret-level: "公开",
  clc: "TP311.5",
  degree-grantor: "重庆大学",
  degree-grantor-code: "10611",
  degree-category: "学术学位",
  degree-level: if doctype == "doctor" { "博士" } else { "硕士" },
  title: stress-info.title,
  subtitle: stress-info.subtitle,
  language: "中文",
  author: stress-info.author,
  student-id: stress-info.student-id,
  training-unit: "重庆大学",
  training-unit-code: "10611",
  major: stress-info.major,
  research-field: stress-info.research-field,
  study-years: "4年",
  degree-year: "2026",
  submit-date: stress-info.date,
  total-pages: auto,
  supervisor: "张一、李二",
  supervisor-title: "教授",
  chair: stress-info.chair,
  electronic-format: "PDF/Typst",
)

#let stress-three-rows = range(1, 35).map(i => (
  [场景-#i],
  str(100 + i * 3),
  [#calc.round(91.5 + i * 0.2, digits: 2)%],
  [#calc.round(18.0 - i * 0.15, digits: 2)],
)).flatten()

#let stress-four-rows = (
  ..range(1, 29).map(i => (
    [子任务-#i],
    str(i * 120),
    [#calc.round(88.0 + i * 0.3, digits: 1)%],
  )).flatten(),
  [总计 / 均值],
  [52080],
  [92.4%],
)

#show: thesis.with(
  doctype: doctype,
  category: if doctype == "bachelor" { "science" } else { "academic" },
  discipline-category: "science",
  twoside: twoside,
  anonymous: false,
  font-set: font-set,
  info: if empty-opt {
    (
      title: "最小必填字段边界测试论文",
      author: "测试员",
      student-id: "20260001",
      supervisor: "指导老师",
    )
  } else {
    stress-info
  },
  abstract-zh: if empty-opt {
    [最小必填配置模式下的单段中文摘要，用于验证当英文摘要、插图清单、附表清单、符号表、附录、数据集与致谢全部缺省或关闭时模板仍能稳定编译且无多余空白页或格式崩溃。]
  } else {
    long-abstract-zh
  },
  keywords-zh: if empty-opt { ("边界测试", "最小配置") } else { ("数字孪生", "增量求解", "多物理场耦合", "分布式计算") },
  abstract-en: if empty-opt { none } else { long-abstract-en },
  keywords-en: if empty-opt { () } else { ("Digital Twin", "Incremental Solver", "Multi-Physics", "Distributed Computing") },
  show-toc: true,
  show-lof: not empty-opt,
  show-lot: not empty-opt,
  symbols: if empty-opt {
    none
  } else {
    symbols-table((
      ([$Omega$], [计算空间域 (Computational spatial domain)]),
      ([$partial Omega$], [空间域边界 (Domain boundary)]),
      ([$Delta t$], [自适应时间步长 (Adaptive time step size)]),
      ([$kappa(A)$], [系统矩阵条件数 (Condition number of matrix $A$)]),
      ([$"DT"$], [数字孪生 (Digital Twin)]),
      ([$"CQU"$], [重庆大学 (Chongqing University)]),
    ))
  },
  bibliography: if empty-opt { none } else { bibliography("fixtures/refs.bib") },
  appendices: if empty-opt {
    none
  } else {
    appendix[
      = 复杂多物理场推导细节 <app:deriv>

      本附录补充正文第二章定理证明所需的弱形式积分推导。

      $ integral_Omega nabla v dot (bold(K) nabla u) dif x + integral_(partial Omega_R) alpha u v dif s = integral_Omega f v dif x + integral_(partial Omega_N) g v dif s $ <eq:app-weak>

      #figure(
        image("fixtures/sample-fig.svg", width: 65%),
        caption: bilingual-caption("附录 A 收敛性验证图", "Appendix A convergence verification plot"),
      ) <fig:app-a>

      = 附加硬件平台参数 <app:hw>

      本附录列出集群测试节点的详细规格（验证附录 B 的编号递增 `图B.1`、`表B.1`）。

      #figure(
        image("fixtures/sample-fig.svg", width: 65%),
        caption: bilingual-caption("附录 B 节点扩展性对比图", "Appendix B node scalability plot"),
      ) <fig:app-b>

      #figure(
        three-line-table(
          columns: 3,
          header: ([节点类型], [计算核心], [内存容量]),
          [计算节点 A], [64 核], [512 GB],
          [计算节点 B], [128 核], [1024 GB],
        ),
        caption: bilingual-caption("附录 B 实验节点硬件配置", "Appendix B cluster hardware configuration"),
      ) <tab:app-b>
    ]
  },
  achievements: if empty-opt or doctype == "bachelor" {
    none
  } else {
    achievements[
      + #anonymize[欧阳上官, 张一, 李二]. 超大规模数字孪生增量求解器设计[J]. 计算机学报, 2026, 49(1): 1--18.
      + #anonymize[欧阳上官, 钱五]. 一种分布式多场耦合求解方法: CN118000001A[P]. 2026-03-01.
    ]
  },
  dataset: if empty-opt or doctype == "bachelor" { none } else { full-dataset },
  acknowledgments: if empty-opt {
    none
  } else {
    acknowledgments[
      谨向参与本项目联合指导的校内外导师团队以及提供算力支持的实验室全体成员致以诚挚谢意。
    ]
  },
)

= 极限边界与多页表格压力测试 <sec:stress-1>

== 单页超过十个脚注的降级与复原验证

本节在同一个自然页内连续放置十二个脚注，用以验证第 1 至第 10 个脚注按规范显示为圆圈数字（① 至 ⑩），而第 11 及第 12 个脚注能够平滑降级为 `[11]`、`[12]` 且不发生编译崩溃。
第 1 条#footnote[单页脚注测试第 1 条（①）。]、
第 2 条#footnote[单页脚注测试第 2 条（②）。]、
第 3 条#footnote[单页脚注测试第 3 条（③）。]、
第 4 条#footnote[单页脚注测试第 4 条（④）。]、
第 5 条#footnote[单页脚注测试第 5 条（⑤）。]、
第 6 条#footnote[单页脚注测试第 6 条（⑥）。]、
第 7 条#footnote[单页脚注测试第 7 条（⑦）。]、
第 8 条#footnote[单页脚注测试第 8 条（⑧）。]、
第 9 条#footnote[单页脚注测试第 9 条（⑨）。]、
第 10 条#footnote[单页脚注测试第 10 条（⑩）。]、
第 11 条#footnote[单页脚注超出 10 条后的降级测试第 11 条（应平滑降级为 `[11]` 或 `(11)`）。]、
第 12 条#footnote[单页脚注超出 10 条后的降级测试第 12 条。]

#if not empty-opt [
  引用验证示例：见文献 #inline-cite(<cn-journal-single>) 与 @cn-journal-multi，以及专著 @cn-book。
]

#quote-block[
  工程系统的可靠性不仅取决于峰值算力指标，更取决于极端边界输入条件下是否依然保持确定性退化与结构完整。
]

== 跨页三线表与重复表头测试

@tab:stress-three 包含 34 行数据，必然跨越多个页面，用于验证 `three-line-table` 在分页处自动重复表头且保持 20pt 固定行距。

#figure(
  three-line-table(
    columns: 4,
    header: ([实验工况], [并发线程], [收敛精度], [平均耗时 (ms)]),
    ..stress-three-rows,
  ),
  caption: bilingual-caption("跨页长三线表重复表头压力测试", "Multi-page three-line table repeating header stress test"),
) <tab:stress-three>

= 连续图表、复杂公式与跨页四线表 <sec:stress-2>

== 连续图表与复杂多行数学公式

下面测试连续两个图表及包含矩阵、分段函数与积分的多行复杂公式，并穿插 `proposition`、`corollary`、`example`、`remark` 环境。

#proposition[
  若迭代矩阵 $M$ 的谱半径满足 $rho(M) < 1$，则不动点迭代序列 ${x^((k))}$ 对任意初值均全局收敛。
]

#corollary[
  当预处理子 $P$ 满足 $kappa(P^(-1) A) = cal(O)(1)$ 时，共轭梯度法达到精度 $epsilon$ 所需迭代步数与网格规模无关。
]

#example[
  考虑二维泊松方程在 $256 times 256$ 均匀网格上的五点差分格式，预处理后条件数由 $2.6 times 10^4$ 降至 $4.1$。
]

#remark[
  所有矩阵算子均在双精度浮点下执行增量更新以抑制舍入误差累积。
]

$
  cal(J)(u, p) &= 1 / 2 integral_Omega norm(nabla u - bold(q)_"ref")^2 dif x + lambda / 2 integral_Omega (nabla dot bold(q) - f)^2 dif x \
  &= sum_(e=1)^(N_e) [ 1 / 2 bold(u)_e^top bold(K)_e bold(u)_e - bold(u)_e^top bold(f)_e ] + cases(
    0\, & "if" norm(bold(r))_2 <= epsilon,
    rho / 2 norm(bold(r))_2^2\, & "otherwise"
  )
$ <eq:stress-multi>

#figure(
  image("fixtures/sample-fig.svg", width: 70%),
  caption: bilingual-caption("连续插图一：多物理场迭代收敛曲线", "Consecutive figure 1: Multi-physics convergence curve"),
) <fig:stress-1>

#figure(
  image("fixtures/sample-fig.svg", width: 70%),
  caption: bilingual-caption("连续插图二：分布式扩展性对比", "Consecutive figure 2: Distributed scalability comparison"),
) <fig:stress-2>

== 跨页四线表（含底端汇总行）

@tab:stress-four 包含 28 行明细加 1 行汇总行，验证 `four-line-table` 跨页表头重复以及末尾汇总行上方 `0.5pt` 分隔线渲染。

#figure(
  four-line-table(
    columns: 3,
    header: ([任务名称], [采样点数], [通过率]),
    ..stress-four-rows,
  ),
  caption: bilingual-caption("跨页长四线表汇总测试", "Multi-page four-line table summary stress test"),
) <tab:stress-four>
