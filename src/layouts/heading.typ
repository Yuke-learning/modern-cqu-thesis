// Heading Numbering & Level 1-5 Styling (Science, Grad Humanities, 2023 Bachelor Humanities & Appendix)
#import "../config/constants.typ": (
  APPENDIX-PREFIX,
  FS-SANHAO,
  FS-SIHAO,
  FS-XIAOSAN,
  FS-XIAOSI,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/numbering.typ": in-appendix, reset-chapter-counters
#import "page.typ": section-break

#let _CIRCLED-L5 = ("①", "②", "③", "④", "⑤", "⑥", "⑦", "⑧", "⑨", "⑩")

#let _is-grad-humanities(config) = {
  config.doctype in ("master", "doctor") and config.discipline-category == "humanities"
}

#let _is-bachelor-humanities(config) = {
  config.doctype == "bachelor" and config.category == "humanities"
}

#let _is-humanities(config) = {
  _is-grad-humanities(config) or _is-bachelor-humanities(config)
}

#let _format-heading-num(config, is-app, ..nums) = {
  let arr = nums.pos()
  let lvl = arr.len()
  if lvl == 0 {
    return ""
  }
  if is-app {
    if lvl == 1 {
      APPENDIX-PREFIX + std.numbering("A", arr.at(0))
    } else {
      std.numbering("A", arr.at(0)) + "." + arr.slice(1).map(str).join(".")
    }
  } else if _is-humanities(config) {
    // Unified 2023 Spec (Grad G1 & Undergrad 2023 §5.2): 第一章 / 第一节 / 一、 / （一） / 1.
    if lvl == 1 {
      "第" + std.numbering("一", arr.at(0)) + "章"
    } else if lvl == 2 {
      "第" + std.numbering("一", arr.at(1)) + "节"
    } else if lvl == 3 {
      std.numbering("一", arr.at(2)) + "、"
    } else if lvl == 4 {
      "（" + std.numbering("一", arr.at(3)) + "）"
    } else {
      str(arr.at(4)) + "."
    }
  } else {
    // Science / General (Grad G1 & Undergrad 2023 §5.2): 1 / 1.1 / 1.1.1 / (1) / ①
    if lvl <= 3 {
      arr.map(str).join(".")
    } else if lvl == 4 {
      "(" + str(arr.at(3)) + ")"
    } else {
      let n = arr.at(4)
      if n >= 1 and n <= _CIRCLED-L5.len() {
        _CIRCLED-L5.at(n - 1)
      } else {
        "[" + str(n) + "]"
      }
    }
  }
}

#let _heading-gap(config, is-app, level) = {
  if not is-app and _is-humanities(config) and level in (3, 4, 5) {
    ""
  } else {
    " "
  }
}

#let make-heading-numbering(config) = {
  (..nums) => context {
    _format-heading-num(config, in-appendix.get(), ..nums)
  }
}

#let make-appendix-heading-numbering() = {
  (..nums) => {
    let arr = nums.pos()
    let lvl = arr.len()
    if lvl == 0 {
      ""
    } else if lvl == 1 {
      APPENDIX-PREFIX + std.numbering("A", arr.at(0))
    } else {
      std.numbering("A", arr.at(0)) + "." + arr.slice(1).map(str).join(".")
    }
  }
}

#let apply-heading-style(config, body) = {
  let is-hum = _is-humanities(config)
  let grad-hum = _is-grad-humanities(config)
  let h-numbering = make-heading-numbering(config)

  set heading(numbering: h-numbering, outlined: true, supplement: none)
  show heading.where(level: 1): set heading(supplement: none)
  show heading.where(level: 2): set heading(supplement: none)
  show heading.where(level: 3): set heading(supplement: none)
  show heading.where(level: 4): set heading(outlined: false, supplement: none)
  show heading.where(level: 5): set heading(outlined: false, supplement: none)

  show heading: it => {
    set text(
      font: config.fonts.heiti,
      weight: "bold",
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      first-line-indent: 0pt,
      justify: false,
    )

    if it.level == 1 {
      if it.numbering != none {
        section-break(config.twoside)
        reset-chapter-counters()
      }
      context {
        let is-app = in-appendix.get()
        let num-text = if it.numbering != none {
          let nums = counter(heading).at(it.location())
          _format-heading-num(config, is-app, ..nums) + _heading-gap(config, is-app, 1)
        } else {
          ""
        }
        set text(size: FS-SANHAO)
        set align(center)
        block(
          width: 100%,
          above: 1.0em,
          below: 1.0em,
          sticky: true,
          [#num-text#it.body],
        )
      }
    } else if it.level == 2 {
      context {
        let is-app = in-appendix.get()
        let num-text = if it.numbering != none {
          let nums = counter(heading).at(it.location())
          _format-heading-num(config, is-app, ..nums) + _heading-gap(config, is-app, 2)
        } else {
          ""
        }
        set text(size: FS-XIAOSAN)
        set align(if is-hum and not is-app { center } else { left })
        block(
          width: 100%,
          above: 1.0em,
          below: 0.75em,
          sticky: true,
          [#num-text#it.body],
        )
      }
    } else if it.level == 3 {
      context {
        let is-app = in-appendix.get()
        let num-text = if it.numbering != none {
          let nums = counter(heading).at(it.location())
          _format-heading-num(config, is-app, ..nums) + _heading-gap(config, is-app, 3)
        } else {
          ""
        }
        set text(size: FS-SIHAO)
        set align(left)
        let left-pad = if is-hum and not is-app { 2em } else { 0pt }
        block(
          width: 100%,
          inset: (left: left-pad),
          above: 0.75em,
          below: 0.5em,
          sticky: true,
          [#num-text#it.body],
        )
      }
    } else if it.level == 4 {
      context {
        let is-app = in-appendix.get()
        let num-text = if it.numbering != none {
          let nums = counter(heading).at(it.location())
          _format-heading-num(config, is-app, ..nums) + _heading-gap(config, is-app, 4)
        } else {
          ""
        }
        // Grad humanities L4 (G1 XML): 黑体小四号; Undergrad 2023 §5.2 (both science & humanities): 宋体小四号左缩进2字符
        let is-grad-hum-l4 = grad-hum and not is-app
        set text(
          font: if is-grad-hum-l4 { config.fonts.heiti } else { config.fonts.songti },
          size: FS-XIAOSI,
          weight: if is-grad-hum-l4 { "bold" } else { "regular" },
        )
        set align(left)
        let left-pad = if not is-app { 2em } else { 0pt }
        block(
          width: 100%,
          inset: (left: left-pad),
          above: 0.5em,
          below: 0.4em,
          sticky: true,
          [#num-text#it.body],
        )
      }
    } else if it.level == 5 {
      context {
        let is-app = in-appendix.get()
        let num-text = if it.numbering != none {
          let nums = counter(heading).at(it.location())
          _format-heading-num(config, is-app, ..nums) + _heading-gap(config, is-app, 5)
        } else {
          ""
        }
        set text(
          font: config.fonts.songti,
          size: FS-XIAOSI,
          weight: "regular",
        )
        set align(left)
        let left-pad = if not is-app { 2em } else { 0pt }
        block(
          width: 100%,
          inset: (left: left-pad),
          above: 0.4em,
          below: 0.3em,
          sticky: true,
          [#num-text#it.body],
        )
      }
    } else {
      it
    }
  }

  body
}
