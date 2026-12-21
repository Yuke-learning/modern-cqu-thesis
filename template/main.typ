#import "@preview/modern-cqu-thesis:0.1.0": *

#let _bool-input(key, default) = {
  let val = sys.inputs.at(key, default: none)
  if val == "true" { true } else if val == "false" { false } else { default }
}

#show: thesis.with(
  doctype: "master",
  category: "academic",
  discipline-category: "science",
  twoside: _bool-input("twoside", true),
  anonymous: _bool-input("anonymous", false),
  font-set: sys.inputs.at("font-set", default: "auto"),
  info: (
    title: "基于多尺度特征融合的轻量级工业视觉表面缺陷检测方法研究",
    title-en: "Research on Lightweight Industrial Visual Surface Defect Detection Based on Multi-Scale Feature Fusion",
    author: "张明",
    author-en: "Zhang Ming",
    student-id: "20230001",
    supervisor: "李华 教授",
    supervisor-en: "Prof. Li Hua",
    college: "计算机学院",
    college-en: "College of Computer Science",
    major: "计算机科学与技术",
    major-en: "Computer Science and Technology",
    discipline-class: "工学",
    discipline-en: "Computer Science and Technology",
    research-field: "计算机视觉与智能检测",
    chair: "王建国 教授",
    date: "2026年6月",
    date-en: "June 2026",
    clc: "TP391.4",
    udc: "004.9",
  ),
  abstract-zh: [
    工业表面缺陷检测是智能制造质量控制体系中的关键环节。针对实际产线场景中微细裂纹对比度低、缺陷尺度跨度大以及背景纹理干扰复杂等问题，本文围绕多尺度特征融合与轻量化检测框架展开系统研究。

    首先，本文在经典深度残差特征提取主干的基础上，引入自适应跨层注意力加权策略，缓解深层语义特征与浅层空间细节之间的语义鸿沟；其次，设计兼顾多感受野聚合的双向特征金字塔融合模块，并结合面向困难样本的联合损失函数提升微小缺陷召回率。在公开带钢表面缺陷数据集上的对比实验表明，所提方法在保证实时推理速度的同时显著提高了平均检测精度。
  ],
  keywords-zh: ("工业视觉", "表面缺陷检测", "多尺度特征融合", "深度学习"),
  abstract-en: [
    Automated surface defect inspection plays an essential role in quality assurance for smart manufacturing. In real industrial production lines, tiny cracks often exhibit low contrast, large scale variations, and severe background texture interference, posing significant challenges to conventional detectors.

    To address these issues, this thesis investigates multi-scale feature fusion and lightweight detection architectures. First, an adaptive cross-layer attention weighting mechanism is introduced into a deep residual backbone to bridge the semantic gap between high-level semantics and shallow spatial details. Second, a bidirectional feature pyramid module with multi-receptive-field aggregation and a joint focal localization loss are formulated to improve the recall of tiny defects. Experimental results on public steel surface defect benchmarks demonstrate that the proposed approach achieves higher mean average precision while maintaining real-time inference efficiency.
  ],
  keywords-en: ("industrial vision", "surface defect detection", "multi-scale feature fusion", "deep learning"),
  show-toc: true,
  bibliography: std.bibliography("refs.bib"),
  acknowledgments: [
    时光荏苒，研究生阶段的学习与科研生活即将画上句号。衷心感谢导师李华教授在选题论证、理论推导与论文撰写过程中给予的悉心指导与大力支持。感谢课题组各位同学在实验平台搭建与数据整理方面的无私帮助，同时感谢重庆大学计算机学院提供的良好科研环境。

    最后，向审阅本论文的各位专家学者致以诚挚的敬意与感谢！
  ],
)

= 绪论

== 研究背景与意义

随着制造业向自动化与智能化方向不断迈进，工业产品表面质量在线检测在航空航天、汽车制造及冶金加工等领域发挥着越来越重要的作用#cite(<zhang2022surface>)。传统基于人工目检或手工图像特征阈值分割的检测方法在复杂工况下鲁棒性较差，难以满足高速产线对精度与实时性的双重要求#cite(<gonzalez2018digital>)。

