#set page(
  paper: "a4",
  margin: (x: 8mm, y: 8mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 10.5pt,
  lang: "cs",
)

#show math.equation: set text(size: 1.15em)

#let ticket() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 6mm, y: 6mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.8pt + black,
        inset: 10pt,
        radius: 0pt,
      )[
        #grid(
          columns: (1fr, auto),
          [*Exit Ticket – Rovnice*],
          [Jméno: #line(length: 4.5cm, stroke: 0.5pt)]
        )
        #v(4pt)

        *1. Jen sestav rovnici (nepočítej!):* \
        Petr, Jana a Lukáš mají dohromady $500$ Kč. Jana má o $40$ Kč více než Petr a Lukáš má polovinu toho co Petr. _(Petr = $x$)_

        #v(18pt)
        Rovnice: #line(length: 8cm, stroke: 0.5pt + luma(100))

        #v(8pt)
        *2. Vyřeš rovnici:*
        $ (x + 1)/2 - (x - 2)/3 = 2 $

        #v(35pt)
        #align(right)[$x =$ #line(length: 2.5cm, stroke: 0.5pt + luma(100))]
      ]
    ]
  )
}

// Rozdělení 2x2 na celou A4 se středovými čárkovanými čarami pro rozstřižení
#grid(
  columns: (1fr, 1fr),
  rows: (1fr, 1fr),
  stroke: (x, y) => (
    right: if x == 0 { (paint: luma(140), thickness: 0.5pt, dash: "dashed") } else { none },
    bottom: if y == 0 { (paint: luma(140), thickness: 0.5pt, dash: "dashed") } else { none },
  ),
  ticket(), ticket(),
  ticket(), ticket(),
)
