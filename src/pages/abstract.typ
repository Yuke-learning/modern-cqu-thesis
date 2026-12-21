// Chinese & English Abstracts + Semicolon-Separated Keywords
#import "../config/constants.typ": (
  ABSTRACT-TITLE-EN-BACHELOR,
  ABSTRACT-TITLE-EN-GRAD,
  ABSTRACT-TITLE-ZH-BACHELOR,
  ABSTRACT-TITLE-ZH-GRAD,
  BODY-INDENT,
  FS-SANHAO,
  FS-XIAOSI,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/blank-page.typ": smart-pagebreak
#import "../utils/helpers.typ": format-keywords, is-nonempty, to-plain-text

#let _filter-keywords(keywords) = {
  if keywords == none {
    ()
  } else {
    keywords.filter(k => {
      is-nonempty(k) and (
        to-plain-text(k).trim() != ""
          or (type(k) == content and k.func() == math.equation)
      )
    })
  }
}

#let _render-abstract-heading(title, font, config) = {
  show heading.where(level: 1): it => {
    set text(
      font: font,
      size: FS-SANHAO,
      weight: "bold",
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: 0pt,
    )
    align(
      center,
      block(
        width: 100%,
        above: 20pt,
        below: 20pt + LEADING-20PT,
        sticky: true,
        it.body,
      ),
    )
  }
  heading(level: 1, numbering: none, outlined: true)[#title]
}

#let render-abstract-zh(config, abstract-zh, keywords-zh) = {
  let has-body = is-nonempty(abstract-zh)
  let valid-kw = _filter-keywords(keywords-zh)
  let has-kw = valid-kw.len() > 0
  if not has-body and not has-kw {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  let title = if config.doctype == "bachelor" {
    ABSTRACT-TITLE-ZH-BACHELOR
  } else {
    ABSTRACT-TITLE-ZH-GRAD
  }

  _render-abstract-heading(title, config.fonts.heiti, config)

  set text(
    font: config.fonts.songti,
    size: FS-XIAOSI,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(
    leading: LEADING-20PT,
    spacing: LEADING-20PT,
    first-line-indent: (amount: BODY-INDENT, all: true),
    justify: true,
  )

  if has-body {
    abstract-zh
  }

  if has-kw {
    block(
      width: 100%,
      above: 20pt + LEADING-20PT,
      below: 0pt,
      {
        set par(first-line-indent: 0pt, hanging-indent: 4em)
        [#text(font: config.fonts.heiti, weight: "bold")[关键词：]#format-keywords(valid-kw, sep: "；")]
      },
    )
  }
}

#let render-abstract-en(config, abstract-en, keywords-en) = {
  let has-body = is-nonempty(abstract-en)
  let valid-kw = _filter-keywords(keywords-en)
  let has-kw = valid-kw.len() > 0
  if not has-body and not has-kw {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  let title = if config.doctype == "bachelor" {
    ABSTRACT-TITLE-EN-BACHELOR
  } else {
    ABSTRACT-TITLE-EN-GRAD
  }

  _render-abstract-heading(title, config.fonts.serif, config)

  set text(
    font: config.fonts.serif,
    size: FS-XIAOSI,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(
    leading: LEADING-20PT,
    spacing: LEADING-20PT,
    first-line-indent: (amount: BODY-INDENT, all: true),
    justify: true,
  )

  if has-body {
    abstract-en
  }

  if has-kw {
    block(
      width: 100%,
      above: 20pt + LEADING-20PT,
      below: 0pt,
      {
        set par(first-line-indent: 0pt, hanging-indent: 5.5em)
        [#strong[Key words:] #format-keywords(valid-kw, sep: "; ")]
      },
    )
  }
}
