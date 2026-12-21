// Bachelor 2024 & Graduate 2023 Covers + Graduate Chinese Title Page (G1 3.2.2)
#import "../config/constants.typ": (
  DEGREE-CATEGORY-LABEL,
  EMBLEM-WIDTH,
  FS-ERHAO,
  FS-SANHAO,
  FS-SIHAO,
  FS-WUHAO,
  FS-XIAOER,
  FS-XIAOYI,
  FS-YIHAO,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  THESIS-NAME-ZH,
  default-emblem,
)
#import "../layouts/page.typ": apply-unnumbered-page
#import "../utils/helpers.typ": anonymize-text, format-authors, format-date-zh, is-nonempty

#let _render-emblem(config) = {
  if config.emblem == auto {
    align(center, default-emblem(width: EMBLEM-WIDTH))
  } else if config.emblem != none {
    align(center, config.emblem)
  } else {
    none
  }
}

#let _cover-field-row(label, val, label-width: 6.5em, val-width: 82mm) = {
  (
    align(right + bottom, box(width: label-width, align(right, [#label]))),
    align(
      center + bottom,
      block(
        width: val-width,
        inset: (bottom: 3pt, x: 4pt),
        stroke: (bottom: 0.75pt),
        [#val],
      ),
    ),
  )
}

#let _render-bachelor-cover(config) = {
  let info = config.info
  let anon = config.anonymous

  set text(
    font: config.fonts.heiti,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(first-line-indent: 0pt)

  v(10mm)

  // 2023 Spec §4.2 & Official Word .doc: 黑体小二号 (18pt), 居中
  align(
    center,
    text(font: config.fonts.heiti, size: FS-XIAOER, weight: "bold")[#THESIS-NAME-ZH.bachelor],
  )

  v(1.2fr)

  // 2023 Spec §4.2 & Official Word .doc (Style 20): 黑体二号 (22pt), 居中
  align(
    center,
    block(width: 90%, {
      set par(leading: 30pt - 1em, spacing: 10pt)
      text(font: config.fonts.heiti, size: FS-ERHAO, weight: "bold")[#info.title]
      if is-nonempty(info.subtitle) {
        linebreak()
        text(font: config.fonts.heiti, size: FS-XIAOER, weight: "bold")[—— #info.subtitle]
      }
    }),
  )

  v(1fr)

  let emb = _render-emblem(config)
  if emb != none {
    emb
    v(1fr)
  }

  // 2023 Spec §4.2 & Official Word .doc (P[11]-P[15]): 黑体三号 (16pt), 学号数字 TNR 三号, 无下划线
  let meta-lines = ()
  meta-lines.push(("学　　生：", anonymize-text(info.author, anon)))
  meta-lines.push((
    "学　　号：",
    text(font: config.fonts.serif, size: FS-SANHAO)[#anonymize-text(info.student-id, anon)],
  ))
  meta-lines.push((
    "指导教师：",
    format-authors(info.supervisor, sep: "，", anonymous: anon),
  ))
  if is-nonempty(info.assistant-supervisor) {
    meta-lines.push((
      "助理指导教师：",
      format-authors(info.assistant-supervisor, sep: "，", anonymous: anon),
    ))
  }
  if is-nonempty(info.external-supervisor) {
    meta-lines.push((
      "校外指导教师：",
      anonymize-text(info.external-supervisor, anon),
    ))
  }
  meta-lines.push(("专　　业：", info.major))

  let row-gap = if meta-lines.len() >= 6 { 10pt } else { 14pt }

  align(
    center,
    block(width: 86%, {
      set text(font: config.fonts.heiti, size: FS-SANHAO)
      set par(leading: 24pt - 1em, spacing: 4pt)
      grid(
        columns: (auto, auto),
        column-gutter: 0.2em,
        row-gutter: row-gap,
        align: (right + top, left + top),
        ..meta-lines.map(((k, v)) => ([#k], [#v])).flatten(),
      )
    }),
  )

  v(1.2fr)

  // 2023 Spec §4.2 & Official Word .doc (P[18]-P[19]): 学院黑体小二号 (18pt), 时间黑体三号 (16pt)
  align(
    center,
    block(width: 88%, {
      set par(leading: 26pt - 1em, spacing: 10pt)
      if is-nonempty(info.college) {
        text(font: config.fonts.heiti, size: FS-XIAOER)[#info.college]
        if is-nonempty(info.date) {
          v(8pt)
        }
      }
      if is-nonempty(info.date) {
        text(font: config.fonts.heiti, size: FS-SANHAO)[#format-date-zh(info.date)]
      }
    }),
  )

  v(6mm)
}

#let _render-grad-cover-page(config) = {
  let info = config.info
  let anon = config.anonymous

  set text(
    font: config.fonts.songti,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(first-line-indent: 0pt)

  // Top classification & institutional identifiers
  {
    set text(font: config.fonts.songti, size: FS-WUHAO)
    set par(leading: 16pt - 1em, spacing: 4pt)
    let secret-display = if info.secret-level != "公开" and info.secret-years != none {
      info.secret-level + "（" + str(info.secret-years) + "年）"
    } else {
      info.secret-level
    }
    grid(
      columns: (1fr, 1fr),
      align: (left + top, right + top),
      stack(
        dir: ttb,
        spacing: 6pt,
        [分类号：#info.clc],
        [密　级：#secret-display],
      ),
      stack(
        dir: ttb,
        spacing: 6pt,
        [学校代码：#info.school-code],
        [U　D　C：#info.udc],
        ..(if info.equivalent-education { ([（同等学力）],) } else { () }),
      ),
    )
  }

  v(1fr)

  align(
    center,
    block(width: 92%, {
      set par(leading: 30pt - 1em, spacing: 10pt)
      text(font: config.fonts.heiti, size: FS-ERHAO, weight: "bold")[#info.title]
      if is-nonempty(info.subtitle) {
        linebreak()
        text(font: config.fonts.heiti, size: FS-XIAOER, weight: "bold")[—— #info.subtitle]
      }
    }),
  )

  v(0.9fr)

  let emb = _render-emblem(config)
  if emb != none {
    emb
    v(0.9fr)
  }

  align(
    center,
    stack(
      dir: ttb,
      spacing: 10pt,
      text(font: config.fonts.heiti, size: FS-YIHAO, weight: "bold")[#THESIS-NAME-ZH.at(config.doctype)],
      text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#DEGREE-CATEGORY-LABEL.at(config.category)],
    ),
  )

  v(0.9fr)

  let has-long-label = is-nonempty(info.assistant-supervisor) or is-nonempty(info.external-supervisor)
  let lbl-w = if has-long-label { 7em } else { 5em }

  let rows = ()
  rows += _cover-field-row("作者姓名：", anonymize-text(info.author, anon), label-width: lbl-w)
  rows += _cover-field-row(
    "指导教师：",
    format-authors(info.supervisor, sep: "、", anonymous: anon),
    label-width: lbl-w,
  )
  if is-nonempty(info.assistant-supervisor) {
    rows += _cover-field-row(
      "助理指导教师：",
      format-authors(info.assistant-supervisor, sep: "、", anonymous: anon),
      label-width: lbl-w,
    )
  }
  if is-nonempty(info.external-supervisor) {
    rows += _cover-field-row(
      "校外指导教师：",
      anonymize-text(info.external-supervisor, anon),
      label-width: lbl-w,
    )
  }

  align(
    center,
    {
      set text(font: config.fonts.heiti, size: FS-SIHAO)
      set par(leading: 20pt - 1em, spacing: 4pt)
      grid(
        columns: (auto, 82mm),
        column-gutter: 0.4em,
        row-gutter: 12pt,
        ..rows,
      )
    },
  )

  v(1fr)

  align(
    center,
    block(width: 88%, {
      set text(font: config.fonts.heiti, size: FS-SIHAO)
      set par(leading: 24pt - 1em, spacing: 8pt)
      if is-nonempty(info.college) {
        [#info.college]
        linebreak()
      }
      if is-nonempty(info.date) {
        [#format-date-zh(info.date)]
      }
    }),
  )

  v(4mm)
}

#let _render-grad-chinese-title-page(config) = {
  let info = config.info
  let anon = config.anonymous

  set text(
    font: config.fonts.heiti,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(first-line-indent: 0pt)

  v(12mm)

  // Title: 二号 (22pt) Heiti, 30pt line spacing
  align(
    center,
    block(width: 92%, {
      set par(leading: 30pt - 1em, spacing: 30pt - 1em)
      text(font: config.fonts.heiti, size: FS-ERHAO, weight: "bold")[#info.title]
      if is-nonempty(info.subtitle) {
        linebreak()
        text(font: config.fonts.heiti, size: FS-XIAOER, weight: "bold")[—— #info.subtitle]
      }
    }),
  )

  v(1fr)

  // Thesis type (一号 26pt) & Degree category (三号 16pt)
  align(
    center,
    stack(
      dir: ttb,
      spacing: 14pt,
      text(font: config.fonts.heiti, size: FS-YIHAO, weight: "bold")[#THESIS-NAME-ZH.at(config.doctype)],
      text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#DEGREE-CATEGORY-LABEL.at(config.category)],
    ),
  )

  v(1.2fr)

  // Metadata: 三号 (16pt) Heiti, 40pt line spacing
  let meta-lines = ()
  meta-lines.push(("作者姓名：", anonymize-text(info.author, anon)))
  meta-lines.push(("指导教师：", format-authors(info.supervisor, sep: "、", anonymous: anon)))
  if is-nonempty(info.assistant-supervisor) {
    meta-lines.push(("助理指导教师：", format-authors(info.assistant-supervisor, sep: "、", anonymous: anon)))
  }
  if is-nonempty(info.external-supervisor) {
    meta-lines.push(("校外指导教师：", anonymize-text(info.external-supervisor, anon)))
  }
  if config.category == "academic" {
    if is-nonempty(info.discipline-class) {
      meta-lines.push(("学科门类：", info.discipline-class))
    }
    if is-nonempty(info.major) {
      meta-lines.push(("专　　业：", info.major))
    }
  } else {
    if is-nonempty(info.discipline-class) {
      meta-lines.push(("专业学位类别：", info.discipline-class))
    }
    // G1 §3.2.2 (1) ⑤: 仅工程（类）专业学位填写领域；非工程（类）专业学位不填写领域
    if config.engineering and is-nonempty(info.major) {
      meta-lines.push(("领　　域：", info.major))
    }
  }
  if is-nonempty(info.research-field) {
    meta-lines.push(("研究方向：", info.research-field))
  }
  if anon or is-nonempty(info.chair) {
    meta-lines.push(("答辩委员会主席：", anonymize-text(info.chair, anon)))
  }
  let date-str = format-date-zh(info.date)
  if is-nonempty(date-str) {
    meta-lines.push(("授位时间：", date-str))
  }

  let row-gap = if meta-lines.len() >= 8 { 14pt } else { 20pt }

  align(
    center,
    {
      set text(font: config.fonts.heiti, size: FS-SANHAO)
      set par(leading: 40pt - 1em, spacing: 40pt - 1em)
      grid(
        columns: (auto, auto),
        column-gutter: 0.4em,
        row-gutter: row-gap,
        align: (right + top, left + top),
        ..meta-lines.map(((k, v)) => ([#k], block(width: 78mm, [#v]))).flatten(),
      )
    },
  )

  v(1fr)
}

#let render-cover(config) = {
  apply-unnumbered-page(config, {
    set text(hyphenate: false)
    set par(justify: false)
    if config.doctype == "bachelor" {
      _render-bachelor-cover(config)
    } else {
      _render-grad-cover-page(config)
      pagebreak(weak: true)
      _render-grad-chinese-title-page(config)
    }
  })
}
