// Bilingual Parameter & Metadata Validators
#import "constants.typ": (
  BIB-STYLES,
  DATASET-KEYS,
  DECLARATION-TYPES,
  DISCIPLINE-CATEGORIES,
  DOCTYPES,
  FONT-KEYS,
  FONT-SET-NAMES,
  INFO-KEYS,
  SCHOOL-CODE,
  SECRET-LEVELS,
)
#import "fonts.typ": resolve-fonts, should-fakebold
#import "../utils/helpers.typ": is-nonempty

#let _err(zh, en) = {
  "[modern-cqu-thesis 参数错误 / Parameter Error] " + zh + " / " + en
}

#let _assert-type(val, expected, name) = {
  let ok = if type(expected) == array {
    type(val) in expected
  } else {
    type(val) == expected
  }
  let exp-str = if type(expected) == array { expected.map(repr).join(" | ") } else { repr(expected) }
  assert(
    ok,
    message: _err(
      "参数 `" + name + "` 类型无效，期望 `" + exp-str + "`，实际为 `" + repr(type(val)) + "`",
      "Invalid type for `" + name + "`, expected `" + exp-str + "`, got `" + repr(type(val)) + "`",
    ),
  )
}

#let _assert-nonempty-str-or-content(val, name) = {
  assert(
    type(val) in (str, content) and is-nonempty(val),
    message: _err(
      "缺少或为空的必填字段 `info." + name + "`",
      "Missing or empty required field `info." + name + "`",
    ),
  )
}

#let _assert-nonempty-str(val, name) = {
  assert(
    type(val) == str and val.trim() != "",
    message: _err(
      "缺少或为空的必填文本字段 `info." + name + "`",
      "Missing or empty required string field `info." + name + "`",
    ),
  )
}

#let _assert-str-or-array(val, name, required: false) = {
  if val == none {
    assert(
      not required,
      message: _err(
        "缺少必填字段 `info." + name + "`",
        "Missing required field `info." + name + "`",
      ),
    )
    return
  }
  assert(
    type(val) in (str, array),
    message: _err(
      "字段 `info." + name + "` 必须为字符串或字符串数组",
      "Field `info." + name + "` must be a string or an array of strings",
    ),
  )
  if type(val) == str {
    if required {
      assert(
        val.trim() != "",
        message: _err(
          "必填字段 `info." + name + "` 不能为空",
          "Required field `info." + name + "` cannot be empty",
        ),
      )
    }
  } else {
    if required {
      assert(
        val.len() > 0,
        message: _err(
          "必填字段 `info." + name + "` 数组不能为空",
          "Required array field `info." + name + "` cannot be empty",
        ),
      )
    }
    for item in val {
      assert(
        type(item) == str and (not required or item.trim() != ""),
        message: _err(
          "字段 `info." + name + "` 数组元素必须为非空字符串",
          "Elements of `info." + name + "` must be non-empty strings",
        ),
      )
    }
  }
}

#let _validate-fonts(fonts) = {
  _assert-type(fonts, dictionary, "fonts")
  for (k, v) in fonts.pairs() {
    assert(
      k in FONT-KEYS,
      message: _err(
        "`fonts` 包含未知键 `" + k + "`，允许键为: " + FONT-KEYS.join(", "),
        "Unknown key `" + k + "` in `fonts`, allowed keys: " + FONT-KEYS.join(", "),
      ),
    )
    assert(
      type(v) in (str, array),
      message: _err(
        "`fonts." + k + "` 必须为字体名称字符串或字符串数组",
        "`fonts." + k + "` must be a font name string or an array of strings",
      ),
    )
    if type(v) == str {
      assert(
        v.trim() != "",
        message: _err(
          "`fonts." + k + "` 不能为空字符串",
          "`fonts." + k + "` cannot be an empty string",
        ),
      )
    } else {
      assert(
        v.len() > 0,
        message: _err(
          "`fonts." + k + "` 数组不能为空",
          "`fonts." + k + "` array cannot be empty",
        ),
      )
      for item in v {
        assert(
          type(item) == str and item.trim() != "",
          message: _err(
            "`fonts." + k + "` 数组元素必须为非空字符串",
            "All elements in `fonts." + k + "` must be non-empty strings",
          ),
        )
      }
    }
  }
}

