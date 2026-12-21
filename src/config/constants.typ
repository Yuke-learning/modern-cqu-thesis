// Chongqing University Thesis Official Constants & Geometry
// Reference: G1 (2023 Grad Format Standard), G2/G3/G4 (2023 Title Page Rules),
//            U2 (2024 Undergraduate Word Template Suite)

#let PACKAGE-NAME = "modern-cqu-thesis"
#let PACKAGE-VERSION = "0.1.0"

// Institutional Identifiers
#let SCHOOL-CODE = "10611"
#let UNIVERSITY-ZH = "重庆大学"
#let UNIVERSITY-EN = "Chongqing University"

// Page Geometry (A4: 210mm x 297mm)
#let PAGE-PAPER = "a4"
#let PAGE-WIDTH = 210mm
#let PAGE-HEIGHT = 297mm
#let MARGIN-TOP = 30mm
#let MARGIN-BOTTOM = 25mm
#let MARGIN-INSIDE = 35mm   // 25mm + 10mm binding offset
#let MARGIN-OUTSIDE = 25mm
#let MARGIN-LEFT = 35mm
#let MARGIN-RIGHT = 25mm

// Header & Footer Vertical Calibration (Typst 0.15.1)
// Header rule sits at 16mm from top edge: margin.top (30mm) - header-ascent (14mm) = 16mm
// Footer page number baseline sits at 15mm from bottom edge: margin.bottom (25mm) - footer-descent (10mm - 9pt)
#let HEADER-ASCENT = 14mm
#let FOOTER-DESCENT = 10mm - 9pt
#let HEADER-RULE-STROKE = 0.75pt
#let HEADER-RULE-INSET = 3pt

#let PAGE-MARGINS-TWOSIDE = (
  top: MARGIN-TOP,
  bottom: MARGIN-BOTTOM,
  inside: MARGIN-INSIDE,
  outside: MARGIN-OUTSIDE,
)

#let PAGE-MARGINS-ONESIDE = (
  top: MARGIN-TOP,
  bottom: MARGIN-BOTTOM,
  left: MARGIN-LEFT,
  right: MARGIN-RIGHT,
)

// Chinese Standard Font Sizes (pt)
#let FS-CHUHAO = 42pt
#let FS-XIAOCHU = 36pt
#let FS-YIHAO = 26pt
#let FS-XIAOYI = 24pt
#let FS-ERHAO = 22pt
#let FS-XIAOER = 18pt
#let FS-SANHAO = 16pt
#let FS-XIAOSAN = 15pt
#let FS-SIHAO = 14pt
#let FS-XIAOSI = 12pt
#let FS-WUHAO = 10.5pt
#let FS-XIAOWU = 9pt

#let FONT-SIZE = (
  初号: FS-CHUHAO,
  小初: FS-XIAOCHU,
  一号: FS-YIHAO,
  小一: FS-XIAOYI,
  二号: FS-ERHAO,
  小二: FS-XIAOER,
  三号: FS-SANHAO,
  小三: FS-XIAOSAN,
  四号: FS-SIHAO,
  小四: FS-XIAOSI,
  五号: FS-WUHAO,
  小五: FS-XIAOWU,
)

// Line-box normalization & exact 20pt baseline-to-baseline spacing
#let LINE-TOP-EDGE = 0.88em
#let LINE-BOTTOM-EDGE = -0.12em
#let LEADING-20PT = 20pt - 1em
#let BODY-INDENT = 2em

// Emblem asset helper (path resolves relative to this file)
#let EMBLEM-WIDTH = 35mm
#let default-emblem(width: EMBLEM-WIDTH) = image("../../assets/cqu-emblem.png", width: width)

// Allowed parameter enumerations
#let DOCTYPES = ("bachelor", "master", "doctor")
#let BACHELOR-CATEGORIES = ("science", "humanities")
#let GRAD-CATEGORIES = ("academic", "professional")
#let DISCIPLINE-CATEGORIES = ("science", "humanities")
#let SECRET-LEVELS = ("公开", "内部", "秘密", "机密")
#let DECLARATION-TYPES = ("public", "delayed", "secret")
#let FONT-SET-NAMES = ("auto", "windows", "mac", "linux", "fandol", "custom")

