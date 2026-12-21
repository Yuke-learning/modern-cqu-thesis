// Table of Contents (TOC), List of Figures (LOF) & List of Tables (LOT)
#import "../components/caption.typ": with-caption-mode
#import "../config/constants.typ": (
  BACHELOR-DECL-TOC-TITLE,
  FS-SANHAO,
  FS-SIHAO,
  FS-WUHAO,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  LOF-TITLE-EN,
  LOF-TITLE-ZH,
  LOT-TITLE-EN,
  LOT-TITLE-ZH,
  TOC-TITLE-BACHELOR,
  TOC-TITLE-GRAD,
)
#import "../utils/blank-page.typ": smart-pagebreak
#import "../utils/numbering.typ": in-appendix

#let _render-outline-heading(title, font) = {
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

#let _render-float-list(title, font, mode, target, config) = {
  smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })
  _render-outline-heading(title, font)

  with-caption-mode(mode, {
    show outline.entry: it => {
      set text(
        font: if mode == "en" { config.fonts.serif } else { config.fonts.songti },
        size: FS-WUHAO,
        top-edge: LINE-TOP-EDGE,
        bottom-edge: LINE-BOTTOM-EDGE,
      )
      set par(
        leading: 20pt - FS-WUHAO,
        spacing: 20pt - FS-WUHAO,
        first-line-indent: 0pt,
      )
      let fig = it.element
      let entry = if fig.func() == figure {
        let loc = fig.location()
        let ch = counter(heading).at(loc).first()
        let is-app = in-appendix.at(loc)
        let fig-num = counter(figure.where(kind: fig.kind)).at(loc).first()
        let chap-prefix = if ch <= 0 {
          ""
        } else if is-app {
          std.numbering("A", ch) + "."
        } else {
          str(ch) + "."
        }
        let supp = if mode == "en" {
          if fig.kind == table { "Table " } else { "Fig. " }
        } else {
          if fig.kind == table { "表" } else { "图" }
        }
        link(loc, it.indented([#supp#chap-prefix#fig-num], it.inner()))
      } else {
        it
      }
      block(above: 0pt, below: 20pt - FS-WUHAO, entry)
    }
    outline(title: none, target: target)
  })
}

#let render-outline(config) = {
  if config.show-toc {
    smart-pagebreak(weak: true, to: if config.twoside { "odd" } else { none })

    let toc-title = if config.doctype == "bachelor" {
      TOC-TITLE-BACHELOR
    } else {
      TOC-TITLE-GRAD
    }

    {
      show heading.where(level: 1): it => {
        set text(
          font: config.fonts.heiti,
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
      [#heading(level: 1, numbering: none, outlined: true)[#toc-title] <cqu-toc-heading>]
    }

    {
      show outline.entry: it => {
        if it.element.at("label", default: none) == <cqu-toc-heading> {
          return none
        }
        let lvl = it.level
        let sz = if lvl == 1 { FS-SIHAO } else { FS-WUHAO }
        let wt = if lvl <= 2 { "bold" } else { "regular" }
        let ind = if lvl == 1 { 0em } else if lvl == 2 { 1em } else { 2em }
        set text(
          font: config.fonts.songti,
          size: sz,
          weight: wt,
          top-edge: LINE-TOP-EDGE,
          bottom-edge: LINE-BOTTOM-EDGE,
        )
        set par(
          leading: 20pt - sz,
          spacing: 20pt - sz,
          first-line-indent: 0pt,
        )
        block(above: 0pt, below: 20pt - sz, inset: (left: ind), it)
      }

      outline(title: none, depth: 3, indent: 0pt)

      // Bachelor non-anonymous: unnumbered declaration entry at end of TOC without page number
      if config.doctype == "bachelor" and not config.anonymous {
        context {
          let decls = query(<cqu-bachelor-decl>)
          let entry-text = text(
            font: config.fonts.songti,
            size: FS-SIHAO,
            weight: "bold",
            top-edge: LINE-TOP-EDGE,
            bottom-edge: LINE-BOTTOM-EDGE,
          )[#BACHELOR-DECL-TOC-TITLE]
          block(
            width: 100%,
            above: 0pt,
            below: 20pt - FS-SIHAO,
            if decls.len() > 0 {
              link(decls.first().location(), entry-text)
            } else {
              entry-text
            },
          )
        }
      }
    }
  }

  if config.show-lof {
    _render-float-list(
      LOF-TITLE-ZH,
      config.fonts.heiti,
      "zh",
      figure.where(kind: image),
      config,
    )
    if config.bilingual-caption {
      _render-float-list(
        LOF-TITLE-EN,
        config.fonts.serif,
        "en",
        figure.where(kind: image),
        config,
      )
    }
  }

  if config.show-lot {
    _render-float-list(
      LOT-TITLE-ZH,
      config.fonts.heiti,
      "zh",
      figure.where(kind: table),
      config,
    )
    if config.bilingual-caption {
      _render-float-list(
        LOT-TITLE-EN,
        config.fonts.serif,
        "en",
        figure.where(kind: table),
        config,
      )
    }
  }
}
