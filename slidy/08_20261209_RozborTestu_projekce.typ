#import "board_template.typ": *

#show: board-slides.with(
  font-size: 19.5pt,
)

// ======================================================================
// 1. VÝSLEDKY 1. DIDAKTICKÉHO TESTU
// ======================================================================

== Výsledky 1. testu

#[
  #set text(size: 17pt)
  #set par(leading: 0.72em)

  #let key-table(..rows) = table(
    columns: (auto, 1fr),
    align: (left + horizon, left + horizon),
    stroke: (x, y) => (
      bottom: 0.6pt + luma(210),
    ),
    inset: (x: 9pt, y: 8.5pt),
    ..rows,
  )

  #grid(
    columns: (1fr, 1.15fr),
    gutter: 24pt,
    [
      #key-table(
        [*1*], [*450 l*],
        [*2.1*], [*0,2* #text(fill: luma(90))[($1/5$)]],
        [*2.2*], [*$1/2$* #text(fill: luma(90))[(0,5)]],
        [*3.1*], [*$-2/3$*],
        [*3.2*], [*$4/21$*],
        [*4*], [*$x = 0$*],
        [*5*], [*5.1:* *15* #h(10pt) #text(fill: luma(160))[|] #h(10pt) *5.2:* *3*],
        [*6*], [*6.1:* *52 cm* #h(10pt) #text(fill: luma(160))[|] #h(10pt) *6.2:* *168 cm#super[2]*],
      )
    ],
    [
      #key-table(
        [*7*], [
          *7.1 A*, *7.2 A*, *7.3 N* \
          #text(size: 13.5pt, fill: luma(90))[_(protože $alpha = 54 degree, beta = 18 degree, gamma = 144 degree$)_]
        ],
        [*8*], [*B* #text(fill: luma(90))[(684 Kč)]],
        [*9*], [*C* #text(fill: luma(90))[(42)]],
        [*10*], [*B* #text(fill: luma(90))[(58,5 cm#super[3])]],
        [*11*], [
          *11.1 D* #text(fill: luma(90))[(160 kg)] \
          *11.2 F* #text(fill: luma(90))[(vyjde 200 kg)] \
          *11.3 A* #text(fill: luma(90))[(100 kg)]
        ],
      )
    ],
  )
]

// ======================================================================
// 2. ROZCVIČKA
// ======================================================================

== Rozcvička

#[
  #set text(size: 16.5pt)
  #set par(leading: 0.72em)

  #grid(
    columns: (1.1fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1. Převod objemu")[
        O kolik litrů je objem $0","8 thin "m"^3$ větší než objem $150 thin "l"$?
        #v(6pt)
        #text(size: 13.5pt, fill: luma(95))[_(Nápověda: $1 thin "m"^3 = 1 thin 000 thin "dm"^3$)_]
      ]
    ],
    [
      #task-box("2. Mocniny desetinných čísel")[
        Vypočtěte:
        #v(8pt)
        #align(center)[$(1","3^2 + 0","9^2) : 5 =$]
      ]
    ],
  )

  #pause

  #v(0.9em)
  #grid(
    columns: (1.1fr, 1fr),
    gutter: 16pt,
    [
      *Řešení 1:* \
      $0","8 thin "m"^3 = 800 thin "l"$ \
      $800 - 150 = bold(650 thin "l")$
    ],
    [
      *Řešení 2:* \
      $(1","69 + 0","81) : 5 = 2","5 : 5 = bold(0","5)$
    ],
  )
]

// ======================================================================
// 3. BLOK 1 – ROVNICE A SLOŽENÝ ZLOMEK
// ======================================================================

== Blok 1 #text(size: 14pt, weight: "regular", fill: luma(120))[_(nejdřív roznásob závorku; pozor na krácení křížem)_]

