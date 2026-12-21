// Appendix Wrapper & Renderer (附录A..Z, Figure/Table/Equation A.1 Numbering)
#import "../config/constants.typ": (
  APPENDIX-PREFIX,
  FS-WUHAO,
  LEADING-20PT,
  LINE-BOTTOM-EDGE,
  LINE-TOP-EDGE,
)
#import "../utils/numbering.typ": enter-appendix, exit-appendix, in-appendix

#let _appendix-numbering(..nums) = {
  let arr = nums.pos()
  if arr.len() == 0 {
    ""
  } else if arr.len() == 1 {
    APPENDIX-PREFIX + std.numbering("A", arr.first())
  } else {
    std.numbering("A", arr.first()) + "." + arr.slice(1).map(str).join(".")
  }
}

#let appendix(body) = {
  context {
    if not in-appendix.get() {
      enter-appendix()
    }
  }
  {
    set heading(numbering: _appendix-numbering)
    set text(
      size: FS-WUHAO,
      top-edge: LINE-TOP-EDGE,
      bottom-edge: LINE-BOTTOM-EDGE,
    )
    set par(
      leading: LEADING-20PT,
      spacing: LEADING-20PT,
      justify: true,
    )
    body
  }
}

#let render-appendices(config, appendices) = {
  if appendices == none {
    return none
  }
  appendix(appendices)
  exit-appendix()
}
