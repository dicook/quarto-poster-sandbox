
# Monash Academic Poster

A good research poster should make the story easy to see—not make the
researcher wrestle with its layout. **Monash Academic Poster** is a
customisable [Quarto](https://quarto.org/) and Typst template for
creating polished, reproducible conference posters. Write in Quarto
(`.qmd`), add figures and analyses from R, and customise the design
without editing Typst code.

[![Preview of the Monash
poster](examples/poster-preview.png)](template.pdf)

## Make it your own

- **Flexible formats:** Switch between portrait and landscape, with A0,
  A1, A2 or custom page dimensions.
- **Customisable columns:** Set the number of columns in YAML, with
  optional manual column breaks.
- **Resizable sections:** Adjust each section’s width, height and
  heading size using Quarto fenced divs.
- **Monash-inspired styling:** Choose from four blue card tones—`light`,
  `soft`, `medium` and `dark`—plus takeaway panels and nested grids.
- **Adjustable typography:** Customise the title, headings, body text
  and captions.
- **Reproducible research:** Include R-generated plots, tables,
  equations and images directly in your Quarto document.
- **Conference-ready:** Add authors, affiliations, institutional logos,
  conference details and contact information.

## Get started

Install [Quarto](https://quarto.org/docs/get-started/) (version 1.4 or
later), then open a terminal and run:

``` bash
quarto use template tinarj/Monash_poster_template
```

This creates a new poster project containing the template and its Quarto
extension.

Open the project, customise `template.qmd`, and render your poster:

``` bash
quarto render template.qmd
```

The example uses R, `knitr` and `ggplot2`. Install the required R
packages if needed:

``` r
install.packages(c("knitr", "ggplot2"))
```

To add the poster extension to an existing Quarto project without
creating a new template project, run:

``` bash
quarto add tinarj/Monash_poster_template
```

## Customise your poster

Change the YAML at the top of `template.qmd`:

``` yaml
format:
  poster-typst:
    poster-size: "a0"               # a0, a1, a2
    poster-orientation: "landscape" # or portrait
    poster-columns: 3               # optional
    poster-title-size: 84           # points
    poster-body-size: 27            # points
    poster-accent: "003B71"         # Monash blue
```

Create and resize sections with Quarto fenced divs:

``` markdown
::: {.poster-card tone="light" title="INTRODUCTION" width="100%" height="150mm" title-size="54pt"}

Write your introduction here. **Bold text**, *italics*, equations and R figures work as usual.

:::

::: {.poster-card tone="dark" title="MAIN FINDING"}

A clear conclusion belongs here.

:::
```

`width="100%"` fills the current poster column, rather than the entire
page. Omit `height` to let a section expand with its content.

For more flexible arrangements, use `.poster-grid`, `.poster-takeaway`,
`.poster-surface` and `.poster-colbreak` divs. Examples are included in
`template.qmd`.

------------------------------------------------------------------------

Created by **Tina Rashid Jafari**.
