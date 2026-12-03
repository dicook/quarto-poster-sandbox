// Pandoc/Quarto metadata adapter. Do not edit this for visual changes.
// Standard Quarto authors are supported as a fallback; explicit poster-authors
// and poster-affiliations are supported for compatibility with older posters.
#show: doc => monash-poster(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(poster-authors)$
  authors: [$poster-authors$],
$else$
$if(author)$
  authors: [$for(author)$$if(author.name)$$author.name$$else$$author$$endif$$sep$, $endfor$],
$endif$
$endif$
$if(poster-affiliations)$
  affiliations: [$poster-affiliations$],
$else$
$if(author)$
  affiliations: [$for(author)$$for(author.affiliations)$$if(it.name)$$it.name$$else$$it$$endif$$sep$, $endfor$$sep$ · $endfor$],
$endif$
$endif$
$if(poster-conference)$
  conference: [$poster-conference$],
$else$
$if(conference)$
  conference: [$conference$],
$endif$
$endif$
$if(poster-contact)$
  contact: [$poster-contact$],
$else$
$if(contact)$
  contact: [$contact$],
$endif$
$endif$
$if(poster-key-message)$
  key-message: [$poster-key-message$],
$endif$
$if(poster-logo)$
  logo: "$poster-logo$",
$endif$
$if(poster-accent)$
  accent: rgb("#$poster-accent$"),
$endif$
$if(poster-size)$
  poster-size: "$poster-size$",
$endif$
$if(poster-orientation)$
  orientation: "$poster-orientation$",
$endif$
$if(poster-columns)$
  ncols: $poster-columns$,
$endif$
$if(poster-page-width)$
  page-width: $poster-page-width$,
$endif$
$if(poster-page-height)$
  page-height: $poster-page-height$,
$endif$
$if(poster-title-size)$
  title-size: $poster-title-size$pt,
$endif$
$if(poster-heading-size)$
  heading-size: $poster-heading-size$pt,
$endif$
$if(poster-body-size)$
  body-size: $poster-body-size$pt,
$endif$
$if(poster-caption-size)$
  caption-size: $poster-caption-size$pt,
$endif$
  doc,
)