#let BIB-STYLES = ("numeric", "author-date", "note")
#let BIB-STYLE-MAP = (
  numeric: "gb-7714-2015-numeric",
  author-date: "gb-7714-2015-author-date",
  note: "gb-7714-2015-note",
)

// Allowed dictionary keys for strict typo detection
#let FONT-KEYS = ("songti", "heiti", "kaiti", "fangsong", "serif", "sans", "mono", "math")

#let INFO-KEYS = (
  "title",
  "subtitle",
  "title-en",
  "subtitle-en",
  "author",
  "author-en",
  "student-id",
  "supervisor",
  "supervisor-en",
  "assistant-supervisor",
  "assistant-supervisor-en",
  "external-supervisor",
  "external-supervisor-en",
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
  "secret-level",
  "secret-years",
  "equivalent-education",
  "declaration-type",
  "declaration-scan",
)

// 24 Appendix 4 keys (23 numbered items + 1 electronic format item)
#let DATASET-KEYS = (
  "keywords",
  "secret-level",
  "clc",
  "degree-grantor",
  "degree-grantor-code",
  "degree-category",
  "degree-level",
  "title",
  "subtitle",
  "language",
  "author",
  "student-id",
  "training-unit",
  "training-unit-code",
  "major",
  "research-field",
  "study-years",
  "degree-year",
  "submit-date",
  "total-pages",
  "supervisor",
  "supervisor-title",
  "chair",
  "electronic-format",
)

// Official Chinese & English Headings / Cover Labels
#let THESIS-NAME-ZH = (
  bachelor: "重庆大学本科学生毕业论文（设计）",
  master: "重庆大学硕士学位论文",
  doctor: "重庆大学博士学位论文",
)

#let THESIS-NAME-EN-BACHELOR = "Undergraduate Thesis (Design) of Chongqing University"

#let DEGREE-CATEGORY-LABEL = (
  academic: "（学术学位）",
  professional: "（专业学位）",
)

#let DEGREE-CATEGORY-NAME = (
  academic: "学术学位",
  professional: "专业学位",
)

#let DEGREE-LEVEL-NAME = (
  bachelor: "学士",
  master: "硕士",
  doctor: "博士",
)

// Section Titles
#let ABSTRACT-TITLE-ZH-BACHELOR = "摘  要"
#let ABSTRACT-TITLE-EN-BACHELOR = "ABSTRACT"
#let ABSTRACT-TITLE-ZH-GRAD = "摘    要"
#let ABSTRACT-TITLE-EN-GRAD = "Abstract"

#let TOC-TITLE-BACHELOR = "目  录"
#let TOC-TITLE-GRAD = "目    录"
#let LOF-TITLE-ZH = "插图清单"
#let LOF-TITLE-EN = "List of Figures"
#let LOT-TITLE-ZH = "附表清单"
#let LOT-TITLE-EN = "List of Tables"
#let SYMBOLS-TITLE = "主要符号及缩略词对照表"
#let BIB-TITLE = "参考文献"
#let APPENDIX-PREFIX = "附录"
#let ACHIEVEMENTS-TITLE = "攻读学位期间取得的创新成果"
#let DATASET-TITLE = "学位论文数据集"
#let ACKNOWLEDGMENTS-TITLE = "致    谢"
#let ACKNOWLEDGMENTS-TITLE-BACHELOR = "致  谢"

// Verbatim 2024 Undergraduate Declaration Strings (from 2024-04-15 official .doc)
#let BACHELOR-DECL-TOC-TITLE = "原创性声明和使用授权书"
#let BACHELOR-DECL-ORIGINALITY-TITLE = "原创性声明"
#let BACHELOR-DECL-ORIGINALITY-PREFIX = "郑重声明：所呈交的论文（设计）《"
#let BACHELOR-DECL-ORIGINALITY-SUFFIX = "》，是本人在导师的指导下，独立进行研究取得的成果。除论文（设计）中已经标注引用的内容外，本论文（设计）不包含其他人或集体已经发表或撰写过的作品成果。对本文的研究做出贡献的个人和集体，均已在文中以明确方式标明。本人完全意识到本声明的法律后果，并承诺因本声明而产生的法律结果由本人承担。"
#let BACHELOR-DECL-COPYRIGHT-TITLE = "版权使用授权书"
#let BACHELOR-DECL-COPYRIGHT-BODY = "本论文（设计）作者完全了解学校有关保留、使用论文（设计）的规定，同意学校保留并向国家有关部门或机构送交论文（设计）复印件和电子版，允许论文（设计）被查阅和借阅。本人授权重庆大学将本论文（设计）的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制方式保存和汇编本论文（设计）。"
#let BACHELOR-DECL-CONFIDENTIAL-LINE-1 = "保  密 □  在    年解密后适用本授权书"
#let BACHELOR-DECL-CONFIDENTIAL-LINE-2 = "不保密 □"
#let BACHELOR-DECL-SIG-AUTHOR = "论文（设计）作者签名："
#let BACHELOR-DECL-SIG-SUPERVISOR = "指导教师签名："
#let BACHELOR-DECL-DATE-LINE = "日    期：        年    月    日"

