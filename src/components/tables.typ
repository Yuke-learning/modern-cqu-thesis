// Three-Line & Four-Line Academic Tables with Repeating Headers and Optional Continuation Title
#import "../config/constants.typ": FS-WUHAO, LEADING-20PT, LINE-BOTTOM-EDGE, LINE-TOP-EDGE

#let _col-count(columns, header, rows) = {
  if type(columns) == int {
    columns
  } else if type(columns) == array {
    columns.len()
  } else if type(header) == array and header.len() > 0 {
    if type(header.first()) == array { header.first().len() } else { header.len() }
  } else if type(rows) == array and rows.len() > 0 and type(rows.first()) == array {
    rows.first().len()
  } else {
    1
  }
}

#let _cell-colspan(cell) = {
  if type(cell) == content and cell.func() == table.cell {
    cell.fields().at("colspan", default: 1)
  } else {
    1
  }
}

#let _normalize-header-cells(header) = {
  let cells = ()
  if type(header) == array {
    for item in header {
      if type(item) == array {
        for sub in item {
          cells.push(sub)
        }
      } else {
        cells.push(item)
      }
    }
  } else {
    cells.push(header)
  }
  cells
}

#let _build-academic-table(
  columns: auto,
  align: center + horizon,
  header: none,
  rows: (),
  continued-title: none,
  caption-text: none,
  summary-rule: false,
  top-stroke: 1.5pt,
  mid-stroke: 0.5pt,
  bottom-stroke: 1.5pt,
  ..args,
) = {
  let pos-cells = args.pos()
  let named = args.named()

  let body-cells = ()
  for r in rows {
    if type(r) == array {
      for c in r {
        body-cells.push(c)
      }
    } else {
      body-cells.push(r)
    }
  }
  for c in pos-cells {
    if type(c) == array {
      for x in c {
        body-cells.push(x)
      }
    } else {
      body-cells.push(c)
    }
  }

  let ncols = _col-count(columns, header, rows)

  let final-body = if summary-rule and body-cells.len() > 0 {
    let span-acc = 0
    let split-idx = body-cells.len()
    while split-idx > 0 and span-acc < ncols {
      split-idx -= 1
      span-acc += _cell-colspan(body-cells.at(split-idx))
    }
    if split-idx > 0 {
      (
        ..body-cells.slice(0, split-idx),
        table.hline(stroke: mid-stroke),
        ..body-cells.slice(split-idx),
      )
    } else {
      body-cells
    }
  } else {
    body-cells
  }

  let table-args = (
    columns: columns,
    align: align,
    stroke: none,
    inset: (x: 6pt, y: 5pt),
  )
  for (k, v) in named.pairs() {
    table-args.insert(k, v)
  }

  let header-block = if header != none {
    if type(header) == content and header.func() == table.header {
      header
    } else {
      let h-cells = _normalize-header-cells(header)
      if continued-title != none {
        table.header(
          repeat: true,
          table.cell(colspan: ncols, inset: 0pt, context {
            let tbls = query(selector(table).before(here(), inclusive: true))
            if tbls.len() > 0 {
              let start-page = tbls.last().location().page()
              if here().page() > start-page {
                block(width: 100%, below: 4pt, std.align(center, continued-title))
              }
            }
          }),
          table.hline(stroke: top-stroke),
          ..h-cells,
          table.hline(stroke: mid-stroke),
        )
      } else {
        table.header(
          repeat: true,
          table.hline(stroke: top-stroke),
          ..h-cells,
          table.hline(stroke: mid-stroke),
        )
      }
    }
  } else {
    none
  }

  set text(
    size: FS-WUHAO,
    top-edge: LINE-TOP-EDGE,
    bottom-edge: LINE-BOTTOM-EDGE,
  )
  set par(
    leading: LEADING-20PT,
    spacing: LEADING-20PT,
    first-line-indent: 0pt,
  )

  if caption-text != none {
    block(width: 100%, above: 0pt, below: 4pt, std.align(center, caption-text))
  }

  table(
    ..table-args,
    ..if header-block != none { (header-block,) } else { (table.hline(stroke: top-stroke),) },
    ..final-body,
    table.hline(stroke: bottom-stroke),
  )
}

#let three-line-table(
  columns: auto,
  align: center + horizon,
  header: none,
  rows: (),
  continued-title: none,
  caption-text: none,
  top-stroke: 1.5pt,
  mid-stroke: 0.5pt,
  bottom-stroke: 1.5pt,
  ..args,
) = _build-academic-table(
  columns: columns,
  align: align,
  header: header,
  rows: rows,
  continued-title: continued-title,
  caption-text: caption-text,
  summary-rule: false,
  top-stroke: top-stroke,
  mid-stroke: mid-stroke,
  bottom-stroke: bottom-stroke,
  ..args,
)

#let four-line-table(
  columns: auto,
  align: center + horizon,
  header: none,
  rows: (),
  continued-title: none,
  caption-text: none,
  top-stroke: 1.5pt,
  mid-stroke: 0.5pt,
  bottom-stroke: 1.5pt,
  ..args,
) = _build-academic-table(
  columns: columns,
  align: align,
  header: header,
  rows: rows,
  continued-title: continued-title,
  caption-text: caption-text,
  summary-rule: true,
  top-stroke: top-stroke,
  mid-stroke: mid-stroke,
  bottom-stroke: bottom-stroke,
  ..args,
)
