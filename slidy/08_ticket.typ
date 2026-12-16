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
        inset: (x: 10pt, y: 6pt),
        radius: 0pt,
      )[
        #grid(
          columns: (1fr, auto),
          [*Vstupenka ze dveří*],
          [Jméno: #box(line(length: 4cm, stroke: 0.5pt + black))],
        )
        #v(4pt)
        #grid(
          columns: (1.05fr, 1fr),
          gutter: 14pt,
          [
            *1. Rovnice* #text(size: 7.8pt, fill: luma(90))[_(nejdřív roznásob závorku!)_] \
            #v(2pt)
            #align(center)[$ 1/3 + (x - 1/6) dot 2 = 2/3 x + 4 $]
            #v(22pt)
            #align(right)[$x =$ #dot-line(1.5cm)]
          ],
          [
            *2. Zbytek vs. Rozdáno:* \
            Matěj rozdal $3/8$ svých samolepek a *zbylo* mu jich $35$. Kolik samolepek měl původně a kolik jich rozdal?
            #v(14pt)
            #align(right)[Původně: #dot-line(1.2cm) #h(6pt) Rozdal: #dot-line(1.2cm)]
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