#let _validate-dataset(dataset) = {
  if dataset == none or type(dataset) == content {
    return dataset
  }
  assert(
    type(dataset) == dictionary,
    message: _err(
      "参数 `dataset` 必须为 `none`、字典或内容块",
      "Parameter `dataset` must be `none`, a dictionary, or content",
    ),
  )
  for (k, _) in dataset.pairs() {
    assert(
      k in DATASET-KEYS,
      message: _err(
        "`dataset` 包含未知键 `" + k + "`，允许键为: " + DATASET-KEYS.join(", "),
        "Unknown key `" + k + "` in `dataset`, allowed keys: " + DATASET-KEYS.join(", "),
      ),
    )
  }
  dataset
}

#let _validate-info(info, doctype, anonymous) = {
  _assert-type(info, dictionary, "info")

  for (k, _) in info.pairs() {
    assert(
      k in INFO-KEYS,
      message: _err(
        "`info` 包含未知键 `" + k + "`，请检查拼写；允许键为: " + INFO-KEYS.join(", "),
        "Unknown key `" + k + "` in `info`, please check spelling; allowed keys: " + INFO-KEYS.join(", "),
      ),
    )
  }

  let normalized = (
    title: info.at("title", default: none),
    subtitle: info.at("subtitle", default: none),
    title-en: info.at("title-en", default: ""),
    subtitle-en: info.at("subtitle-en", default: none),
    author: info.at("author", default: ""),
    author-en: info.at("author-en", default: ""),
    student-id: info.at("student-id", default: ""),
    supervisor: info.at("supervisor", default: ""),
    supervisor-en: info.at("supervisor-en", default: ""),
    assistant-supervisor: info.at("assistant-supervisor", default: none),
    assistant-supervisor-en: info.at("assistant-supervisor-en", default: none),
    external-supervisor: info.at("external-supervisor", default: none),
    external-supervisor-en: info.at("external-supervisor-en", default: none),
    college: info.at("college", default: ""),
    college-en: info.at("college-en", default: ""),
    major: info.at("major", default: ""),
    major-en: info.at("major-en", default: ""),
    discipline-class: info.at("discipline-class", default: ""),
    discipline-en: info.at("discipline-en", default: ""),
    research-field: info.at("research-field", default: ""),
    research-field-en: info.at("research-field-en", default: ""),
    chair: info.at("chair", default: ""),
    date: info.at("date", default: ""),
    date-en: info.at("date-en", default: ""),
    clc: info.at("clc", default: ""),
    udc: info.at("udc", default: ""),
    school-code: info.at("school-code", default: SCHOOL-CODE),
    secret-level: info.at("secret-level", default: "公开"),
    secret-years: info.at("secret-years", default: none),
    equivalent-education: info.at("equivalent-education", default: false),
    declaration-type: info.at("declaration-type", default: "public"),
    declaration-scan: info.at("declaration-scan", default: none),
  )

  // Required fields
  _assert-nonempty-str-or-content(normalized.title, "title")

  if not anonymous {
    _assert-nonempty-str(normalized.author, "author")
    _assert-str-or-array(normalized.supervisor, "supervisor", required: true)
    if doctype == "bachelor" {
      _assert-nonempty-str(normalized.student-id, "student-id")
    }
  } else {
    if normalized.author != "" {
      _assert-type(normalized.author, str, "info.author")
    }
    if normalized.supervisor != "" {
      _assert-str-or-array(normalized.supervisor, "supervisor", required: false)
    }
  }

  // Optional field types & enums
  for key in (
    "author-en",
    "student-id",
    "college",
    "college-en",
    "major",
    "major-en",
    "discipline-class",
    "discipline-en",
    "research-field",
    "research-field-en",
    "chair",
    "date",
    "date-en",
    "clc",
    "udc",
    "school-code",
  ) {
    _assert-type(normalized.at(key), str, "info." + key)
  }

  assert(
    type(normalized.title-en) in (str, content),
    message: _err(
      "`info.title-en` 必须为字符串或内容",
      "`info.title-en` must be a string or content",
    ),
  )

  for key in ("subtitle", "subtitle-en") {
    let v = normalized.at(key)
    assert(
      v == none or type(v) in (str, content),
      message: _err(
        "`info." + key + "` 必须为 `none`、字符串或内容",
        "`info." + key + "` must be `none`, a string, or content",
      ),
    )
  }

  _assert-str-or-array(normalized.supervisor-en, "supervisor-en", required: false)
  _assert-str-or-array(normalized.assistant-supervisor, "assistant-supervisor", required: false)
  _assert-str-or-array(normalized.assistant-supervisor-en, "assistant-supervisor-en", required: false)

  for key in ("external-supervisor", "external-supervisor-en") {
    let v = normalized.at(key)
    assert(
      v == none or type(v) == str,
      message: _err(
        "`info." + key + "` 必须为 `none` 或字符串",
        "`info." + key + "` must be `none` or a string",
      ),
    )
  }

  assert(
    type(normalized.secret-level) == str and normalized.secret-level in SECRET-LEVELS,
    message: _err(
      "`info.secret-level` 无效: `" + repr(normalized.secret-level) + "`，可选值: " + SECRET-LEVELS.join(", "),
      "Invalid `info.secret-level`: `" + repr(normalized.secret-level) + "`, allowed: " + SECRET-LEVELS.join(", "),
    ),
  )

  assert(
    normalized.secret-years == none or type(normalized.secret-years) in (int, str),
    message: _err(
      "`info.secret-years` 必须为 `none`、整数或字符串",
      "`info.secret-years` must be `none`, an integer, or a string",
    ),
  )

  _assert-type(normalized.equivalent-education, bool, "info.equivalent-education")

  assert(
    type(normalized.declaration-type) == str and normalized.declaration-type in DECLARATION-TYPES,
    message: _err(
      "`info.declaration-type` 无效: `" + repr(normalized.declaration-type) + "`，可选值: " + DECLARATION-TYPES.join(", "),
      "Invalid `info.declaration-type`: `" + repr(normalized.declaration-type) + "`, allowed: " + DECLARATION-TYPES.join(", "),
    ),
  )

  assert(
    normalized.declaration-scan == none or type(normalized.declaration-scan) == content,
    message: _err(
      "`info.declaration-scan` 必须为 `none` 或内容（如 `image(...)`）",
      "`info.declaration-scan` must be `none` or content (e.g. `image(...)`)",
    ),
  )

  normalized
}

