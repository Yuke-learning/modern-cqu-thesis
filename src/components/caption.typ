// Bilingual Figure/Table Caption Helper & LOF/LOT Context Mode State
#import "../config/constants.typ": FS-WUHAO, LEADING-20PT, LINE-BOTTOM-EDGE, LINE-TOP-EDGE
#import "../utils/helpers.typ": is-nonempty

// Context mode: "body" (in-text figure/table), "zh" (Chinese LOF/LOT), "en" (English LOF/LOT)
#let caption-mode = state("cqu-caption-mode", "body")
#let cqu-bilingual-caption = state("cqu-bilingual-caption", false)
#let cqu-caption-fonts = state("cqu-caption-fonts", none)

#let set-bilingual-caption-enabled(enabled, fonts: none) = {
  cqu-bilingual-caption.update(enabled)
  if fonts != none {
    cqu-caption-fonts.update(fonts)
  }
}

#let with-caption-mode(mode, body) = {
  caption-mode.update(mode)
  body
  caption-mode.update("body")
}

// Usage: bilingual-caption(zh, en) or bilingual-caption(zh) or bilingual-caption(zh, en: ...)
#let bilingual-caption(zh, ..args) = {
  let en = if args.pos().len() > 0 {
    args.pos().first()
  } else {
    args.named().at("en", default: none)
  }

  context {
    let mode = caption-mode.get()
    let has-en = is-nonempty(en)
    if mode == "zh" {
      [#zh]
    } else if mode == "en" {
      if has-en { [#en] } else { [#zh] }
    } else {
      let enabled = cqu-bilingual-caption.get()
      let fonts = cqu-caption-fonts.get()
      if enabled and has-en {
        if fonts != none {
          text(
            font: fonts.songti,
            size: FS-WUHAO,
            top-edge: LINE-TOP-EDGE,
            bottom-edge: LINE-BOTTOM-EDGE,
          )[#zh]
          linebreak()
          text(
            font: fonts.serif,
            size: FS-WUHAO,
            top-edge: LINE-TOP-EDGE,
            bottom-edge: LINE-BOTTOM-EDGE,
          )[#en]
        } else {
          [#zh \ #en]
        }
      } else {
        if fonts != none {
          text(
            font: fonts.songti,
            size: FS-WUHAO,
            top-edge: LINE-TOP-EDGE,
            bottom-edge: LINE-BOTTOM-EDGE,
          )[#zh]
        } else {
          [#zh]
        }
      }
    }
  }
}
