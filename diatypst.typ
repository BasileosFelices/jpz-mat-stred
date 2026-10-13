#import "@preview/diatypst:0.9.3": *

#show: slides.with(
  title: "JPZ-M-01",
  subtitle: "Aritmetická rozcvička: Zlomky",
  date: "07.10.2026",
  authors: ("Filip Špelina"),
  ratio: 16/9,
  layout: "medium",
  title-color: blue.darken(60%),
  toc: false,
  footer: false,
  first-slide: false,
)

// Zvětšení základního textu pro prezentaci na plátně / monitoru
#set text(size: 12pt )
#set par(leading: 1em)

// Zvětšení matematických vzorců a zlomků
#show math.equation: set text(size: 16pt)

// Pomocná funkce pro efekt "odkrytí po kliknutí":
// Vygeneruje 1. slide jen se zadáním a hned 2. slide s výsledky
#let dvoj-slide(nadpis, zadani, reseni) = {
  [== #nadpis]
  grid(
    columns: (1.15fr, 1fr),
    gutter: 24pt,
    zadani,
    []
  )
  [== #nadpis]
  grid(
    columns: (1.15fr, 1fr),
    gutter: 24pt,
    zadani,
    reseni
  )
}

== 

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Tomáš měl našetřenou určitou částku. První den utratil $1/3$ všech svých úspor. Druhý den utratil $1/4$ ze zbytku peněz. Po těchto dvou dnech mu v pokladničce zbylo rovných $600$ Kč. 
  
  *Kolik korun měl Tomáš našetřeno původně?*
]

// ----------------------------------------------------------------------
// BLOK 1
// ----------------------------------------------------------------------
#dvoj-slide(
  [#text(size: 16pt)[Zlomek Číslo]],
  [
    *Zadání:*
    + Urči $2/5$ ze $150$.
    + Urči $5/6$ ze $42$.
    + Urči $3/8$ z $2 "kg"$ (v gramech).
    + Urči $7/12$ ze $3 "hodin"$ (v min).
    + Urči $4/15$ z $0.45$.
  ],
  [
    *Výsledky a postup:*
    1. $150 / 5 dot 2 = bold(60)$
    2. $42 / 6 dot 5 = bold(35)$
    3. $2000 / 8 dot 3 = bold(750 "g")$
    4. $180 / 12 dot 7 = bold(105 "min")$
    5. $4/15 dot 45/100 = bold(3/25) "(= " 0.12")"$

  ]
)

// ----------------------------------------------------------------------
// BLOK 2
// ----------------------------------------------------------------------
#dvoj-slide(
   [#text(size: 16pt)[Zlomek Zlomek]],
  [
    *Zadání:*
    + $3/4 dot 8/9$
    + $5/7 dot 14/15$
    + Ze zbylých $3/5$ kapesného utratil Tomáš $2/3$ za knihu. Jakou část *původního* kapesného utratil?
    + $9/16 dot 8/27$
    + $7/12 dot 16/21 dot 9/4$
  ],
  [
    *Výsledky:*
    1. $(1 dot 2)/(1 dot 3) = bold(2/3)$
    2. $(1 dot 2)/(1 dot 3) = bold(2/3)$
    3. $2/3 dot 3/5 = bold(2/5)$
    4. $(1 dot 1)/(2 dot 3) = bold(1/6)$
    5. Krácení $arrow bold(1)$
  ]
)

// ----------------------------------------------------------------------
// BLOK 3
// ----------------------------------------------------------------------
#dvoj-slide(
  [#text(size: 16pt)[Část a Celek]],
  [
    *Zadání:*
    + $3/4$ čísla $x$ jsou $36$. Urči $x$.
    + $5/8$ z délky je $40 "cm"$. Celá délka?
    + Po přečtení $5/7$ knihy zbývá ještě $36$ stran. Kolik stran má kniha?
    + $4/9$ ceny zájezdu činí $3200 "Kč"$. Cena celého zájezdu?
    + $7/5$ čísla je $84$. Urči číslo.
  ],
  [
    *Výsledky:*
    1. $36 / 3 dot 4 = bold(48)$
    2. $40 / 5 dot 8 = bold(64 "cm")$
    3. Zbytek jsou $2/7$! \
        $36 / 2 dot 7 = bold(126 "str.")$
    4. $3200 / 4 dot 9 = bold(7200 "Kč")$
    5. $84 / 7 dot 5 = bold(60)$
  ]
)

