#set page(
  paper: "a4",
  margin: (x: 8mm, y: 6mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 10pt,
  lang: "cs",
)

#set par(leading: 0.55em)
#set list(spacing: 0.45em)
#show math.equation: set text(size: 1.1em)

#let slip(title, body) = {
  block(
    width: 100%,
    height: 100%,
    inset: (x: 4mm, y: 3.5mm),
    [
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.7pt + black,
        inset: (x: 9pt, y: 7pt),
        radius: 0pt,
      )[
        *#title*
        #v(3pt)
        #body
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

// ======================================================================
// STRANA 1: 5x BONUS K BLOKU 2 (Soutěžní test)
// ======================================================================

#five-on-a4(
  slip("Bonus (Blok 2) – Soutěžní test")[
    Soutěžní test obsahoval celkem 25~otázek. Za každou správnou odpověď získal soutěžící 4~body, za každou špatnou odpověď se mu 2~body odečetly. Tomáš odpověděl na všechny otázky a získal celkem 52~bodů. Počet Tomášových *špatných* odpovědí označte $x$.

    #v(3pt)
    - *a)* V závislosti na $x$ vyjádřete počet Tomášových správných odpovědí.
    - *b)* V závislosti na $x$ vyjádřete celkový počet bodů, které Tomáš získal, a výraz zjednodušte.
    - *c)* Kolik otázek zodpověděl Tomáš správně?
  ]
)

#pagebreak()

// ======================================================================
// STRANA 2: 5x BONUS K BLOKU 3 (Učebnice)
// ======================================================================

#five-on-a4(
  slip("Bonus (Blok 3) – Učebnice")[
    Knihkupectví nakoupilo učebnice a ke každé si přirazilo marži (zdražení) 25~% k nákupní ceně. Při prodeji pak škole poskytlo slevu 45~Kč na každou učebnici. Škola tak za 10 těchto učebnic zaplatila celkem 2~300~Kč. Nákupní cenu jedné učebnice v korunách označte $x$.

    #v(3pt)
    - *a)* V závislosti na $x$ vyjádřete cenu jedné učebnice pro školu (po započtení marže i slevy).
    - *b)* Vypočítejte nákupní cenu jedné učebnice.
  ]
)
