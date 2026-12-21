// 3-Tier Font Presets, Fallback Tuples, Custom Merge & Fake-Bold Policy

#let FONT-SETS = (
  windows: (
    songti: ("Times New Roman", "SimSun"),
    heiti: ("Times New Roman", "SimHei"),
    kaiti: ("Times New Roman", "KaiTi"),
    fangsong: ("Times New Roman", "FangSong"),
    serif: ("Times New Roman", "SimSun"),
    sans: ("Times New Roman", "SimHei"),
    mono: ("Consolas", "SimSun"),
    math: ("New Computer Modern Math", "Times New Roman", "SimSun"),
  ),
  mac: (
    songti: ("Times New Roman", "Songti SC"),
    heiti: ("Times New Roman", "Heiti SC"),
    kaiti: ("Times New Roman", "Kaiti SC"),
    fangsong: ("Times New Roman", "STFangsong"),
    serif: ("Times New Roman", "Songti SC"),
    sans: ("Times New Roman", "Heiti SC"),
    mono: ("Menlo", "Songti SC"),
    math: ("New Computer Modern Math", "Times New Roman", "Songti SC"),
  ),
  linux: (
    songti: ("Liberation Serif", "Noto Serif CJK SC"),
    heiti: ("Liberation Sans", "Noto Sans CJK SC"),
    kaiti: ("Liberation Serif", "LXGW WenKai"),
    fangsong: ("Liberation Serif", "FandolFang R"),
    serif: ("Liberation Serif", "Noto Serif CJK SC"),
    sans: ("Liberation Sans", "Noto Sans CJK SC"),
    mono: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"),
    math: ("New Computer Modern Math", "Liberation Serif", "Noto Serif CJK SC"),
  ),
  fandol: (
    songti: ("TeX Gyre Termes", "FandolSong"),
    heiti: ("TeX Gyre Heros", "FandolHei"),
    kaiti: ("TeX Gyre Termes", "FandolKai"),
    fangsong: ("TeX Gyre Termes", "FandolFang R"),
    serif: ("TeX Gyre Termes", "FandolSong"),
    sans: ("TeX Gyre Heros", "FandolHei"),
    mono: ("TeX Gyre Cursor", "DejaVu Sans Mono", "FandolSong"),
    math: ("New Computer Modern Math", "TeX Gyre Termes", "FandolSong"),
  ),
  // Universal 3-tier merged fallback: Windows -> macOS -> Linux -> Fandol
  "auto": (
    songti: (
      "Times New Roman",
      "Liberation Serif",
      "TeX Gyre Termes",
      "SimSun",
      "Songti SC",
      "Noto Serif CJK SC",
      "FandolSong",
    ),
    heiti: (
      "Times New Roman",
      "Liberation Sans",
      "TeX Gyre Heros",
      "SimHei",
      "Heiti SC",
      "Noto Sans CJK SC",
      "FandolHei",
    ),
    kaiti: (
      "Times New Roman",
      "Liberation Serif",
      "TeX Gyre Termes",
      "KaiTi",
      "Kaiti SC",
      "LXGW WenKai",
      "FandolKai",
    ),
    fangsong: (
      "Times New Roman",
      "Liberation Serif",
      "TeX Gyre Termes",
      "FangSong",
      "STFangsong",
      "FandolFang R",
    ),
    serif: (
      "Times New Roman",
      "Liberation Serif",
      "TeX Gyre Termes",
      "SimSun",
      "Songti SC",
      "Noto Serif CJK SC",
      "FandolSong",
    ),
    sans: (
      "Times New Roman",
      "Liberation Sans",
      "TeX Gyre Heros",
      "SimHei",
      "Heiti SC",
      "Noto Sans CJK SC",
      "FandolHei",
    ),
    mono: (
      "Consolas",
      "Menlo",
      "DejaVu Sans Mono",
      "TeX Gyre Cursor",
      "SimSun",
      "Songti SC",
      "Noto Sans Mono CJK SC",
      "FandolSong",
    ),
    math: (
      "New Computer Modern Math",
      "Times New Roman",
      "Liberation Serif",
      "TeX Gyre Termes",
      "SimSun",
      "Songti SC",
      "Noto Serif CJK SC",
      "FandolSong",
    ),
  ),
)

#let _normalize-font-entry(val) = {
  if type(val) == str {
    (val,)
  } else {
    tuple(..val)
  }
}

#let resolve-fonts(font-set, fonts: (:)) = {
  let base = if font-set == "custom" {
    FONT-SETS.at("auto")
  } else {
    FONT-SETS.at(font-set)
  }

  let resolved = (
    songti: base.songti,
    heiti: base.heiti,
    kaiti: base.kaiti,
    fangsong: base.fangsong,
    serif: base.serif,
    sans: base.sans,
    mono: base.mono,
    math: base.math,
  )

  for (k, v) in fonts.pairs() {
    resolved.insert(k, _normalize-font-entry(v))
  }

  // Keep serif/sans aligned with songti/heiti if user only overrode songti/heiti
  if "songti" in fonts and not ("serif" in fonts) {
    resolved.insert("serif", resolved.songti)
  }
  if "heiti" in fonts and not ("sans" in fonts) {
    resolved.insert("sans", resolved.heiti)
  }

  resolved
}

// Decide whether @preview/cuti:0.4.0 show-cn-fakebold should be enabled.
// Preserves native Bold weights on Fandol and Linux (Noto Serif/Sans CJK SC).
#let should-fakebold(fakebold, font-set) = {
  if type(fakebold) == bool {
    fakebold
  } else {
    font-set in ("windows", "mac", "auto", "custom")
  }
}