// ----------------------------------------------------------------------
// BLOK 4
// ----------------------------------------------------------------------
#dvoj-slide(
  [#text(size: 16pt)[Základní tvar]],
  [
    *Zapiš zlomkem v zákl. tvaru:*
    + Jakou částí z $240 "Kč"$ je $90 "Kč"$?
    + Z $45$ jablek je $18$ červených. Jakou část tvoří červená?
    + Jakou část z $1.5 "h"$ tvoří $25 "min"$?
    + Jakou část z $2 "kg"$ tvoří $350 "g"$?
    + Ve třídě je $12$ chlapců a $16$ dívek. Jakou část ze *všech žáků* tvoří dívky?
  ],
  [
    *Výsledky:*
    1. $90/240 = bold(3/8)$
    2. $18/45 = bold(2/5)$
    3. $25/90 = bold(5/18)$
    4. $350/2000 = bold(7/40)$
    5. $16/28 = bold(4/7)$
  ]
)

== 1

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Tomáš měl našetřenou určitou částku. První den utratil $1/3$ všech svých úspor. Druhý den utratil $1/4$ ze zbytku peněz. Po těchto dvou dnech mu v pokladničce zbylo rovných $600$ Kč. 
  
  _Kolik korun měl Tomáš našetřeno původně?_
]

== 2

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Klára četla knihu. V pondělí přečetla $1/4$ knihy. V úterý přečetla $1/3$ knihy. Do konce jí zbývá ještě $50$ stran. 
  
  _Kolik stran má celá kniha?_
]

== 3

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Větší sud má o třetinu větší objem než menší sud. Objem většího sudu je $360$ litrů.

  _Vypočtěte v litrech objem menšího sudu._
]



== 4

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Z nádrže plné vody bylo dopoledne odčerpáno $40 %$ jejího objemu. Odpoledne bylo odčerpáno $2/3$ ze zbytku vody v nádrži. Poté v nádrži zůstalo přesně $120$ litrů vody. 
  - _Jaká část z původního objemu nádrže zbyla po dopoledním i odpoledním čerpání?_ (Vyjádřete zlomkem v základním tvaru.)
  - _Kolik litrů vody bylo v nádrži původně?_
]

== 5

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
 Ve sportovním klubu hraje $3/8$ všech členů florbal a $1/4$ všech členů volejbal. Florbalistů je o $15$ více než volejbalistů. Žádný člen nehraje oba tyto sporty současně.
 
 - _Jaká část ze všech členů klubu se nevěnuje ani jednomu z těchto dvou sportů?_ (Zapište zlomkem v základním tvaru.)
 - _Kolik členů má sportovní klub celkem?_
]

== 6

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání:* \
  Turista šel třídenní túru.První den ušel $1/3$ celé trasy.
  Druhý den ušel polovinu ze zbytku trasy. Třetí den ušel $3/4$ z nového zbytku a do cíle mu chyběly poslední $3$ km.
  
  _Kolik kilometrů měřila celá túra?_
]

== 7

#rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
  *Zadání na doma:* \
 Tři kamarádi – Adam, Bára a Cyril – si dělili odměnu za brigádu.
 
 Adam si vzal $1/3$ z celé částky a k tomu navíc $100$ Kč.
 
 Bára si vzala $1/2$ ze zbytku peněz a k tomu navíc $50$ Kč.
 
 Na Cyrila zbylo posledních $250$ Kč.
 
 _Kolik korun činila celková odměna za brigádu?_
]






// // ----------------------------------------------------------------------
// // BONUS PRO RYCHLÍKY
// // ----------------------------------------------------------------------
// == ⚡ Bonus pro rychlíky: Slovní syntéza

// #rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
//   *Zadání:* \
//   Turista ušel první den $1/3$ celé trasy. Druhý den ušel $3/4$ ze *zbytku* trasy. Na třetí den mu zůstalo posledních $6 "km"$. 

//   *Kolik kilometrů měřila celá trasa?*
// ]

// == ⚡ Bonus pro rychlíky: Řešení

// #rect(fill: luma(245), inset: 14pt, radius: 4pt, width: 100%)[
//   *Zadání:* \
//   Turista ušel první den $1/3$ celé trasy. Druhý den ušel $3/4$ ze *zbytku* trasy. Na třetí den mu zůstalo posledních $6 "km"$. 

//   *Kolik kilometrů měřila celá trasa?*
// ]

// #v(8pt)
// *Rozpad řešení:*
// - 1. den: $1/3$, zbytek po 1. dni = $2/3$ celku
// - 2. den: $3/4 dot 2/3 = 1/2$ celku
// - Za oba dny celkem: $1/3 + 1/2 = 5/6$ celku
// - Zbývá na 3. den: $1 - 5/6 = 1/6$ celku $arrow 1/6 = 6 "km"$
// - *Celá trasa:* $6 dot 6 = bold(36 "km")$