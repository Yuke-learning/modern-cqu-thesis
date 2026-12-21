// Chapter-Based Dot-Notation Numbering & Appendix A.1 Support

#let in-appendix = state("cqu-in-appendix", false)
#let appendix-started = state("cqu-appendix-started", false)

#let _chapter-prefix-str() = {
  let ch = counter(heading).get().first()
  if ch <= 0 {
    ""
  } else if in-appendix.get() {
    std.numbering("A", ch)
  } else {
    str(ch)
  }
}

#let _dot-str(num) = {
  let prefix = _chapter-prefix-str()
  if prefix == "" {
    str(num)
  } else {
    prefix + "." + str(num)
  }
}

#let chapter-prefix() = context {
  _chapter-prefix-str()
}

#let dot-numbering(num) = context {
  _dot-str(num)
}

#let figure-numbering(num) = context {
  _dot-str(num)
}

#let table-numbering(num) = context {
  _dot-str(num)
}

#let equation-numbering(num) = context {
  "(" + _dot-str(num) + ")"
}

#let reset-chapter-counters() = {
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: raw)).update(0)
  counter(math.equation).update(0)
}

#let enter-appendix() = {
  in-appendix.update(true)
  context {
    if not appendix-started.get() {
      counter(heading).update(0)
      reset-chapter-counters()
    }
  }
  appendix-started.update(true)
}

#let exit-appendix() = {
  in-appendix.update(false)
}