// Verbatim 2023 Graduate MIS Declaration Strings (from official 2023 MIS .doc originals)
#let GRAD-DECL-ORIGINALITY-TITLE = "学 位 论 文 独 创 性 声 明"
#let GRAD-DECL-ORIGINALITY-PREFIX = "本人声明所呈交的"
#let GRAD-DECL-ORIGINALITY-SUFFIX = "是我个人在导师指导下进行的研究工作及取得的研究成果。尽我所知，除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或撰写过的研究成果。与我一同工作的同志对本研究所做的任何贡献均已在论文中作了明确的说明并表示了谢意。"
#let GRAD-DECL-COPYRIGHT-TITLE = "学 位 论 文 使 用 授 权 书"
#let GRAD-DECL-COPYRIGHT-BODY-PUBLIC = "本学位论文作者完全了解重庆大学有关保留、使用学位论文的规定。学校有权按有关规定向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权重庆大学可以将学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或其他复制手段保存、汇编学位论文，可以以电子、网络及其他数字媒体形式公开出版。"
#let GRAD-DECL-COPYRIGHT-BODY-DELAYED = "缓公开学位论文到期后应遵守此规定。（缓公开期限至　　　　年　　月　　日。）"
#let GRAD-DECL-SECRET-CLAUSE-PREFIX = "该论文属于涉密论文，其密级是"
#let GRAD-DECL-SECRET-CLAUSE-SUFFIX = "，涉密期限至　　　　年　　月　　日。"
#let GRAD-DECL-NOTE-ELECTRONIC = "说明：本授权书用于学位论文电子版时“*”部分内容可不填写。"
#let GRAD-DECL-NOTE-DELAYED = "装订完成的纸质学位论文用大号信封密封并在封口处贴上缓公开申请表原件。"
#let GRAD-DECL-NOTE-SECRET-TAIL = "装订在提交的纸质学位论文。装订完成的纸质学位论文用大号信封密封并在封口处贴上涉密学位论文定密审批表原件。"
#let GRAD-DECL-SIG-AUTHOR = "学位论文作者签名："
#let GRAD-DECL-SIG-SUPERVISOR = "导师签名："
#let GRAD-DECL-SIG-DATE = "签字日期："

// Graduate English Title Page Builders (G2 / G3 / G4 Official Phrasing)
#let grad-en-submission-line(doctype) = {
  let work-type = if doctype == "doctor" { "Dissertation" } else { "Thesis" }
  "A " + work-type + " Submitted to Chongqing University in Partial Fulfillment of the Requirement for"
}

#let grad-en-degree-phrase(doctype, category, discipline-category, engineering, discipline-en) = {
  let disc = if discipline-en == none { "" } else { discipline-en.trim() }
  if category == "academic" {
    let base = if doctype == "doctor" {
      "the degree of Doctor of Philosophy"
    } else if discipline-category == "humanities" {
      "the degree of Master of Arts"
    } else {
      "the degree of Master of Science"
    }
    if disc != "" { base + " in " + disc } else { base }
  } else {
    // Professional degree: G4 (engineering) vs G3 (non-engineering)
    let level = if doctype == "doctor" { "Doctor" } else { "Master" }
    if engineering {
      let target = if disc != "" { disc } else { "Engineering" }
      "the professional degree of " + level + " of " + target
    } else {
      let target = if disc != "" { disc } else { level }
      "the professional degree of " + target
    }
  }
}
