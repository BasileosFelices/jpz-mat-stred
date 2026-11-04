#import "board_template.typ": *

#show: board-slides.with(
  font-size: 20pt,
)

// Čistý rámeček pro úlohy
#let task-box(title, body) = {
  rect(
    fill: luma(250),
    stroke: 1pt + luma(215),
    inset: 12pt,
    radius: 6pt,
    width: 100%,
    [
      #if title != none [
        #text(weight: "bold", fill: aqua.darken(60%), size: 0.95em)[#title]
        #v(4pt)
      ]
      #body
    ]
  )
}

// ======================================================================
// 1. QR KÓD (Odkaz na materiály)
// ======================================================================

== Odkaz na materiály

#align(center + horizon)[
  #import "@preview/cades:0.3.1": qr-code
  #qr-code("https://spelifil.notion.site/P-prava-na-JPZ-z-matematiky-1baa03ca34f64827ba03a9cb783771a2", width: 9.5cm)
]

// ======================================================================
// 2. SPOLEČNÝ ÚVOD: DVA SUDY
// ======================================================================

== Dva sudy

#task[
  Větší sud má o třetinu větší objem než menší sud. Objem většího sudu je $360$ litrů.
][
  _Vypočtěte v litrech objem menšího sudu._

  #pause
  #v(1em)
  *Výsledek:* $bold(270 "litrů")$
]

// ======================================================================
// 3. PŘEHLED VŠECH BLOKŮ NA JEDNOM SLIDU
// ======================================================================

// == Přehled práce v týmech

// #set text(size: 13.5pt)
// #set par(leading: 0.65em)

// #grid(
//   columns: (1fr, 1fr, 1.05fr),
//   gutter: 10pt,
//   [
//     #task-box("Blok 1")[
//       *1. Zlevněná bunda:* Zlevněná stojí $1 200 "Kč"$, což je o pětinu méně, než původní cena. Původní cena?

//       *2. Sad:*
//       - _Pondělí:_ o $1/3$ méně jablek než hrušek (hrušek $180 "kg"$). Jablek v pondělí?
//       - _Úterý:_ jablek a hrušek celkem $210 "kg"$. Hrušek o $1/3$ méně než jablek. Jablek v úterý?

//       *3. Sportovní klub:* $3/8$ florbal, $1/4$ volejbal. Florbalistů o 15 více. Počet členů celkem?
//     ]
//   ],
//   [
//     #task-box("Blok 2: Rovnice")[
//       *Rovnice A:*
//       $ (3x - 1)/2 - (x - 3)/4 = 4 $

//       *Rovnice B:*
//       $ (2(x - 1))/3 - (3x + 1)/6 = x - 2 $

//       *Rovnice C:*
//       $ 0.5x - (2x - 1)/3 = 1 - (x + 2)/2 $
//     ]
//   ],
//   [
//     #task-box("Blok 3")[
//       *1. Tři bedny:* 3 bedny váží dohromady $125 "kg"$. Druhá je o $15 "kg"$ těžší než první, třetí váží $3/4$ první. Váha každé?

//       *2. Brigáda:* Adam vzal $1/3$ celku $+ 100 "Kč"$. Bára $1/2$ zbytku $+ 50 "Kč"$. Na Cyrila zbylo $250 "Kč"$. Celková odměna?

//       *3. Sklady:* V 1. skladu $3times$ více než ve 2. Po $-30$ a $+10$ stejně. Původně v 1. skladu?
//     ]
//   ]
// )

// ======================================================================
// 4. BLOK 1: ZADÁNÍ
// ======================================================================

== Blok 1

#set text(size: 15.5pt)
#set par(leading: 0.85em)

#grid(
  columns: (1fr, 1.15fr),
  gutter: 14pt,
  [
    #task-box("Úloha 1: Zlevněná bunda")[
      Zlevněná bunda stojí $1 200 "Kč"$, což je o pětinu méně, než byla její původní cena.

      _Kolik korun stála bunda původně?_
    ]

    #v(6pt)
    #task-box("Úloha 3: Sportovní klub")[
      Ve sportovním klubu hraje $3/8$ všech členů florbal a $1/4$ všech členů volejbal. Florbalistů je o $15$ více než volejbalistů.

      _Kolik členů má klub celkem?_
    ]
  ],
  [
    #task-box("Úloha 2: Sad")[
      V sadu sklízeli v pondělí a úterý jablka a hrušky.

      *Pondělí:* Sklidili o třetinu méně jablek než hrušek. Hrušek sklidili $180 "kg"$.

      *Úterý:* Sklidili jablek a hrušek dohromady $210 "kg"$. Hrušek přitom bylo o třetinu méně než jablek.

      #v(4pt)
      + _Kolik kilogramů jablek sklidili v pondělí?_
      + _Kolik kilogramů jablek sklidili v úterý?_
    ]
  ]
)

