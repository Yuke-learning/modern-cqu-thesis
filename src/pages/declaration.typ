// Originality & Copyright Declarations (Bachelor End vs Graduate Front — Verbatim 2023 MIS Originals)
#import "../config/constants.typ": (
  BACHELOR-DECL-CONFIDENTIAL-LINE-1,
  BACHELOR-DECL-CONFIDENTIAL-LINE-2,
  BACHELOR-DECL-COPYRIGHT-BODY,
  BACHELOR-DECL-COPYRIGHT-TITLE,
  BACHELOR-DECL-DATE-LINE,
  BACHELOR-DECL-ORIGINALITY-PREFIX,
  BACHELOR-DECL-ORIGINALITY-SUFFIX,
  BACHELOR-DECL-ORIGINALITY-TITLE,
  BACHELOR-DECL-SIG-AUTHOR,
  BACHELOR-DECL-SIG-SUPERVISOR,
  BACHELOR-DECL-TOC-TITLE,
  BODY-INDENT,
  FS-SANHAO,
  FS-SIHAO,
  FS-XIAOSI,
  GRAD-DECL-COPYRIGHT-BODY-DELAYED,
  GRAD-DECL-COPYRIGHT-BODY-PUBLIC,
  GRAD-DECL-COPYRIGHT-TITLE,
  GRAD-DECL-NOTE-DELAYED,
  GRAD-DECL-NOTE-ELECTRONIC,
  GRAD-DECL-NOTE-SECRET-TAIL,
  GRAD-DECL-ORIGINALITY-PREFIX,
  GRAD-DECL-ORIGINALITY-SUFFIX,
  GRAD-DECL-ORIGINALITY-TITLE,
  GRAD-DECL-SECRET-CLAUSE-PREFIX,
  GRAD-DECL-SECRET-CLAUSE-SUFFIX,
  GRAD-DECL-SIG-AUTHOR,
  GRAD-DECL-SIG-DATE,
  GRAD-DECL-SIG-SUPERVISOR,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  UNIVERSITY-ZH,
)
#import "../layouts/page.typ": apply-bachelor-end-declaration-page, apply-unnumbered-page
#import "../utils/helpers.typ": format-date-zh, is-nonempty

#let _decl-blank(content-val, min-width: 6em) = {
  box(
    inset: (x: 4pt, bottom: 1.5pt),
    stroke: (bottom: 0.6pt),
    if is-nonempty(content-val) {
      [#content-val]
    } else {
      h(min-width)
    },
  )
}

