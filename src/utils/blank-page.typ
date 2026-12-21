// Blank-Page Detection & Header/Footer Suppression for Two-Sided Printing
// Wraps pagebreaks with <ep-start> / <ep-end> metadata markers so page headers
// and footers can suppress themselves on auto-inserted blank even pages.

#let ep-start-marker() = metadata(none)
#let ep-end-marker() = metadata(none)

#let smart-pagebreak(weak: true, to: none) = {
  if to == none {
    pagebreak(weak: weak)
  } else {
    [#metadata(none) <ep-start>]
    pagebreak(weak: weak, to: to)
    [#metadata(none) <ep-end>]
  }
}

// Returns true when the current page is an auto-inserted blank page between
// paired <ep-start> and <ep-end> markers. Must be called inside `context`.
#let is-page-empty() = {
  let cur = here().page()
  let starts = query(<ep-start>)
  let ends = query(<ep-end>)
  let count = calc.min(starts.len(), ends.len())

  for i in range(count) {
    let s-loc = starts.at(i).location()
    let e-loc = ends.at(i).location()
    let s-page = s-loc.page()
    let e-page = e-loc.page()

    if s-page < cur and cur < e-page {
      return true
    }
    // Edge case: <ep-start> landed at the very top of an otherwise empty page
    // immediately before `pagebreak(to: "odd")` jumped to the next page.
    if s-page == cur and e-page > cur and s-loc.position().y <= 32mm {
      return true
    }
  }
  false
}
