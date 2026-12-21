// Bachelor 2024 & Graduate 2023 (G2/G3/G4) English Title Pages
#import "../config/constants.typ": (
  FS-ERHAO,
  FS-SANHAO,
  FS-SIHAO,
  FS-XIAOER,
  FS-XIAOSAN,
  FS-XIAOSI,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
  THESIS-NAME-EN-BACHELOR,
  UNIVERSITY-EN,
  grad-en-degree-phrase,
  grad-en-submission-line,
)
#import "../layouts/page.typ": apply-unnumbered-page
#import "../utils/helpers.typ": format-authors, format-date-en, is-nonempty

#let _render-bachelor-title-en(config) = {
  let info = config.info
  let anon = config.anonymous

  let author-str = format-authors(info.author-en, anonymous: anon)
  let sup-str = format-authors(info.supervisor-en, sep: ", ", anonymous: anon)

  v(12mm)

  align(
    center,
    text(size: FS-SANHAO, weight: "bold")[#THESIS-NAME-EN-BACHELOR],
  )

  v(1.2fr)

  if is-nonempty(info.title-en) or is-nonempty(info.subtitle-en) {
    align(
      center,
      block(width: 92%, {
        set par(leading: 28pt - 1em, spacing: 8pt)
        if is-nonempty(info.title-en) {
          text(size: FS-ERHAO, weight: "bold")[#info.title-en]
        }
        if is-nonempty(info.subtitle-en) {
          if is-nonempty(info.title-en) {
            linebreak()
          }
          text(size: FS-SANHAO, weight: "bold")[#info.subtitle-en]
        }
      }),
    )

    v(10pt)
    v(1.2fr)
  }

  let meta-lines = ()
  if is-nonempty(author-str) {
    meta-lines.push([By #author-str])
  }
  if is-nonempty(sup-str) {
    meta-lines.push([Supervised by #sup-str])
  }
  if is-nonempty(info.assistant-supervisor-en) {
    meta-lines.push([Assistant Supervisor: #format-authors(info.assistant-supervisor-en, sep: ", ", anonymous: anon)])
  }
  if is-nonempty(info.external-supervisor-en) {
    meta-lines.push([External Supervisor: #format-authors(info.external-supervisor-en, sep: ", ", anonymous: anon)])
  }

  if meta-lines.len() > 0 or is-nonempty(info.major-en) {
    align(
      center,
      block(width: 90%, {
        set text(size: FS-SANHAO)
        set par(leading: 28pt - 1em, spacing: 10pt)
        if meta-lines.len() > 0 {
          meta-lines.join(linebreak())
        }
        if is-nonempty(info.major-en) {
          if meta-lines.len() > 0 {
            v(10pt)
          }
          [Major: #info.major-en]
        }
      }),
    )

    v(10pt)
    v(1.4fr)
  }

  align(
    center,
    block(width: 90%, {
      set par(leading: 26pt - 1em, spacing: 8pt)
      if is-nonempty(info.college-en) {
        text(size: FS-XIAOER)[#info.college-en]
        linebreak()
      }
      text(size: FS-XIAOER)[#UNIVERSITY-EN]
      if is-nonempty(info.date-en) {
        v(6pt)
        text(size: FS-SANHAO)[#format-date-en(info.date-en)]
      }
    }),
  )

  v(4mm)
}

#let _render-grad-title-en(config) = {
  let info = config.info
  let anon = config.anonymous

  let author-str = format-authors(info.author-en, anonymous: anon)
  let sup-str = format-authors(info.supervisor-en, sep: ", ", anonymous: anon)
  let sub-line = grad-en-submission-line(config.doctype)
  let deg-phrase = grad-en-degree-phrase(
    config.doctype,
    config.category,
    config.discipline-category,
    config.engineering,
    info.discipline-en,
  )

  v(4mm)
  v(0.5fr)

  if is-nonempty(info.title-en) or is-nonempty(info.subtitle-en) {
    align(
      center,
      block(width: 92%, {
        if is-nonempty(info.title-en) {
          set text(size: FS-ERHAO, weight: "bold")
          set par(leading: 28pt - 1em, spacing: 8pt)
          [#info.title-en]
        }
        if is-nonempty(info.subtitle-en) {
          if is-nonempty(info.title-en) {
            v(8pt)
          }
          set text(size: FS-SANHAO, weight: "bold")
          set par(leading: 24pt - 1em, spacing: 6pt)
          [#info.subtitle-en]
        }
      }),
    )

    v(10pt)
    v(1fr)
  }

  // G1 §3.2.2 (2) ②: Times New Roman 小三号 (15pt), 居中, 固定值 30 磅
  align(
    center,
    block(width: 90%, {
      set text(size: FS-XIAOSAN)
      set par(leading: 30pt - 1em, spacing: 6pt)
      [#sub-line]
      linebreak()
      [#deg-phrase]
    }),
  )

  v(10pt)
  v(1.1fr)

  // G1 §3.2.2 (2) ③: 责任者、授位时间 Times New Roman 小二号 (18pt) 加粗, 居中, 固定值 30 磅
  let meta-sz = if is-nonempty(info.external-supervisor-en) and is-nonempty(info.assistant-supervisor-en) {
    FS-SANHAO
  } else {
    FS-XIAOER
  }
  let meta-lead = if meta-sz == FS-XIAOER { 30pt - 1em } else { 24pt - 1em }

  if is-nonempty(author-str) {
    align(
      center,
      block(width: 90%, {
        set text(size: meta-sz, weight: "bold")
        set par(leading: meta-lead, spacing: 8pt)
        [By]
        linebreak()
        [#author-str]
        if config.category == "professional" and is-nonempty(info.research-field-en) {
          linebreak()
          [(#info.research-field-en)]
        }
      }),
    )

    v(8pt)
    v(0.7fr)
  }

  let sup-lines = ()
  if is-nonempty(sup-str) {
    sup-lines.push([Supervised by #sup-str])
  }
  if is-nonempty(info.assistant-supervisor-en) {
    sup-lines.push([Assistant Supervisor: #format-authors(info.assistant-supervisor-en, sep: ", ", anonymous: anon)])
  }
  if is-nonempty(info.external-supervisor-en) {
    sup-lines.push([External Supervisor: #format-authors(info.external-supervisor-en, sep: ", ", anonymous: anon)])
  }

  if sup-lines.len() > 0 {
    align(
      center,
      block(width: 90%, {
        set text(size: meta-sz, weight: "bold")
        set par(leading: meta-lead, spacing: 8pt)
        sup-lines.join(linebreak())
      }),
    )

    v(8pt)
    v(1fr)
  }

  align(
    center,
    block(width: 90%, {
      set text(size: meta-sz, weight: "bold")
      set par(leading: meta-lead, spacing: 6pt)
      if is-nonempty(info.college-en) {
        [#info.college-en]
        linebreak()
      }
      [#UNIVERSITY-EN]
      linebreak()
      [Chongqing, China]
      if is-nonempty(info.date-en) {
        linebreak()
        [#format-date-en(info.date-en)]
      }
    }),
  )

  v(4mm)
}

#let render-title-en(config) = {
  apply-unnumbered-page(config, {
    set text(
      font: config.fonts.serif,
      size: FS-XIAOSI,
      lang: "en",
      region: "us",
      hyphenate: false,
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    set par(first-line-indent: 0pt, justify: false)

    if config.doctype == "bachelor" {
      _render-bachelor-title-en(config)
    } else {
      _render-grad-title-en(config)
    }
  })
}
