// Thesis Dataset Page (学位论文数据集, 23 + 1 Appendix 4 Fields)
#import "../config/constants.typ": (
  DATASET-TITLE,
  DEGREE-CATEGORY-NAME,
  DEGREE-LEVEL-NAME,
  FS-WUHAO,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  SCHOOL-CODE,
  UNIVERSITY-ZH,
)
#import "../utils/blank-page.typ": smart-pagebreak
#import "../utils/helpers.typ": extract-year, format-authors, format-keywords, is-nonempty

#let dataset(data) = data

#let _render-dataset-table(config, data, keywords-zh) = {
  let info = config.info

  let raw-kw = data.at("keywords", default: keywords-zh)
  let kw-val = if type(raw-kw) == array {
    format-keywords(raw-kw, sep: "；")
  } else {
    [#raw-kw]
  }

  let default-secret = if info.declaration-type == "delayed" {
    "公开"
  } else {
    info.secret-level
  }
  let secret-val = data.at("secret-level", default: default-secret)
  let clc-val = data.at("clc", default: info.clc)
  let grantor-val = data.at("degree-grantor", default: UNIVERSITY-ZH)
  let grantor-code-val = data.at("degree-grantor-code", default: info.school-code)
  let deg-cat-val = data.at(
    "degree-category",
    default: DEGREE-CATEGORY-NAME.at(config.category, default: ""),
  )
  let deg-lvl-val = data.at(
    "degree-level",
    default: DEGREE-LEVEL-NAME.at(config.doctype, default: ""),
  )
  let title-val = data.at("title", default: info.title)
  let subtitle-val = data.at(
    "subtitle",
    default: if info.subtitle != none { info.subtitle } else { "" },
  )
  let lang-val = data.at("language", default: "中文")
  let author-val = data.at("author", default: info.author)
  let sid-val = data.at("student-id", default: info.student-id)
  let unit-val = data.at("training-unit", default: UNIVERSITY-ZH)
  let unit-code-val = data.at("training-unit-code", default: SCHOOL-CODE)
  let major-val = data.at(
    "major",
    default: if is-nonempty(info.major) { info.major } else { info.research-field },
  )
  let field-val = data.at("research-field", default: info.research-field)
  let study-years-val = data.at("study-years", default: "")
  let deg-year-val = data.at("degree-year", default: extract-year(info.date))
  let submit-date-val = data.at("submit-date", default: info.date)

  let raw-total-pages = data.at("total-pages", default: auto)
  let total-pages-val = if raw-total-pages == auto {
    context str(counter(page).final().first())
  } else {
    [#raw-total-pages]
  }

  let raw-sup = data.at("supervisor", default: info.supervisor)
  let sup-val = if type(raw-sup) == array {
    format-authors(raw-sup)
  } else {
    [#raw-sup]
  }
  let sup-title-val = data.at("supervisor-title", default: "")
  let chair-val = data.at("chair", default: info.chair)
  let format-val = data.at("electronic-format", default: "文本")

  let rows = (
    ("1", "关键词", kw-val),
    ("2", "密级", [#secret-val]),
    ("3", "中图分类号", [#clc-val]),
    ("4", "学位授予单位名称", [#grantor-val]),
    ("5", "学位授予单位代码", [#grantor-code-val]),
    ("6", "学位类别", [#deg-cat-val]),
    ("7", "学位级别", [#deg-lvl-val]),
    ("8", "论文题名", [#title-val]),
    ("9", "并列题名", [#subtitle-val]),
    ("10", "论文语种", [#lang-val]),
    ("11", "作者姓名", [#author-val]),
    ("12", "学号", [#sid-val]),
    ("13", "培养单位名称", [#unit-val]),
    ("14", "培养单位代码", [#unit-code-val]),
    ("15", "学科专业", [#major-val]),
    ("16", "研究方向", [#field-val]),
    ("17", "学制", [#study-years-val]),
    ("18", "学位授予年", [#deg-year-val]),
    ("19", "论文提交日期", [#submit-date-val]),
    ("20", "论文总页数", total-pages-val),
    ("21", "导师姓名", sup-val),
    ("22", "职称", [#sup-title-val]),
    ("23", "答辩委员会主席", [#chair-val]),
    ("注", "电子版论文提交格式", [#format-val]),
  )

  set text(
    font: config.fonts.songti,
    size: FS-WUHAO,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(
    leading: LEADING-20PT,
    spacing: LEADING-20PT,
    first-line-indent: 0pt,
  )

  table(
    columns: (3.6em, 11em, 1fr),
    align: (center + horizon, left + horizon, left + horizon),
    stroke: 0.5pt,
    inset: (x: 6pt, y: 4pt),
    table.header(
      repeat: true,
      [*序号*], [*数据项*], [*内容*],
    ),
    ..rows.map(r => (r.at(0), r.at(1), r.at(2))).flatten(),
  )
}

#let render-dataset(config, data, keywords-zh: ()) = {
  if data == none or config.anonymous {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  heading(level: 1, numbering: none, outlined: true)[#DATASET-TITLE]

  if type(data) == dictionary {
    _render-dataset-table(config, data, keywords-zh)
  } else {
    set text(
      font: config.fonts.songti,
      size: FS-WUHAO,
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: 0pt,
    )
    data
  }
}
