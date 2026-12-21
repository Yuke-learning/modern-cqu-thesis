// 重庆大学硕士 / 博士学位论文本地快速上手模板
// 运行方式（在仓库根目录执行）：
//   typst compile --root . --input font-set=windows examples/master.typ thesis-master.pdf
//   typst compile --root . --input font-set=mac examples/master.typ thesis-master.pdf
//   typst compile --root . --input font-set=mac --input anonymous=true examples/master.typ thesis-master-blind.pdf

#import "../lib.typ": *

#let _bool-input(key, default) = {
  let val = sys.inputs.at(key, default: none)
  if val == "true" { true } else if val == "false" { false } else { default }
}

#show: thesis.with(
  doctype: "master", // "master" | "doctor"
  category: "academic", // 学术学位 "academic" | 专业学位 "professional"
  discipline-category: "science", // "science" | "humanities"
  twoside: _bool-input("twoside", true), // 双面印刷默认 true；电子审阅单面版可传 --input twoside=false
  anonymous: _bool-input("anonymous", false), // 一键盲审脱敏：可通过 --input anonymous=true 切换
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
    declaration-type: "public", // 2023 MIS 三版声明："public" | "delayed" | "secret"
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
  bibliography: std.bibliography("../template/refs.bib"),
  acknowledgments: [
    时光荏苒，研究生阶段的学习与科研生活即将画上句号。衷心感谢导师李华教授在选题论证、理论推导与论文撰写过程中给予的悉心指导与大力支持。感谢课题组各位同学在实验平台搭建与数据整理方面的无私帮助，同时感谢重庆大学计算机学院提供的良好科研环境。

    最后，向审阅本论文的各位专家学者致以诚挚的敬意与感谢！
  ],
)

= 绪论

== 研究背景与意义

随着制造业向自动化与智能化方向不断迈进，工业产品表面质量在线检测在航空航天、汽车制造及冶金加工等领域发挥着越来越重要的作用#cite(<zhang2022surface>)。传统基于人工目检或手工图像特征阈值分割的检测方法在复杂工况下鲁棒性较差，难以满足高速产线对精度与实时性的双重要求#cite(<gonzalez2018digital>)。

=== 国内外研究现状

近年来，以深度残差网络（ResNet）为代表的卷积神经网络方法显著提升了视觉表征能力。文献#inline-cite(<he2016deep>)提出的残差跳跃连接有效缓解了深层网络梯度退化问题；在此基础上，文献#inline-cite(<lin2017feature>)构建了自顶向下的特征金字塔网络（FPN），通过跨尺度融合兼顾语义表达与定位精度。

= 多尺度特征融合检测模型

== 损失函数与定量对比

模型总训练目标定义如@eq-loss 所示：

$ cal(L)_"total" = cal(L)_"cls" (p_i, y_i) + lambda sum_(k=1)^K w_k dot cal(L)_"reg" (b_i, hat(b)_i) $ <eq-loss>

不同特征融合架构的定量对比结果见@tab-metrics。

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
