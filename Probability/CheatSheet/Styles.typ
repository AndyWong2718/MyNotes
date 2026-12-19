#let indent-default-step = 1em
#let size-indent(lev, step: indent-default-step) = {
  assert(
    type(lev) == int,
    message: "indent(lev): expected an integer for 'lev', got " + str(type(lev)) + " (" + repr(lev) + ")"
  )
  step * lev
}
#let indent(lev: 1, step: indent-default-step) = h(size-indent(lev, step: step))
#let indent-blk(lev: 1, body, step: indent-default-step) = pad(left: size-indent(lev, step: step))[#body]

#let size-vsep-parag = 0.5em

#let sub-line = line(length: 100%, stroke: 0.4pt + luma(180))
#let bold-line = line(length: 100%, stroke: 0.8pt + black)

#let sec-header(title) = block(below: 0.5em, above: 0.5em, width: 100%)[
  *#title*
  #v(2pt, weak: true)
  #bold-line
]

// wraps content with optional bottom divider and outer bottom spacing
#let card(
  below: size-vsep-parag,
  end-line: sub-line, 
  end-line-gap: 0.35em,
  body,
) = {
  body
  if (end-line != none) {
    v(end-line-gap, weak: true)
    end-line
  }
  if (below != none) {
    v(below, weak: true)
  }
}

#let card-list(
  spacing: 0.5em,
  sep: sub-line,
  below: size-vsep-parag,
  end-line: none,
  ..items,
) = card(below: below, end-line: end-line)[
  #stack(
    spacing: spacing,
    ..items.pos().intersperse(sep),
  )
]

// #let hanging(column-gutter: 0.3em, topleft, ..items) = grid(
//   columns: (auto, auto),
//   column-gutter: column-gutter,
//   topleft,
//   ..items.pos().intersperse([])
// )

// Pure layout helper for 2-column Discrete Distributions (no hardcoded lines/margins)
#let disc-card(
  title,
  left-body,
  right-body,
  left-indent: 1,
  left-w: 40%,
  right-w: 1fr,
) = grid(
  columns: (left-w, right-w),
  column-gutter: 6pt,
  [*#title* \ #indent-blk(lev: left-indent)[#left-body]],
  right-body,
)

// Pure layout helper for Continuous Distributions
// `inline: true` places short formulas on the same line as the title
#let cont-card(
  title,
  body,
  body-indent: 1,
  inline: false,
) = if inline {
  [*#title* #indent(lev: body-indent) #body]
} else {
  [*#title* #indent-blk(lev: body-indent)[#body]]
}