#let validate-config(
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
) = {
  // 1. doctype
  assert(
    type(doctype) == str and doctype in DOCTYPES,
    message: _err(
      "参数 `doctype` 无效: `" + repr(doctype) + "`，可选值: " + DOCTYPES.join(", "),
      "Invalid `doctype`: `" + repr(doctype) + "`, allowed: " + DOCTYPES.join(", "),
    ),
  )

  // 2. category (normalize bachelor aliases; enforce doctype domain)
  let resolved-category = if category == auto {
    if doctype == "bachelor" { "science" } else { "academic" }
  } else {
    assert(
      type(category) == str,
      message: _err(
        "参数 `category` 必须为 `auto` 或字符串",
        "Parameter `category` must be `auto` or a string",
      ),
    )
    if doctype == "bachelor" {
      let mapped = if category == "engineering" {
        "science"
      } else if category in ("liberal", "arts") {
        "humanities"
      } else {
        category
      }
      assert(
        mapped in ("science", "humanities"),
        message: _err(
          "本科生 `category` 无效: `" + category + "`，可选值: science, humanities（兼容别名 engineering, liberal, arts）",
          "Invalid `category` `" + category + "` for bachelor, allowed: science, humanities (aliases: engineering, liberal, arts)",
        ),
      )
      mapped
    } else {
      assert(
        category in ("academic", "professional"),
        message: _err(
          "研究生 `category` 无效: `" + category + "`，可选值: academic, professional",
          "Invalid `category` `" + category + "` for " + doctype + ", allowed: academic, professional",
        ),
      )
      category
    }
  }

  // 3. discipline-category
  assert(
    type(discipline-category) == str and discipline-category in DISCIPLINE-CATEGORIES,
    message: _err(
      "参数 `discipline-category` 无效: `" + repr(discipline-category) + "`，可选值: science, humanities",
      "Invalid `discipline-category`: `" + repr(discipline-category) + "`, allowed: science, humanities",
    ),
  )

  // 4. engineering
  _assert-type(engineering, bool, "engineering")
  if engineering {
    assert(
      doctype in ("master", "doctor") and resolved-category == "professional",
      message: _err(
        "`engineering: true` 仅适用于研究生专业学位（`doctype` 为 master/doctor 且 `category` 为 professional）",
        "`engineering: true` is only valid for graduate professional degrees (`doctype` in (master, doctor) and `category` == \"professional\")",
      ),
    )
  }

  // 5. booleans
  _assert-type(twoside, bool, "twoside")
  _assert-type(anonymous, bool, "anonymous")
  _assert-type(fakeitalic, bool, "fakeitalic")
  _assert-type(show-toc, bool, "show-toc")
  _assert-type(show-lof, bool, "show-lof")
  _assert-type(show-lot, bool, "show-lot")

  // 6. bilingual-caption
  assert(
    bilingual-caption == auto or type(bilingual-caption) == bool,
    message: _err(
      "参数 `bilingual-caption` 必须为 `auto` 或布尔值",
      "Parameter `bilingual-caption` must be `auto` or a boolean",
    ),
  )
  let resolved-bilingual-caption = if bilingual-caption == auto {
    doctype != "bachelor"
  } else {
    bilingual-caption
  }

  // 7. bib-style & bib-csl
  assert(
    type(bib-style) == str and bib-style in BIB-STYLES,
    message: _err(
      "参数 `bib-style` 无效: `" + repr(bib-style) + "`，可选值: " + BIB-STYLES.join(", "),
      "Invalid `bib-style`: `" + repr(bib-style) + "`, allowed: " + BIB-STYLES.join(", "),
    ),
  )
  assert(
    bib-csl == none or (type(bib-csl) == str and bib-csl.trim() != "") or (type(bib-csl) == bytes and bib-csl.len() > 0),
    message: _err(
      "参数 `bib-csl` 必须为 `none`、非空文件路径字符串或非空 `bytes` 内容",
      "Parameter `bib-csl` must be `none`, a non-empty CSL file path string, or non-empty `bytes`",
    ),
  )

  // 8. font-set & fonts & fakebold
  assert(
    type(font-set) == str and font-set in FONT-SET-NAMES,
    message: _err(
      "参数 `font-set` 无效: `" + repr(font-set) + "`，可选值: " + FONT-SET-NAMES.join(", "),
      "Invalid `font-set`: `" + repr(font-set) + "`, allowed: " + FONT-SET-NAMES.join(", "),
    ),
  )
  _validate-fonts(fonts)
  assert(
    fakebold == auto or type(fakebold) == bool,
    message: _err(
      "参数 `fakebold` 必须为 `auto` 或布尔值",
      "Parameter `fakebold` must be `auto` or a boolean",
    ),
  )
  let resolved-fonts = resolve-fonts(font-set, fonts: fonts)
  let use-fakebold = should-fakebold(fakebold, font-set)

  // 9. emblem
  assert(
    emblem == auto or emblem == none or type(emblem) == content,
    message: _err(
      "参数 `emblem` 必须为 `auto`、`none` 或内容（如 `image(...)`）",
      "Parameter `emblem` must be `auto`, `none`, or content (e.g. `image(...)`)",
    ),
  )

  // 10. header-size
  assert(
    header-size == auto or type(header-size) == length,
    message: _err(
      "参数 `header-size` 必须为 `auto` 或长度值（如 `9pt`、`10.5pt`）",
      "Parameter `header-size` must be `auto` or a length (e.g. `9pt`, `10.5pt`)",
    ),
  )
  let resolved-header-size = if header-size == auto {
    if doctype == "bachelor" { 9pt } else { 10.5pt }
  } else {
    header-size
  }

  // 11. info
  let normalized-info = _validate-info(info, doctype, anonymous)

  // 12. abstracts, keywords & optional sections
  for (name, val) in (
    ("abstract-zh", abstract-zh),
    ("abstract-en", abstract-en),
    ("appendices", appendices),
    ("achievements", achievements),
    ("acknowledgments", acknowledgments),
  ) {
    assert(
      val == none or type(val) in (content, str),
      message: _err(
        "参数 `" + name + "` 必须为 `none` 或内容",
        "Parameter `" + name + "` must be `none` or content",
      ),
    )
  }

  assert(
    bibliography == none or type(bibliography) == content,
    message: _err(
      "参数 `bibliography` 必须为 `none` 或 `bibliography(...)` 内容",
      "Parameter `bibliography` must be `none` or `bibliography(...)` content",
    ),
  )

  for (name, arr) in (("keywords-zh", keywords-zh), ("keywords-en", keywords-en)) {
    _assert-type(arr, array, name)
    for kw in arr {
      assert(
        type(kw) in (str, content),
        message: _err(
          "参数 `" + name + "` 中的关键词必须为字符串或内容",
          "Keywords in `" + name + "` must be strings or content",
        ),
      )
    }
  }

  assert(
    symbols == none or type(symbols) in (content, array),
    message: _err(
      "参数 `symbols` 必须为 `none`、内容或 `(符号, 说明)` 二元组数组",
      "Parameter `symbols` must be `none`, content, or an array of `(symbol, description)` pairs",
    ),
  )
  if type(symbols) == array {
    for item in symbols {
      assert(
        type(item) == array and item.len() == 2,
        message: _err(
          "参数 `symbols` 数组中的每一项必须为 `(符号, 说明)` 二元组",
          "Each item in `symbols` array must be a 2-element `(symbol, description)` pair",
        ),
      )
    }
  }

  assert(
    show-achievements == auto or type(show-achievements) == bool,
    message: _err(
      "参数 `show-achievements` 必须为 `auto` 或布尔值",
      "Parameter `show-achievements` must be `auto` or a boolean",
    ),
  )
  let resolved-show-achievements = if show-achievements == auto {
    not anonymous
  } else {
    show-achievements
  }

  let validated-dataset = _validate-dataset(dataset)

  (
    doctype: doctype,
    category: resolved-category,
    discipline-category: discipline-category,
    engineering: engineering,
    twoside: twoside,
    anonymous: anonymous,
    bilingual-caption: resolved-bilingual-caption,
    bib-style: bib-style,
    bib-csl: bib-csl,
    font-set: font-set,
    fonts: resolved-fonts,
    fakebold: fakebold,
    use-fakebold: use-fakebold,
    fakeitalic: fakeitalic,
    emblem: emblem,
    header-size: resolved-header-size,
    info: normalized-info,
    show-toc: show-toc,
    show-lof: show-lof,
    show-lot: show-lot,
    show-achievements: resolved-show-achievements,
    dataset: validated-dataset,
  )
}
