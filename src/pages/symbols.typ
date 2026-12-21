// List of Symbols and Abbreviations (主要符号及缩略词对照表)
#import "../config/constants.typ": (
  FS-XIAOSI,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  SYMBOLS-TITLE,
)
#import "../utils/blank-page.typ": smart-pagebreak

#let symbols-table(..args) = {
  let pos = args.pos()
  let pairs = if pos.len() == 1 and type(pos.first()) == array {
    let first = pos.first()
    if first.len() == 2 and type(first.first()) != array {
      (first,)
    } else {
      first
    }
  } else {
    pos
  }

  if pairs.len() == 0 {
    return none
  }

  set text(
    size: FS-XIAOSI,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(
    leading: LEADING-20PT,
    spacing: LEADING-20PT,
    first-line-indent: 0pt,
  )

  table(
    columns: (auto, 1fr),
    stroke: none,
    align: (left + top, left + top),
    column-gutter: 2em,
    inset: (x: 4pt, y: 4pt),
    ..pairs.map(item => (item.at(0), item.at(1))).flatten(),
  )
}

#let render-symbols(config, symbols) = {
  if symbols == none {
    return none
  }
  if type(symbols) == array and symbols.len() == 0 {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  heading(level: 1, numbering: none, outlined: true)[#SYMBOLS-TITLE]

  set text(
    font: config.fonts.songti,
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

  if type(symbols) == array {
    symbols-table(symbols)
  } else {
    symbols
  }
}
