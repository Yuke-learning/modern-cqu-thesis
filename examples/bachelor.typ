// 重庆大学普通本科毕业论文（设计）本地快速上手模板
// 运行方式（在仓库根目录执行）：
//   typst compile --root . --input font-set=windows examples/bachelor.typ thesis-bachelor.pdf
//   typst compile --root . --input font-set=mac examples/bachelor.typ thesis-bachelor.pdf
//   typst compile --root . --input font-set=mac --input anonymous=true examples/bachelor.typ thesis-bachelor-blind.pdf

#import "../lib.typ": *

#let _bool-input(key, default) = {
  let val = sys.inputs.at(key, default: none)
  if val == "true" { true } else if val == "false" { false } else { default }
}

#show: thesis.with(
  doctype: "bachelor",
  category: "science", // 理工类 "science" | 人文社科类 "humanities"
  twoside: _bool-input("twoside", false), // 电子审阅或不足 30 页建议 false；双面装订打印设为 true
  anonymous: _bool-input("anonymous", false), // 一键盲审脱敏：可通过 --input anonymous=true 切换
  font-set: sys.inputs.at("font-set", default: "auto"), // 推荐按系统指定 "windows" | "mac" | "linux" | "fandol"
  info: (
    title: "面向重庆大学本科毕业论文的自动排版系统设计与实现",
    title-en: "Design and Implementation of an Automated Thesis Typesetting System for Chongqing University",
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
  abstract-zh: [
    毕业论文规范化排版是本科毕业设计质量把控的重要环节。针对传统文字处理软件中多级标题样式易漂移、图表单双面页眉维护繁琐以及跨平台字体不一致等问题，本文基于现代增量式排版引擎 Typst，设计并实现了面向重庆大学本科毕业论文的自动化排版系统。

    系统完整遵循 2023 年修订的本科毕业论文撰写规范，提供封面元数据自动排版、精确 20pt 固定行距、三线表/四线表组件与一键盲审脱敏能力。测试结果表明，该系统在多操作系统环境下均能快速稳定地生成规范 PDF 文档。
  ],
  keywords-zh: ("重庆大学", "本科毕业论文", "Typst", "自动化排版"),
  abstract-en: [
    Standardized typesetting is essential for maintaining the presentation quality of undergraduate theses. To address style drift, tedious header maintenance, and cross-platform font discrepancies in conventional word processors, this thesis presents an automated typesetting system built on Typst for Chongqing University undergraduate theses.

    Aligned with the 2023 revised undergraduate formatting specification, the system automates cover typography, strict 20pt fixed leading, three-line/four-line tables, and one-click blind-review redaction across operating systems.
  ],
  keywords-en: ("Chongqing University", "Undergraduate Thesis", "Typst", "Automated Typesetting"),
  show-toc: true,
  bibliography: std.bibliography("../template/refs.bib"),
  acknowledgments: [
    四载重大求学时光转瞬即逝。衷心感谢导师李四教授在毕业设计选题、系统实现与论文修改过程中给予的悉心指导与鼓励，同时感谢学院各位老师、同窗好友与家人的支持与陪伴。
  ],
)

= 绪论

== 研究背景与意义

随着高校教学数字化水平不断提升，本科毕业论文的格式审查趋于精细化与标准化#cite(<zhang2022surface>)。采用声明式标记语言将内容撰写与格式规则解耦，不仅能减少反复调整页边距、行距和参考文献编号的时间成本，也有利于代码化的版本管理#cite(<gonzalez2018digital>)。

== 本文主要工作

本文围绕重庆大学 2023 年修订本科撰写规范展开系统设计，主要工作如下：

1. 完成本科封面、英文题名页、中英文摘要、目录及后置版块的自动化版式构建；
2. 实现三线表/四线表跨页重复表头、圆圈脚注与 GB/T 7714-2015 顺序编码制文献支持#footnote[正文脚注按页独立编号，自动渲染为圆圈数字 ①–⑩。]。

= 系统设计与实验验证

== 性能对比分析

如@tab-bachelor-eval 所示，基于声明式排版架构的编译耗时与行距稳定性均优于传统手工排版流程，详见文献#inline-cite(<he2016deep>)与文献#inline-cite(<lin2017feature>)中的方法评估范式。

#figure(
  caption: [不同排版方案的效率与一致性对比],
)[
  #three-line-table(
    columns: (auto, 1fr, 1fr, 1fr),
    header: ([排版方案], [首次编译耗时], [行距偏差], [一键盲审]),
    rows: (
      ([传统文字处理软件], [手动调整], [易漂移], [需人工删改]),
      ([传统宏包模板], [数秒至十余秒], [较小], [需手动配置]),
      ([本文 Typst 方案], [亚秒级], [0.0 pt], [单参数切换]),
    ),
  )
] <tab-bachelor-eval>
