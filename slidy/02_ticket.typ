#set page(
  paper: "a4",
  margin: (x: 8mm, y: 8mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 11pt,
  lang: "cs",
)

#show math.equation: set text(size: 1.15em)

#let ticket() = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 8mm, y: 8mm),
    [
      #rect(
        width: 100%,
        stroke: 0.8pt + black,
        inset: 10pt,
        radius: 0pt,
      )[
        Honza jel na kole. První hodinu ujel $2/5$ celé trasy. Druhou hodinu ujel $1/3$ ze zbytku trasy a do cíle mu zbývalo ještě $12$ km.

        #v(6pt)
        *Kolik kilometrů měřila celá trasa?*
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