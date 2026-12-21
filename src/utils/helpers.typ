// General Formatting, Keyword Joining, String & Anonymization Helpers

#let cqu-anonymous = state("cqu-anonymous", false)

#let is-nonempty(val) = {
  if val == none {
    false
  } else if type(val) == str {
    val.trim() != ""
  } else if type(val) == array {
    val.len() > 0
  } else if type(val) == dictionary {
    val.len() > 0
  } else if type(val) == content {
    val != []
  } else {
    true
  }
}

#let to-plain-text(val) = {
  if val == none {
    ""
  } else if type(val) == str {
    val
  } else if type(val) in (int, float) {
    str(val)
  } else if type(val) == content {
    if val.func() == [ ].func() {
      " "
    } else if val.has("text") {
      val.text
    } else if val.has("children") {
      val.children.map(to-plain-text).join("")
    } else if val.has("body") {
      to-plain-text(val.body)
    } else {
      ""
    }
  } else {
    str(val)
  }
}

// Inline/block PII redaction helper usable inside `achievements` or user text
#let anonymize(body, replacement: [#"***"]) = context {
  if cqu-anonymous.get() {
    replacement
  } else {
    body
  }
}

#let anonymize-text(val, anonymous, replacement: "***") = {
  if anonymous {
    replacement
  } else {
    val
  }
}

// Format single or multiple names (str or array) cleanly
#let format-authors(val, sep: "、", anonymous: false, replacement: "***") = {
  if anonymous {
    return replacement
  }
  if val == none {
    ""
  } else if type(val) == array {
    val.filter(x => is-nonempty(x)).join(sep)
  } else {
    str(val)
  }
}

#let _strip-trailing-punct(s) = {
  let out = s.trim()
  let puncts = (".", "。", ";", "；", ",", "，")
  while out.len() > 0 {
    let last = out.clusters().last()
    if last in puncts {
      out = out.clusters().slice(0, -1).join("")
      out = out.trim()
    } else {
      break
    }
  }
  out
}

// Join keywords by `；` (ZH) or `; ` (EN) with no trailing punctuation
#let format-keywords(keywords, sep: "；") = {
  if keywords == none or keywords.len() == 0 {
    return []
  }
  let cleaned = ()
  for kw in keywords {
    if type(kw) == str {
      let s = _strip-trailing-punct(kw)
      if s != "" {
        cleaned.push([#s])
      }
    } else if is-nonempty(kw) {
      cleaned.push(kw)
    }
  }
  if cleaned.len() == 0 {
    []
  } else {
    cleaned.join([#sep])
  }
}

#let extract-year(date-str) = {
  if date-str == none {
    return ""
  }
  let s = str(date-str).trim()
  let m = s.match(regex("(\\d{4})"))
  if m != none {
    m.captures.first()
  } else {
    ""
  }
}

#let format-date-zh(val) = {
  if val == none { "" } else { str(val).trim() }
}

#let format-date-en(val) = {
  if val == none { "" } else { str(val).trim() }
}
