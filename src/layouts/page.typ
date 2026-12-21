// Page Geometry, Running Headers, Footers & Matter Transitions
#import "../config/constants.typ": (
  APPENDIX-PREFIX,
  FOOTER-DESCENT,
  FS-XIAOWU,
  HEADER-ASCENT,
  HEADER-RULE-INSET,
  HEADER-RULE-STROKE,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  PAGE-MARGINS-ONESIDE,
  PAGE-MARGINS-TWOSIDE,
  PAGE-PAPER,
  THESIS-NAME-ZH,
)
#import "../utils/blank-page.typ": is-page-empty, smart-pagebreak
#import "../utils/helpers.typ": to-plain-text
#import "../utils/numbering.typ": in-appendix

// Clean extra decorative spaces in unnumbered front/back Chinese titles (e.g. "摘    要" -> "摘要")
#let _clean-header-title(body) = {
  let plain = to-plain-text(body)
  if plain in ("摘  要", "摘    要") {
    [摘要]
  } else if plain in ("目  录", "目    录") {
    [目录]
  } else if plain == "致    谢" {
    [致谢]
  } else if type(body) == content and body.has("text") {
    let cleaned = body.text.replace(
      regex("([\p{Han}]) {2,}([\p{Han}])"),
      m => m.captures.at(0) + m.captures.at(1),
    )
    [#cleaned]
  } else {
    body
  }
}

// Query active outlined level-1 heading up to and including the current page.
// Must be called inside `context`.
#let current-chapter-title() = {
  let cur-page = here().page()
  let headings = query(heading.where(level: 1, outlined: true)).filter(
    h => h.location().page() <= cur-page,
  )
  if headings.len() == 0 {
    return []
  }
  let h = headings.last()
  let loc = h.location()
  if h.numbering != none {
    let nums = counter(heading).at(loc)
    let prefix = if in-appendix.at(loc) {
      APPENDIX-PREFIX + std.numbering("A", ..nums)
    } else {
      std.numbering(h.numbering, ..nums)
    }
    [#prefix #h.body]
  } else {
    _clean-header-title(h.body)
  }
}

#let thesis-header(config) = context {
  if is-page-empty() {
    return none
  }
  let thesis-name = THESIS-NAME-ZH.at(config.doctype)
  let ch-title = current-chapter-title()
  set text(
    font: config.fonts.songti,
    size: config.header-size,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(first-line-indent: 0pt, justify: false)

  let inner = if config.twoside {
    if calc.even(here().page()) {
      align(center, thesis-name)
    } else {
      align(center, if ch-title == [] { hide[占] } else { ch-title })
    }
  } else {
    grid(
      columns: (auto, 1fr),
      column-gutter: 1em,
      align: (left, right),
      thesis-name,
      if ch-title == [] { hide[占] } else { ch-title },
    )
  }

  block(
    width: 100%,
    inset: (bottom: HEADER-RULE-INSET),
    stroke: (bottom: HEADER-RULE-STROKE),
    inner,
  )
}

#let thesis-footer(config) = context {
  if is-page-empty() {
    return none
  }
  set text(
    font: config.fonts.serif,
    size: FS-XIAOWU,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(first-line-indent: 0pt, justify: false)
  align(center, counter(page).display())
}

#let section-break(twoside) = {
  smart-pagebreak(weak: true, to: if twoside { "odd" } else { none })
}

// Single-sided unnumbered sheets (Cover, Graduate CN Title, EN Title, Grad Declaration)
#let apply-unnumbered-page(config, body) = {
  set page(
    paper: PAGE-PAPER,
    margin: PAGE-MARGINS-ONESIDE,
    header: none,
    footer: none,
    numbering: none,
  )
  pagebreak(weak: true)
  body
}

// Roman-numbered Frontmatter (Abstract, TOC, LOF, LOT, Symbols)
#let apply-frontmatter-page(config, body) = {
  set page(
    paper: PAGE-PAPER,
    margin: if config.twoside { PAGE-MARGINS-TWOSIDE } else { PAGE-MARGINS-ONESIDE },
    header-ascent: HEADER-ASCENT,
    footer-descent: FOOTER-DESCENT,
    header: thesis-header(config),
    footer: thesis-footer(config),
    numbering: "I",
  )
  section-break(config.twoside)
  counter(page).update(1)
  body
}

// Arabic-numbered Mainmatter & Backmatter (Chapters, Bib, Appendices, Achievements, Dataset, Acknowledgments)
#let apply-mainmatter-page(config, body) = {
  set page(
    paper: PAGE-PAPER,
    margin: if config.twoside { PAGE-MARGINS-TWOSIDE } else { PAGE-MARGINS-ONESIDE },
    header-ascent: HEADER-ASCENT,
    footer-descent: FOOTER-DESCENT,
    header: thesis-header(config),
    footer: thesis-footer(config),
    numbering: "1",
  )
  section-break(config.twoside)
  counter(page).update(1)
  body
}

// Bachelor End Declaration: clears header/footer/margins BEFORE section-break
// so any auto-inserted blank even page never leaks headers or footers.
#let apply-bachelor-end-declaration-page(config, body) = {
  set page(
    paper: PAGE-PAPER,
    margin: PAGE-MARGINS-ONESIDE,
    header: none,
    footer: none,
    numbering: none,
  )
  section-break(config.twoside)
  body
}
