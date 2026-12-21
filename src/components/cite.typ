// Inline Citation Helper (avoids superscript formatting in gb-7714-2015-numeric)

#let inline-cite(key, supplement: none) = {
  show super: it => it.body
  cite(key, form: "normal", supplement: supplement)
}