// ======================================================================
// 5. BLOK 1: VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#set text(size: 20pt)
#set par(leading: 1.1em)

#v(0.5em)
- *Úloha 1 (Bunda):* $bold(1 500 "Kč")$

#v(0.6em)
- *Úloha 2 (Sad):*
  - 1. Pondělí: $bold(120 "kg jablek")$
  - 2. Úterý: $bold(126 "kg jablek")$

#v(0.6em)
- *Úloha 3 (Sportovní klub):* $bold(120 "členů")$

// ======================================================================
// 6. BLOK 2: ZADÁNÍ
// ======================================================================

== Blok 2: Rovnice

#set text(size: 16pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  [
    #task-box("Rovnice A")[
      $ (3x - 1)/2 - (x - 3)/4 = 4 $
    ]
    #v(8pt)
    #task-box("Rovnice C")[
      $ 0.5x - (2x - 1)/3 = 1 - (x + 2)/2 $
    ]
  ],
  [
    #task-box("Rovnice B")[
      $ (2(x - 1))/3 - (3x + 1)/6 = x - 2 $
    ]
    #v(8pt)
    #task-box("Rovnice D")[
      $ (x - 1)/2 - 2 dot (2 - x)/3 = 5/6 $
    ]
  ]
)

// ======================================================================
// 7. BLOK 2: VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#set text(size: 21pt)
#set par(leading: 1.2em)

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  gutter: (24pt, 18pt),
  [
    *Rovnice A:* \
    #v(0.3em)
    $bold(x = 3)$
  ],
  [
    *Rovnice B:* \
    #v(0.3em)
    $bold(x = 7/5) = bold(1.4)$
  ],
  [
    *Rovnice C:* \
    #v(0.3em)
    $bold(x = -1)$
  ],
  [
    *Rovnice D:* \
    #v(0.3em)
    $bold(x = 16/7)$
  ]
)

// ======================================================================
// 8. BLOK 3: ZADÁNÍ
// ======================================================================

== Blok 3

#set text(size: 14pt)
#set par(leading: 0.75em)

#grid(
  columns: (1.05fr, 1.2fr),
  gutter: 12pt,
  [
    #task-box("Úloha 1: Tři bedny")[
      Tři bedny váží dohromady $125 "kg"$.

      Druhá bedna je o $15 "kg"$ těžší než první. Třetí bedna váží $3/4$ toho, co váží první bedna.

      _Kolik kilogramů váží každá bedna?_
    ]

    #v(5pt)
    #task-box("Úloha 3: Sklady")[
      V 1. skladu bylo $3times$ více krabic než ve 2. skladu. Když z 1. skladu odvezli $30$ krabic a do 2. přivezli $10$ krabic, bylo v obou stejně.

      _Kolik krabic bylo v 1. skladu původně?_
    ]
  ],
  [
    #task-box("Úloha 2: Odměna za brigádu")[
      Tři kamarádi – Adam, Bára a Cyril – si dělili odměnu za brigádu:

      - Adam si vzal $1/3$ z celé částky a k tomu navíc $100 "Kč"$.
      - Bára si vzala $1/2$ ze zbytku peněz a k tomu navíc $50 "Kč"$.
      - Na Cyrila zbylo posledních $250 "Kč"$.

      #v(3pt)
      _Kolik korun činila celková odměna za brigádu?_
    ]
  ]
)

// ======================================================================
// 9. BLOK 3: VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#set text(size: 20pt)
#set par(leading: 1.1em)

#v(0.5em)
- *Úloha 1 (Tři bedny):*
  - 1. bedna: $bold(40 "kg")$
  - 2. bedna: $bold(55 "kg")$
  - 3. bedna: $bold(30 "kg")$

#v(0.6em)
- *Úloha 2 (Brigáda):* $bold(1 050 "Kč")$

#v(0.6em)
- *Úloha 3 (Sklady):* $bold(60 "krabic")$

// ======================================================================
// 10. EXIT TICKET
// ======================================================================

== Exit Ticket

#set text(size: 17pt)

#grid(
  columns: (1.1fr, 1fr),
  gutter: 16pt,
  [
    #task-box("1. Jen sestav rovnici")[
      Petr, Jana a Lukáš mají dohromady $500 "Kč"$. Jana má o $40 "Kč"$ více než Petr a Lukáš má polovinu toho co Petr.

      _(Petr = $x$)_
    ]
  ],
  [
    #task-box("2. Vyřeš rovnici")[
      $ (x + 1)/2 - (x - 2)/3 = 2 $
    ]
  ]
)

#pause

#v(1em)
#grid(
  columns: (1.1fr, 1fr),
  gutter: 16pt,
  [
    *Správná rovnice:* \
    $bold(x + (x + 40) + 1/2 x = 500)$
  ],
  [
    *Správné řešení:* \
    $bold(x = 5)$
  ]
)
