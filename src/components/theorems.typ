// Chapter-Based Dot-Numbered Theorem Environments & Proof Block
#import "../config/constants.typ": BODY-INDENT, LEADING-20PT
#import "../utils/numbering.typ": in-appendix

#let _thm-env(kind, label-zh, body, title: none) = {
  block(
    width: 100%,
    above: LEADING-20PT,
    below: LEADING-20PT,
    {
      set par(
        leading: LEADING-20PT,
        spacing: LEADING-20PT,
        first-line-indent: (amount: BODY-INDENT, all: true),
        justify: true,
      )
      [#metadata((kind: kind)) <cqu-thm-marker>#context {
        let cur-loc = here()
        let cur-ch = counter(heading).at(cur-loc).first()
        let cur-app = in-appendix.at(cur-loc)
        let prev = query(selector(<cqu-thm-marker>).before(cur-loc, inclusive: true)).filter(m => {
          m.value.kind == kind and counter(heading).at(m.location()).first() == cur-ch and in-appendix.at(m.location()) == cur-app
        })
        let idx = prev.len()
        let prefix = if cur-ch <= 0 {
          ""
        } else if cur-app {
          std.numbering("A", cur-ch)
        } else {
          str(cur-ch)
        }
        let num-str = if prefix == "" { str(idx) } else { prefix + "." + str(idx) }
        let head = if title != none {
          [#label-zh #num-str（#title）]
        } else {
          [#label-zh #num-str]
        }
        strong(head)
        h(0.5em)
      }#body]
    },
  )
}

#let theorem(body, title: none) = _thm-env("theorem", "定理", body, title: title)
#let definition(body, title: none) = _thm-env("definition", "定义", body, title: title)
#let lemma(body, title: none) = _thm-env("lemma", "引理", body, title: title)
#let proposition(body, title: none) = _thm-env("proposition", "命题", body, title: title)
#let corollary(body, title: none) = _thm-env("corollary", "推论", body, title: title)
#let example(body, title: none) = _thm-env("example", "例", body, title: title)
#let remark(body, title: none) = _thm-env("remark", "注", body, title: title)

#let proof(body, title: "证明") = {
  block(
    width: 100%,
    above: LEADING-20PT,
    below: LEADING-20PT,
    {
      set par(
        leading: LEADING-20PT,
        spacing: LEADING-20PT,
        first-line-indent: (amount: BODY-INDENT, all: true),
        justify: true,
      )
      [#strong(title)#h(0.5em)#body#h(1fr)#sym.square.stroked]
    },
  )
}