#[
  #set text(size: 16pt)
  #set par(leading: 0.72em)

  #grid(
    columns: (1.12fr, 0.95fr),
    gutter: 16pt,
    [
      #task-box("1A. Rovnice („jeden balík“)")[
        Řešte rovnici:
        #v(8pt)
        #align(center)[
          $ 7/5 + (x - 3/8) dot 4 = 3/5 x + 33/10 $
        ]
      ]
    ],
    [
      #task-box("2A. Složený zlomek")[
        Vypočtěte (základní tvar):
        #v(6pt)
        #align(center)[
          $ display((3/4 - 2/3) / (0","75 - 4/9 dot 3/8)) = $
        ]
      ]
    ],
  )

  #pause

  #v(0.9em)
  #grid(
    columns: (1.12fr, 0.95fr),
    gutter: 16pt,
    [
      *Řešení 1A:* \
      $7/5 + 4x - 3/2 = 3/5 x + 33/10 slash dot 10$ \
      $14 + 40x - 15 = 6x + 33 arrow 34x = 34 arrow bold(x = 1)$
    ],
    [
      *Řešení 2A:* \
      čitatel $= 9/12 - 8/12 = 1/12$ \
      jmenovatel $= 3/4 - 1/6 = 7/12$ \
      $1/12 : 7/12 = bold(1/7)$
    ],
  )
]

// ======================================================================
// 4. BLOK 2 – CO ODEŠLO VS. CO ZBYLO
// ======================================================================

== Blok 2 #text(size: 14pt, weight: "regular", fill: luma(120))[_(co odešlo vs. co ZBYLO – dvojče úlohy 5)_]

#[
  #set text(size: 15pt)
  #set par(leading: 0.68em)

  #grid(
    columns: (0.95fr, 1.25fr),
    gutter: 16pt,
    [
      #task-box("1A. Bleskový překlad (co ZBYLO)")[
        *a)* Lukáš má $x$ komiksů a půjčil $2/7$ sbírky. \
        $arrow$ zbylo mu $dots$
        #v(8pt)
        *b)* Terka má $x + 10$ knih a darovala $3/8$ sbírky. \
        $arrow$ zbylo jí $dots$
      ]
    ],
    [
      #task-box("2A. Bára a Klára")[
        Bára má o $5$ figurek více než Klára. Bára půjčila *$2/5$* své sbírky a Klára *$1/4$* své sbírky. Oběma zůstal doma *stejný* počet figurek.
        #v(6pt)
        *a)* Kolik figurek má Bára? \
        *b)* Kolik figurek půjčila Klára?
      ]
    ],
  )

  #pause

  #v(0.8em)
  #grid(
    columns: (0.95fr, 1.25fr),
    gutter: 16pt,
    [
      *Řešení 1A:* \
      *a)* $bold(5/7 x)$ #h(14pt) *b)* $bold(5/8 (x + 10))$
    ],
    [
      *Řešení 2A:* \
      $3/5 (x + 5) = 3/4 x slash dot 20 arrow x = 20$ _(Klára)_ \
      *a)* Bára: *25 figurek* #h(10pt) *b)* Klára půjčila: *5 figurek*
    ],
  )
]

// ======================================================================
// 5. BLOK 3 – RYCHLÉ BODY Z KONCE TESTU
// ======================================================================

== Blok 3 #text(size: 14pt, weight: "regular", fill: luma(120))[_(rychlé body z konce testu – dvojče úlohy 11)_]

#[
  #set text(size: 15.5pt)
  #set par(leading: 0.70em)

  #grid(
    columns: (0.95fr, 1.12fr),
    gutter: 16pt,
    [
      #task-box("1A. Třešně (přes dílky)")[
        První den se prodaly *$4/7$* všech třešní. \
        Druhý den se prodalo zbývajících $45 thin "kg"$.
        #v(6pt)
        _Kolik kg třešní se prodalo celkem?_
      ]
    ],
    [
      #task-box("2A. Jablka (pozor na „zbylo“)")[
        Po 1.~dni sklizně *zbylo* $60thin\%$ jablek. Druhý den se sklidilo $70 thin "kg"$ a třetí den zbývající *$1/4$* všech jablek.
        #v(6pt)
        _Kolik kg jablek se sklidilo celkem?_
      ]
    ],
  )

  #pause

  #v(0.9em)
  #grid(
    columns: (0.95fr, 1.12fr),
    gutter: 16pt,
    [
      *Řešení 1A:* \
      Zbylo $3/7 = 45 thin "kg" arrow 1/7 = 15 thin "kg"$ \
      Celkem: $7 dot 15 = bold(105 thin "kg")$
    ],
    [
      *Řešení 2A:* \
      2.~den $= 60thin\% - 25thin\% = 35thin\% = 70 thin "kg"$ \
      $1thin\% = 2 thin "kg" arrow bold(200 thin "kg")$
    ],
  )
]

