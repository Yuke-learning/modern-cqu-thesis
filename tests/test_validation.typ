// Negative Validation Test Suite for modern-cqu-thesis
// Parameterized via `sys.inputs.case`. Every case MUST fail compilation with a
// bilingual `[modern-cqu-thesis 参数错误 / Parameter Error]` message.

#import "../lib.typ": thesis

#let case = sys.inputs.at("case", default: "invalid-doctype")
#let font-set = sys.inputs.at("font-set", default: "fandol")

#let base-info = (
  title: "测试论文题目",
  author: "张三",
  student-id: "20220001",
  supervisor: "李四 教授",
)

#let run-case(case) = {
  if case == "invalid-doctype" {
    thesis.with(doctype: "postdoc", font-set: font-set, info: base-info)
  } else if case == "invalid-category-bachelor" {
    thesis.with(doctype: "bachelor", category: "academic", font-set: font-set, info: base-info)
  } else if case == "invalid-category-grad" {
    thesis.with(doctype: "master", category: "science", font-set: font-set, info: base-info)
  } else if case == "invalid-discipline-category" {
    thesis.with(doctype: "master", discipline-category: "engineering", font-set: font-set, info: base-info)
  } else if case == "engineering-on-bachelor" {
    thesis.with(doctype: "bachelor", category: "science", engineering: true, font-set: font-set, info: base-info)
  } else if case == "engineering-on-academic" {
    thesis.with(doctype: "master", category: "academic", engineering: true, font-set: font-set, info: base-info)
  } else if case == "missing-title" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (author: "张三", student-id: "20220001", supervisor: "李四 教授"),
    )
  } else if case == "empty-title" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (title: "   ", author: "张三", student-id: "20220001", supervisor: "李四 教授"),
    )
  } else if case == "missing-author" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (title: "测试论文题目", student-id: "20220001", supervisor: "李四 教授"),
    )
  } else if case == "missing-supervisor" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (title: "测试论文题目", author: "张三", student-id: "20220001"),
    )
  } else if case == "missing-student-id-bachelor" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (title: "测试论文题目", author: "张三", supervisor: "李四 教授"),
    )
  } else if case == "unknown-info-key" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      info: (..base-info, blindtrail: true),
    )
  } else if case == "unknown-fonts-key" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      fonts: (kaiti_sc: "Kaiti SC"),
      info: base-info,
    )
  } else if case == "unknown-dataset-key" {
    thesis.with(
      doctype: "master",
      category: "academic",
      font-set: font-set,
      info: base-info,
      dataset: (unknown_field: "invalid"),
    )
  } else if case == "bad-type-twoside" {
    thesis.with(doctype: "bachelor", twoside: "true", font-set: font-set, info: base-info)
  } else if case == "bad-type-keywords" {
    thesis.with(doctype: "bachelor", keywords-zh: "关键词", font-set: font-set, info: base-info)
  } else if case == "bad-type-symbols" {
    thesis.with(doctype: "bachelor", symbols: (("a",),), font-set: font-set, info: base-info)
  } else if case == "invalid-bib-style" {
    thesis.with(doctype: "bachelor", bib-style: "apa", font-set: font-set, info: base-info)
  } else if case == "invalid-font-set" {
    thesis.with(doctype: "bachelor", font-set: "ubuntu", info: base-info)
  } else if case == "invalid-secret-level" {
    thesis.with(
      doctype: "master",
      font-set: font-set,
      info: (..base-info, secret-level: "绝密"),
    )
  } else if case == "invalid-declaration-type" {
    thesis.with(
      doctype: "master",
      font-set: font-set,
      info: (..base-info, declaration-type: "embargo"),
    )
  } else if case == "bad-type-fonts-value" {
    thesis.with(
      doctype: "bachelor",
      font-set: font-set,
      fonts: (songti: 123),
      info: base-info,
    )
  } else {
    assert(false, message: "[modern-cqu-thesis 参数错误 / Parameter Error] 未知测试 case `" + case + "` / Unknown validation test case `" + case + "`")
  }
}

#show: run-case(case)

= 测试章节
验证用例占位正文。
