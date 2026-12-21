// modern-cqu-thesis: An unofficial modern Typst thesis template for Chongqing University
// Public entrypoint re-exporting `thesis` and all user-facing helper components.

#import "src/config/validate.typ": validate-config
#import "src/utils/helpers.typ": anonymize, format-authors, is-nonempty, to-plain-text
#import "src/utils/bib.typ": render-bibliography, resolve-bib-csl
#import "src/layouts/page.typ": apply-frontmatter-page, apply-mainmatter-page
#import "src/layouts/body.typ": apply-body-style
#import "src/layouts/heading.typ": apply-heading-style
#import "src/pages/cover.typ": render-cover
#import "src/pages/title-en.typ": render-title-en
#import "src/pages/declaration.typ": render-declaration
#import "src/pages/abstract.typ": render-abstract-en, render-abstract-zh
#import "src/pages/outline.typ": render-outline
#import "src/pages/symbols.typ": render-symbols, symbols-table
#import "src/pages/appendix.typ": appendix, render-appendices
#import "src/pages/achievements.typ": achievements, render-achievements
#import "src/pages/dataset.typ": dataset, render-dataset
#import "src/pages/acknowledgments.typ": acknowledgments, render-acknowledgments
#import "src/components/tables.typ": four-line-table, three-line-table
#import "src/components/caption.typ": bilingual-caption, set-bilingual-caption-enabled
#import "src/components/quote.typ": quote-block, set-quote-fonts
#import "src/components/cite.typ": inline-cite
#import "src/components/footnote.typ": apply-footnote-style
#import "src/components/theorems.typ": (
  corollary,
  definition,
  example,
  lemma,
  proof,
  proposition,
  remark,
  theorem,
)

#let thesis(
  doctype: "bachelor",
  category: auto,
  discipline-category: "science",
  engineering: false,
  twoside: true,
  anonymous: false,
  bilingual-caption: auto,
  bib-style: "numeric",
  bib-csl: none,
  font-set: "auto",
  fonts: (:),
  fakebold: auto,
  fakeitalic: false,
  emblem: auto,
  header-size: auto,
  info: (:),
  abstract-zh: none,
  keywords-zh: (),
  abstract-en: none,
  keywords-en: (),
  show-toc: true,
  show-lof: false,
  show-lot: false,
  symbols: none,
  bibliography: none,
  appendices: none,
  achievements: none,
  show-achievements: auto,
  dataset: none,
  acknowledgments: none,
  body,
) = {
  let config = validate-config(
    doctype: doctype,
    category: category,
    discipline-category: discipline-category,
    engineering: engineering,
    twoside: twoside,
    anonymous: anonymous,
    bilingual-caption: bilingual-caption,
    bib-style: bib-style,
    bib-csl: bib-csl,
    font-set: font-set,
    fonts: fonts,
    fakebold: fakebold,
    fakeitalic: fakeitalic,
    emblem: emblem,
    header-size: header-size,
    info: info,
    abstract-zh: abstract-zh,
    keywords-zh: keywords-zh,
    abstract-en: abstract-en,
    keywords-en: keywords-en,
    show-toc: show-toc,
    show-lof: show-lof,
    show-lot: show-lot,
    symbols: symbols,
    bibliography: bibliography,
    appendices: appendices,
    achievements: achievements,
    show-achievements: show-achievements,
    dataset: dataset,
    acknowledgments: acknowledgments,
  )

  set document(
    title: to-plain-text(config.info.title),
    author: if config.anonymous { () } else { format-authors(config.info.author) },
  )

  let doc-content = {
    set-bilingual-caption-enabled(config.bilingual-caption, fonts: config.fonts)
    set-quote-fonts(config.fonts)

    render-cover(config)
    render-title-en(config)

    if config.doctype in ("master", "doctor") {
      render-declaration(config)
    }

    let has-frontmatter = (
      is-nonempty(abstract-zh)
        or is-nonempty(keywords-zh)
        or is-nonempty(abstract-en)
        or is-nonempty(keywords-en)
        or config.show-toc
        or config.show-lof
        or config.show-lot
        or is-nonempty(symbols)
    )

    if has-frontmatter {
      apply-frontmatter-page(config, {
        render-abstract-zh(config, abstract-zh, keywords-zh)
        render-abstract-en(config, abstract-en, keywords-en)
        render-outline(config)
        render-symbols(config, symbols)
      })
    }

    apply-mainmatter-page(config, {
      body
      render-bibliography(bibliography, config)
      render-appendices(config, appendices)
      render-achievements(config, achievements)
      render-dataset(config, config.dataset, keywords-zh: keywords-zh)
      render-acknowledgments(config, acknowledgments)
    })

    if config.doctype == "bachelor" {
      render-declaration(config)
    }
  }

  let doc-content = if bibliography != none {
    set std.bibliography(style: resolve-bib-csl(config.bib-style, bib-csl: config.bib-csl))
    doc-content
  } else {
    doc-content
  }

  apply-body-style(
    config,
    apply-footnote-style(
      config,
      apply-heading-style(config, doc-content),
    ),
  )
}
