// Acknowledgments Section (致谢; omitted when anonymous: true)
#import "../config/constants.typ": (
  ACKNOWLEDGMENTS-TITLE,
  ACKNOWLEDGMENTS-TITLE-BACHELOR,
  BODY-INDENT,
  FS-XIAOSI,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/blank-page.typ": smart-pagebreak
#import "../utils/helpers.typ": is-nonempty

#let acknowledgments(body) = [#body]

#let render-acknowledgments(config, body) = {
  if config.anonymous or not is-nonempty(body) {
    return none
  }

  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

  let title = if config.doctype == "bachelor" {
    ACKNOWLEDGMENTS-TITLE-BACHELOR
  } else {
    ACKNOWLEDGMENTS-TITLE
  }

  heading(level: 1, numbering: none, outlined: true)[#title]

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

  body
}
