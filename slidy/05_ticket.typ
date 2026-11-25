#set page(
  paper: "a4",
  margin: (x: 8mm, y: 6mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.5pt,
  lang: "cs",
)

#set par(leading: 0.52em)
#show math.equation: set text(size: 1.12em)

#let ticket() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 4mm, y: 3mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.7pt + black,
        inset: (x: 10pt, y: 8pt),
        radius: 0pt,
      )[
        #grid(
          columns: (1.2fr, 1fr),
          gutter: 14pt,
          [
            *1. Výraz pro obvod:* \
            #v(2pt)
            Rovnostranný trojúhelník má stranu délky $(2x - 3)$~cm. \
            _Zapište a co nejvíce zjednodušte výraz pro jeho obvod._

            #v(10pt)
            Obvod: #line(length: 6cm, stroke: 0.5pt + luma(100))
          ],
          [
            *2. Vyřeš rovnici:*
            #v(1pt)
            $ (x + 4)/3 - 2 = 3 $

            #v(16pt)
            #align(right)[$x =$ #line(length: 2.2cm, stroke: 0.5pt + luma(100))]
          ]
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
