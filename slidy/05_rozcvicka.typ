#set page(
  paper: "a4",
  margin: (x: 8mm, y: 6mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 10pt,
  lang: "cs",
)

#set par(leading: 0.52em)
#set list(spacing: 0.5em)
#show math.equation: set text(size: 1.15em)

#let slip-content() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 3.5mm, y: 3mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.7pt + black,
        inset: (x: 9pt, y: 7pt),
        radius: 0pt,
      )[
        #text(weight: "bold", size: 1.02em)[Rozcvička]
        // #text(size: 0.88em, fill: luma(80))[_ (počítej samostatně do sešitu)_]

        #v(4pt)
        - *a)* Zjednoduš výraz (odstraň závorku): \
          #v(1pt)
          $ 2 dot (x + 3x - 5) = $

        #v(3pt)
        - *b)* Vyřeš rovnici (zbav se zlomku): \
          #v(1pt)
          $ x/3 + 6 = 16 $
      ]
    ]
  )
}

#let ten-on-a4(content) = {
  grid(
    columns: (1fr, 1fr),
    rows: (1fr, 1fr, 1fr, 1fr, 1fr),
    stroke: (x, y) => (
      right: if x == 0 { (paint: luma(140), thickness: 0.5pt, dash: "dashed") } else { none },
      bottom: if y < 4 { (paint: luma(140), thickness: 0.5pt, dash: "dashed") } else { none },
    ),
    content, content,
    content, content,
    content, content,
    content, content,
    content, content,
  )
}

#ten-on-a4(slip-content())
