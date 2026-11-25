#set page(
  paper: "a4",
  margin: (x: 8mm, y: 6mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.2pt,
  lang: "cs",
)

#set par(leading: 0.48em)
#show math.equation: set text(size: 1.08em)

#let dot-line(len) = box(line(length: len, stroke: (paint: luma(100), thickness: 0.5pt, dash: "dotted")))

#let ticket() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 4mm, y: 2.8mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.7pt + black,
        inset: (x: 10pt, y: 7pt),
        radius: 0pt,
      )[
        #grid(
          columns: (1fr, auto),
          [*Vstupenka ze dveří*],
          [Jméno: #box(line(length: 4cm, stroke: 0.5pt + black))],
        )
        #v(5pt)
        #grid(
          columns: (0.85fr, 1.35fr),
          gutter: 14pt,
          [
            *1. Rovnice:*
            #v(2pt)
            $ x - (x - 4)/3 = 6 $
            #v(14pt)
            #align(right)[$x =$ #dot-line(1.6cm)]
          ],
          [
            *2. Procenta:* \
            *a)* $12$ parkovacích míst pro invalidy tvoří $5thin\%$ ($1/20$) kapacity parkoviště. Jaká je celková kapacita parkoviště? #dot-line(1.3cm) míst
            #v(5pt)
            *b)* Stavba X je složena z $8$ stejných krychlí, stavba Y z $10$ stejných krychlí. O kolik procent je objem stavby Y větší než objem stavby X? #dot-line(1.1cm) %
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