#let _render-bachelor-declaration(config) = {
  // Emit metadata marker so outline.typ can append the unnumbered TOC entry without page number
  [#metadata(BACHELOR-DECL-TOC-TITLE) <cqu-bachelor-decl>]

  if config.info.declaration-scan != none {
    align(center + horizon, config.info.declaration-scan)
    return
  }

  set text(
    font: config.fonts.songti,
    size: FS-XIAOSI,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )

  v(8mm)

  align(
    center,
    text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#BACHELOR-DECL-ORIGINALITY-TITLE],
  )

  v(10pt)

  {
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: (amount: BODY-INDENT, all: true),
      justify: true,
    )
    [#BACHELOR-DECL-ORIGINALITY-PREFIX#config.info.title#BACHELOR-DECL-ORIGINALITY-SUFFIX]
  }

  v(24pt)

  {
    set par(first-line-indent: 0pt)
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [#BACHELOR-DECL-SIG-AUTHOR],
      [#BACHELOR-DECL-DATE-LINE],
    )
  }

  v(32pt)

  align(
    center,
    text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#BACHELOR-DECL-COPYRIGHT-TITLE],
  )

  v(10pt)

  {
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: (amount: BODY-INDENT, all: true),
      justify: true,
    )
    [#BACHELOR-DECL-COPYRIGHT-BODY]
  }

  v(14pt)

  {
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: (amount: BODY-INDENT, all: true),
    )
    [#BACHELOR-DECL-CONFIDENTIAL-LINE-1]
    parbreak()
    [#BACHELOR-DECL-CONFIDENTIAL-LINE-2]
  }

  v(24pt)

  {
    set par(leading: LEADING-20PT, spacing: 18pt, first-line-indent: 0pt)
    grid(
      columns: (1fr, auto),
      row-gutter: 18pt,
      align: (left, right),
      [#BACHELOR-DECL-SIG-AUTHOR],
      [#BACHELOR-DECL-DATE-LINE],
      [#BACHELOR-DECL-SIG-SUPERVISOR],
      [#BACHELOR-DECL-DATE-LINE],
    )
  }
}

#let _render-grad-declaration(config) = {
  if config.info.declaration-scan != none {
    align(center + horizon, config.info.declaration-scan)
    return
  }

  let info = config.info
  let decl-type = info.declaration-type
  let deg-char = if config.doctype == "doctor" { "博" } else { "硕" }

  set text(
    font: config.fonts.songti,
    size: FS-XIAOSI,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )

  v(4mm)

  // 1. Verbatim 2023 MIS 学位论文独创性声明
  align(
    center,
    text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#GRAD-DECL-ORIGINALITY-TITLE],
  )

  v(12pt)

  {
    set par(
      leading: 20pt - 1em,
      spacing: 20pt - 1em,
      first-line-indent: (amount: BODY-INDENT, all: true),
      justify: true,
    )
    [
      #GRAD-DECL-ORIGINALITY-PREFIX#underline(offset: 2pt)[　#deg-char　]士学位论文《#underline(offset: 2pt)[#info.title]》#GRAD-DECL-ORIGINALITY-SUFFIX
    ]
  }

  v(18pt)

  {
    set text(size: FS-SIHAO)
    set par(leading: 22pt - 1em, spacing: 12pt, first-line-indent: 0pt)
    grid(
      columns: (1.2fr, 1fr),
      row-gutter: 14pt,
      align: (left, left),
      [#GRAD-DECL-SIG-AUTHOR],
      [#GRAD-DECL-SIG-DATE],
      [#GRAD-DECL-SIG-SUPERVISOR],
      [#GRAD-DECL-SIG-DATE],
    )
  }

  v(24pt)

  // 2. Secret vs Public / Delayed Authorization Section (Verbatim 2023 MIS .doc)
  if decl-type == "secret" {
    let secret-display = if info.secret-level != "公开" { info.secret-level } else { "" }
    {
      set par(
        leading: 22pt - 1em,
        spacing: 12pt,
        first-line-indent: 0pt,
        justify: true,
      )
      [审核通过的#strong[涉密论文不签署“授权书”]，须填写以下内容：]
      parbreak()
      block(
        inset: (left: 1.5em),
        [#GRAD-DECL-SECRET-CLAUSE-PREFIX#_decl-blank(secret-display, min-width: 4em)，涉密期限至#_decl-blank("", min-width: 3.5em)年#_decl-blank("", min-width: 2em)月#_decl-blank("", min-width: 2em)日。],
      )
    }

    v(22pt)

    {
      set par(
        leading: 20pt - 1em,
        spacing: 8pt,
        first-line-indent: 0pt,
        justify: true,
      )
      [#strong[说明：]本声明#underline(offset: 2pt)[#strong[必须]]#GRAD-DECL-NOTE-SECRET-TAIL]
    }
  } else {
    align(
      center,
      text(font: config.fonts.heiti, size: FS-SANHAO, weight: "bold")[#GRAD-DECL-COPYRIGHT-TITLE],
    )

    v(12pt)

    {
      set par(
        leading: 20pt - 1em,
        spacing: 10pt,
        first-line-indent: (amount: BODY-INDENT, all: true),
        justify: true,
      )
      [#GRAD-DECL-COPYRIGHT-BODY-PUBLIC]
      if decl-type == "delayed" {
        parbreak()
        [缓公开学位论文到期后应遵守此规定。（缓公开期限至#_decl-blank("", min-width: 3.5em)年#_decl-blank("", min-width: 2em)月#_decl-blank("", min-width: 2em)日。）]
      }
    }

    v(16pt)

    {
      set par(leading: 22pt - 1em, spacing: 8pt, first-line-indent: 0pt)
      grid(
        columns: (1fr, 1fr),
        column-gutter: 12pt,
        align: (left, left),
        [作者签名：#_decl-blank("", min-width: 7em)],
        [导师签名：#_decl-blank("", min-width: 8em)],
      )
      v(6pt)
      align(right)[　　　年　　月　　日　　]
      v(8pt)
      stack(
        dir: ttb,
        spacing: 9pt,
        [研究生学号：#_decl-blank(info.student-id, min-width: 14em)],
        [所属学院：#_decl-blank(if type(info.college) == str { info.college.replace("\n", "") } else { info.college }, min-width: 18em)],
        grid(
          columns: (1fr, 1fr),
          align: (left, left),
          [毕业院校：#_decl-blank(strong[#UNIVERSITY-ZH], min-width: 7em)],
          [毕业年月：#_decl-blank(format-date-zh(info.date), min-width: 7em)],
        ),
        [\*作者联系电话：#_decl-blank("", min-width: 14em)],
        [\*作者E\_mail：#_decl-blank("", min-width: 15em)],
      )
    }

    v(14pt)

    {
      set par(
        leading: 20pt - 1em,
        spacing: 6pt,
        first-line-indent: 0pt,
        justify: true,
      )
      [#GRAD-DECL-NOTE-ELECTRONIC]
      if decl-type == "delayed" {
        parbreak()
        [#GRAD-DECL-NOTE-DELAYED]
      }
    }
  }
}

#let render-declaration(config) = {
  if config.anonymous {
    return none
  }
  if config.doctype == "bachelor" {
    apply-bachelor-end-declaration-page(config, _render-bachelor-declaration(config))
  } else {
    apply-unnumbered-page(config, _render-grad-declaration(config))
  }
}
