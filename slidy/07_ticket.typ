#set page(
  paper: "a4",
  margin: (x: 8mm, y: 6mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.0pt,
  lang: "cs",
)

#set par(leading: 0.46em)
#show math.equation: set text(size: 1.06em)

#let dot-line(len) = box(line(length: len, stroke: (paint: luma(100), thickness: 0.5pt, dash: "dotted")))

#let ticket() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 4mm, y: 2.6mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.7pt + black,
        inset: (x: 10pt, y: 6.5pt),
        radius: 0pt,
      )[
        #grid(
          columns: (1fr, auto),
          [*Vstupenka ze dveří (7. hodina)*],
          [Jméno: #box(line(length: 4cm, stroke: 0.5pt + black))],
        )
        #v(5pt)
        #grid(
          columns: (1.05fr, 1fr),
          gutter: 14pt,
          [
            *1. Chybějící sloupec:* \
            Ve sloupcovém grafu chybí údaj pro čtvrtek, o kterém víme, že tvoří přesně $25thin\%$ všech prodaných lístků za celý týden. Ve všech ostatních dnech dohromady se prodalo $60$ lístků. Kolik lístků se prodalo ve čtvrtek?
            #v(4pt)
            #align(right)[#dot-line(1.5cm) lístků]
          ],
          [
            *2. Procenta bez čísel („NEŽ“ + stovka):* \
            Anna má o $20thin\%$ méně peněz než Bára. O kolik procent má Bára více peněz než Anna?
            #v(24pt)
            #align(right)[O #dot-line(1.5cm) %]
          ],
        )
      ]
    ]
  )
}

#let five-on-a4(content) = {
  grid(
    columns: 1fr,
    rows: (1fr, 1fr, 1fr, 1fr, 1fr),
    stroke: (_, y) => (
      bottom: if y < 4 { (paint: luma(140), thickness: 0.5pt, dash: "dashed") } else { none },
    ),
    content,
    content,
    content,
    content,
    content,
  )
}

#five-on-a4(ticket())
