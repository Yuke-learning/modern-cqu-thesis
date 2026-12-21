// Body Typography, Exact 20pt Leading, CJK Fake-Bold/Italic & Float Defaults
#import "@preview/cuti:0.4.0": show-cn-fakebold, show-cn-fakeitalic
#import "../config/constants.typ": (
  BODY-INDENT,
  FS-WUHAO,
  FS-XIAOSI,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/helpers.typ": cqu-anonymous
#import "../utils/numbering.typ": equation-numbering, figure-numbering, table-numbering

#let apply-body-style(config, body) = {
  let styled = {
    cqu-anonymous.update(config.anonymous)

    set text(
      font: config.fonts.songti,
      size: FS-XIAOSI,
      lang: "zh",
      region: "cn",
      cjk-latin-spacing: auto,
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )

    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: (amount: BODY-INDENT, all: true),
      justify: true,
    )

    show math.equation: set text(font: config.fonts.math)
    set math.equation(numbering: equation-numbering)

    show raw: set text(font: config.fonts.mono)

    show figure.where(kind: table): set block(breakable: true)
    show figure.where(kind: table): set figure.caption(position: top)
    show figure.where(kind: image): set figure.caption(position: bottom)
    show figure.where(kind: image): set figure(numbering: figure-numbering)
    show figure.where(kind: table): set figure(numbering: table-numbering)

    show figure.caption: set text(
      font: config.fonts.songti,
      size: FS-WUHAO,
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    show figure.caption: set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: 0pt,
    )
    set figure.caption(separator: "  ")

    show table: set par(first-line-indent: 0pt)
    show bibliography: set par(first-line-indent: 0pt)

    body
  }

  let styled = if config.use-fakebold { show-cn-fakebold(styled) } else { styled }
  let styled = if config.fakeitalic { show-cn-fakeitalic(styled) } else { styled }
  styled
}
