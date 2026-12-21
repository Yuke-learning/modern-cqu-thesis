// Independent Humanities Quotation Block (独立引文)
#import "../config/constants.typ": FS-XIAOSI, LEADING-20PT, LINE-BOTTOM-EDGE, LINE-TOP-EDGE
#import "../config/fonts.typ": FONT-SETS

#let cqu-quote-fonts = state("cqu-quote-fonts", none)

#let set-quote-fonts(fonts) = {
  cqu-quote-fonts.update(fonts)
}

// Blank line above & below, no quotation marks, left indent 4em, 12pt Kaiti, 20pt fixed leading
#let quote-block(body, fonts: none) = context {
  let resolved-fonts = if fonts != none {
    fonts
  } else {
    let st = cqu-quote-fonts.get()
    if st != none { st } else { FONT-SETS.at("auto") }
  }

  block(
    width: 100%,
    above: 20pt + (20pt - FS-XIAOSI),
    below: 20pt + (20pt - FS-XIAOSI),
    inset: (left: 4em),
    {
      set text(
        font: resolved-fonts.kaiti,
        size: FS-XIAOSI,
        top-edge: LINE-TOP-EDGE,
        bottom-edge: LINE-BOTTOM-EDGE,
      )
      set par(
        leading: LEADING-20PT,
        spacing: LEADING-20PT,
        first-line-indent: 0pt,
        justify: true,
      )
      body
    },
  )
}