=== 国内外研究现状

近年来，以深度残差网络（ResNet）为代表的卷积神经网络方法显著提升了视觉表征能力。文献#inline-cite(<he2016deep>)提出的残差跳跃连接有效缓解了深层网络梯度退化问题；在此基础上，文献#inline-cite(<lin2017feature>)构建了自顶向下的特征金字塔网络（FPN），通过跨尺度融合兼顾语义表达与定位精度。然而，面对工业场景中极小尺度的划痕与点状缺陷，单向融合机制仍容易丢失高频细节信息。

== 本文主要研究内容

针对上述不足，本文的主要工作包括以下两个方面：

1. 提出一种轻量级双向多尺度特征融合结构，在增强浅层定位细节的同时抑制背景纹理噪声。
2. 构建联合分类与边界回归损失函数，并在典型工业表面缺陷基准数据集上开展定量消融与对比评估。

= 多尺度特征融合检测模型

== 网络结构设计与理论分析

本文提出的特征融合流程如@fig-fusion-arch 所示。输入图像首先经骨干网络提取多层级特征图 $C_2, C_3, C_4$，随后送入双向自适应融合模块生成增强特征金字塔 $P_2, P_3, P_4$，最终由检测头输出缺陷类别与包围框。

#figure(
  kind: image,
  caption: bilingual-caption(
    "双向多尺度特征融合检测框架示意图",
    "Architecture of the bidirectional multi-scale feature fusion detector",
  ),
)[
  #set text(size: 9pt)
  #set par(leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)
  #let node(label, fill-color: rgb("#eef4fb")) = rect(
    width: 31mm,
    inset: (x: 4pt, y: 5pt),
    radius: 3pt,
    fill: fill-color,
    stroke: 0.75pt + rgb("#2b5b84"),
    align(center + horizon, label),
  )
  #grid(
    columns: (auto, auto, auto, auto, auto),
    column-gutter: 5pt,
    align: center + horizon,
    node[输入图像 $I$],
    [$-->$],
    node(fill-color: rgb("#f6f8fa"))[残差骨干\ ($C_2, C_3, C_4$)],
    [$-->$],
    node[双向特征融合\ ($P_2, P_3, P_4$)],
  )
  #v(6pt)
  #grid(
    columns: (auto, auto, auto),
    column-gutter: 6pt,
    align: center + horizon,
    node(fill-color: rgb("#fdf6ec"))[联合损失优化],
    [$<--$],
    node[多尺度检测头\ (类别与边界框)],
  )
] <fig-fusion-arch>

为进一步平衡前景缺陷与大量背景负样本之间的梯度贡献，模型总训练目标定义如@eq-loss 所示：

$ cal(L)_"total" = cal(L)_"cls" (p_i, y_i) + lambda sum_(k=1)^K w_k dot cal(L)_"reg" (b_i, hat(b)_i) $ <eq-loss>

其中，$cal(L)_"cls"$ 为类别焦点损失，$cal(L)_"reg"$ 为边界框回归损失，$lambda$ 与 $w_k$ 分别为平衡系数与第 $k$ 个尺度的权重因子。

== 实验结果与分析

为验证所提模块的有效性，实验在统一训练策略下对比了不同特征融合架构的检测性能，定量对比结果见@tab-metrics。由@tab-metrics 可知，引入双向跨尺度融合后，模型在保持较快推理帧率的同时取得了更高的检测精度，说明多尺度细节增强对微细缺陷识别具有明显增益。

#figure(
  caption: bilingual-caption(
    "不同检测模型在带钢表面缺陷数据集上的性能对比",
    "Performance comparison of detection models on the steel surface defect dataset",
  ),
)[
  #three-line-table(
    columns: (auto, 1fr, 1fr, 1fr),
    header: ([模型配置], [mAP\@0.5 (%)], [参数量 (M)], [推理速度 (FPS)]),
    rows: (
      ([基线 FPN], [74.2], [28.4], [58.6]),
      ([单向注意力融合], [76.8], [29.1], [54.3]),
      ([双向融合（本文）], [79.5], [29.7], [52.1]),
    ),
  )
] <tab-metrics>
