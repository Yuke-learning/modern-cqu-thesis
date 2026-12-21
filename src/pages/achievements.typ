// Graduate Innovative Achievements Section (攻读学位期间取得的创新成果)
#import "../config/constants.typ": (
  ACHIEVEMENTS-TITLE,
  FS-WUHAO,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/blank-page.typ": smart-pagebreak
#import "../utils/helpers.typ": is-nonempty

#let achievements(body) = [#body]

#let render-achievements(config, body) = {
  if not config.show-achievements or not is-nonempty(body) {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  heading(level: 1, numbering: none, outlined: true)[#ACHIEVEMENTS-TITLE]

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

  body
}
