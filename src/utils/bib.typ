// GB/T 7714-2015 Bibliography Wrapper (Numeric, Author-Date, Note, or Custom CSL)
#import "../config/constants.typ": (
  BIB-STYLE-MAP,
  BIB-TITLE,
  FS-WUHAO,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "blank-page.typ": smart-pagebreak

#let resolve-bib-csl(bib-style, bib-csl: none) = {
  if bib-csl != none {
    if type(bib-csl) == bytes {
      bib-csl
    } else {
      str(bib-csl)
    }
  } else {
    BIB-STYLE-MAP.at(bib-style)
  }
}

#let render-bibliography(bib-content, config) = {
  if bib-content == none {
    return none
  }

  let style-val = resolve-bib-csl(config.bib-style, bib-csl: config.bib-csl)

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  heading(level: 1, numbering: none, outlined: true)[#BIB-TITLE]

  {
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
      justify: true,
    )
    set bibliography(title: none, style: style-val)
    show bibliography: set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: 0pt,
      justify: true,
    )
    bib-content
  }
}
