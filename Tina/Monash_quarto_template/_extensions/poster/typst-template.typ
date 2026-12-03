// Monash Academic Poster · Quarto + Typst
// Tina Rashid Jafari · 2026
// Typography hierarchy adapted from the supplied Monash 2026 portrait
// plasma-screen PowerPoint (Arial Narrow: 28/16/9/8 pt on 5.625 x 10 in).
// Dimensions are scaled for print: no PowerPoint font files are bundled.

#let blue = rgb("#003B71")
#let heading-blue = rgb("#006298")
#let royal = rgb("#1C5C99")
#let dark = rgb("#06345D")
#let pale = rgb("#D7E9F6")
#let mist = rgb("#E9F3FA")
#let ink = rgb("#333333")
#let border = rgb("#B7D2E7")
#let typeface = ("Arial Narrow", "Arial", "Liberation Sans")

// Special div components, all populated from Markdown by poster-divs.lua.
#let poster-takeaway(label: [KEY FINDING], body) = block(
  width: 100%, breakable: false, fill: pale,
  radius: 9pt, stroke: 1pt + border, inset: 18pt,
)[
  #text(weight: "bold", fill: blue)[#label  ]
  #body
]
#let poster-surface(body) = block(
  width: 100%, breakable: false, fill: mist,
  radius: 9pt, inset: 18pt,
)[#body]

// Panels keep title and body together. tone = light / soft / medium / dark.
#let poster-card(
  title: [SECTION], tone: "light", card-width: 100%, card-height: auto,
  title-size: none, extra-space: 12pt, body,
) = {
  let bg = (light: white, soft: mist, medium: pale, dark: dark).at(tone, default: white)
  let dark-card = tone == "dark"
  block(width: card-width, height: card-height, breakable: false, fill: bg,
    stroke: 1pt + border, radius: 10pt, inset: 0pt)[
    #block(width: 100%, fill: if dark-card { royal } else { blue },
      inset: (x: 25pt, y: 17pt))[
      #text(size: if title-size == none { 1.78em } else { title-size },
        weight: "bold", fill: white)[#title]
    ]
    #block(width: 100%, inset: (x: 25pt, y: 24pt))[
      #set text(fill: if dark-card { white } else { ink })
      #show link: set text(fill: if dark-card { rgb("#D6EBFF") } else { royal })
      #body
      #v(extra-space)
    ]
  ]
}

// Size can be a0/a1/a2; use optional physical width/height for custom posters.
// Orientation and column defaults are inferred from YAML unless overridden.
#let monash-poster(
  title: [Academic poster], subtitle: none,
  authors: none, affiliations: none,
  conference: none, contact: none, key-message: none,
  logo: "monash2.png", accent: blue,
  poster-size: "a0", orientation: "landscape", ncols: none,
  page-width: none, page-height: none,
  title-size: none, heading-size: none, body-size: none, caption-size: none,
  doc,
) = {
  let sizes = (
    a0: (841mm, 1189mm),
    a1: (594mm, 841mm),
    a2: (420mm, 594mm),
  )
  let dimensions = sizes.at(poster-size, default: sizes.a0)
  let portrait = orientation == "portrait"
  let width = if page-width != none { page-width } else if portrait { dimensions.at(0) } else { dimensions.at(1) }
  let height = if page-height != none { page-height } else if portrait { dimensions.at(1) } else { dimensions.at(0) }
  let columns-count = if ncols != none { ncols } else if portrait { 2 } else { 3 }
  let scale = if poster-size == "a1" { 0.71 } else if poster-size == "a2" { 0.50 } else { 1.0 }

  // PowerPoint 28:16:9:8 hierarchy, scaled ~3x for A0 print.
  let title-font = if title-size != none { title-size } else { 84pt * scale }
  let heading-font = if heading-size != none { heading-size } else { 48pt * scale }
  let body-font = if body-size != none { body-size } else { 27pt * scale }
  let caption-font = if caption-size != none { caption-size } else { 24pt * scale }

  set page(
    width: width, height: height,
    margin: (top: 17mm * scale, bottom: 21mm * scale,
      left: 19mm * scale, right: 19mm * scale),
    fill: rgb("#F4F9FD"), numbering: none,
    footer: [
      #line(length: 100%, stroke: 1pt + border)
      #v(7pt * scale)
      #grid(columns: (1fr, 1fr), column-gutter: 12mm * scale,
        [#if conference != none { text(size: 18pt * scale, fill: ink)[#conference] }],
        [#align(right)[#if contact != none { text(size: 18pt * scale, fill: ink)[#contact] }]],
      )
    ],
  )
  set text(font: typeface, size: body-font, fill: ink)
  set par(justify: false, leading: 0.70em, spacing: 0.58em)
  set list(spacing: 0.25em)
  set table(inset: 6pt * scale, stroke: 0.6pt + border)
  show link: set text(fill: royal)
  show figure.caption: it => block(above: 5pt * scale, below: 4pt * scale)[
    #set text(size: caption-font, fill: ink)
    #emph(it.body)
  ]
  show heading.where(level: 1): it => block(above: 12pt * scale, below: 8pt * scale)[
    #text(size: heading-font, weight: "bold", fill: heading-blue)[#it.body]
  ]
  show heading.where(level: 2): it => block(above: 9pt * scale, below: 5pt * scale)[
    #text(size: heading-font * 0.8, weight: "bold", fill: heading-blue)[#it.body]
  ]

  // Full-width Monash banner; logo left, heading and authors right.
  block(width: 100%, fill: accent, radius: 9pt * scale,
    inset: (x: 29pt * scale, y: 25pt * scale))[
    #grid(columns: (265pt * scale, 1fr), column-gutter: 31pt * scale,
      [
        #if logo != none {
          block(fill: white, radius: 6pt * scale, inset: 12pt * scale)[
            #image(logo, width: 240pt * scale)
          ]
        }
      ],
      [
        #set text(fill: white)
        #set par(leading: 0.55em, spacing: 0.3em)
        #text(size: title-font, weight: "bold")[#title]
        #if subtitle != none { v(5pt * scale); text(size: title-font * 0.56)[#subtitle] }
        #if authors != none { v(12pt * scale); text(size: body-font * 1.2, weight: "bold")[#authors] }
        #if affiliations != none { v(4pt * scale); text(size: body-font, fill: rgb("#E5F1FA"))[#affiliations] }
      ],
    )
  ]
  v(12pt * scale)
  if key-message != none {
    block(width: 100%, fill: pale, radius: 7pt * scale,
      stroke: 1pt + border, inset: 13pt * scale)[
      #text(size: body-font, weight: "bold", fill: blue)[KEY FINDING  ]
      #text(size: body-font, fill: ink)[#key-message]
    ]
    v(12pt * scale)
  }

  // Automatic reflow: no hard-coded column breaks in the supplied examples.
  columns(columns-count, gutter: 15mm * scale)[#doc]
}
