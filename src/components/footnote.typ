// Per-Page Circled Footnotes (①..⑩, graceful [11]+ fallback) & 1/4 Width Separator Rule
#import "../config/constants.typ": FS-XIAOWU, LINE-BOTTOM-EDGE, LINE-TOP-EDGE

#let FOOTNOTE-SEP-LINE = line(length: 25%, stroke: 0.5pt)

#let _CIRCLED-NUMS = ("①", "②", "③", "④", "⑤", "⑥", "⑦", "⑧", "⑨", "⑩")

#let _format-footnote-mark(idx) = {
  if idx >= 1 and idx <= 10 {
    _CIRCLED-NUMS.at(idx - 1)
  } else {
    "[" + str(idx) + "]"
  }
}

#let _footnote-page-index(page, global-num) = {
  let fns = query(footnote).filter(fn => fn.location().page() == page)
  let idx = 1
  for fn in fns {
    if counter(footnote).at(fn.location()).first() == global-num {
      return idx
    }
    idx += 1
  }
  global-num
}

#let apply-footnote-style(config, body) = {
  let fn-leading = 20pt - FS-XIAOWU

  set footnote(numbering: (..nums) => context {
    let global-num = nums.pos().first()
    _format-footnote-mark(_footnote-page-index(here().page(), global-num))
  })

  set footnote.entry(
    separator: FOOTNOTE-SEP-LINE,
    gap: fn-leading,
  )

  show footnote.entry: it => {
    let loc = it.note.location()
    context {
      let global-num = counter(footnote).at(loc).first()
      let idx = _footnote-page-index(loc.page(), global-num)
      let mark = _format-footnote-mark(idx)
      set text(
        font: config.fonts.songti,
        size: FS-XIAOWU,
        top-edge: LINE-TOP-EDGE,
        bottom-edge: LINE-BOTTOM-EDGE,
      )
      set par(
        leading: fn-leading,
        spacing: fn-leading,
        first-line-indent: 0pt,
        justify: true,
      )
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.35em,
        mark,
        it.note.body,
      )
    }
  }

  body
}
