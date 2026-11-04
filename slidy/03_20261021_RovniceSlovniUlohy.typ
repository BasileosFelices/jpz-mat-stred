#import "board_template.typ": *

#show: board-slides.with(
  font-size: 20pt,
)

// Pomocný styl pro kartičky úloh
#let task-box(title, body, color: luma(248), stroke-color: luma(210)) = {
  rect(
    fill: color,
    stroke: 1pt + stroke-color,
    inset: 11pt,
    radius: 6pt,
    width: 100%,
    [
      #if title != none [
        #text(weight: "bold", fill: aqua.darken(60%), size: 0.95em)[#title]
        #v(3pt)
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
// 2. SPOLEČNÝ START: DVA SUDY (05–10 min)
// ======================================================================

== Společný start: Past „o třetinu větší NEŽ...“

#task[
  Větší sud má o třetinu větší objem než menší sud. Objem většího sudu je $360$ litrů.

  _Vypočtěte v litrech objem menšího sudu._
][
  *Otázka do třídy:*
  Láká vás spočítat $1/3$ ze $360$ ($120$ l) a odečíst na $240$ l? \
  #text(fill: red.darken(30%))[*Pozor na past:*] Základ ($1$ celek neboli $3/3$) je to, co stojí *po slově „NEŽ“*!
]

== Dvě cesty: Zlomky vs. Rovnice

#set text(size: 17pt)

#grid(
  columns: (1.05fr, 1fr),
  gutter: 20pt,
  [
    *1. Cesta přes dílky (zlomky):*
    - Základ (po slově „než“) = menší sud ($3/3$)
    - Větší sud: $3/3 + 1/3 = 4/3$ objemu menšího
    - $4/3$ odpovídá $360 "l"$
    - $1 "dílek" (1/3) = 360 : 4 = 90 "l"$
    - Menší sud ($3/3$): $3 dot 90 = bold(270 "litrů")$
  ],
  [
    *2. Cesta přes rovnici (neznámá $x$):*
    - Menší sud (za „než“) $= x$
    - Větší sud $= x + 1/3 x$
    $ x + 1/3 x = 360 quad | dot 3 \
      3x + x = 1080 \
      4x = 1080 arrow bold(x = 270 "litrů") $
  ]
)

#v(10pt)
#rect(fill: luma(248), stroke: 1pt + luma(215), inset: 8pt, radius: 4pt, width: 100%)[
  #text(size: 0.9em)[
    *Pointa:* U jednoduché úlohy stačí dílky. Jakmile Cermat zamíchá víc podmínek, rovnice s $x$ je sázka na jistotu.
  ]
]


// ======================================================================
// 3. PŘEHLED VŠECH BLOKŮ (Všechny bloky na jednom slidu)
// ======================================================================

== Plán týmové práce (Bloky 1–3)

#set text(size: 13.5pt)
#set par(leading: 0.65em)

#grid(
  columns: (1fr, 1fr, 1.05fr),
  gutter: 10pt,
  [
    #task-box("Blok 1: Zlomky " + sym.arrow + " Rovnice")[
      *1. Bunda:* Zlevněná stojí $1 200 "Kč"$, což je o pětinu méně, než původní cena. Původní cena?

      *2. Sad:*
      - _Po:_ o $1/3$ méně J než H. Hrušek sklidili $180 "kg"$. Jablek v Po?
      - _Út:_ J + H celkem $210 "kg"$. Hrušek o $1/3$ méně než J. Jablek v Út?

      *⚡ Bonus:* $3/8$ florbal, $1/4$ volejbal. Florbalistů o 15 více. Počet členů?
    ]
  ],
  [
    #task-box("Blok 2: Technický audit")[
      *Rovnice A:*
      $ (3x - 1)/2 - (x - 3)/4 = 4 $

      *Rovnice B:*
      $ (2(x - 1))/3 - (3x + 1)/6 = x - 2 $

      *Rovnice C:*
      $ 0.5x - (2x - 1)/3 = 1 - (x + 2)/2 $
    ]
  ],
  [
    #task-box("Blok 3: Slovní úlohy & Brigáda")[
      *1. Bedny:* 3 bedny váží celkem $125 "kg"$. Druhá je o $15 "kg"$ těžší než první, třetí váží $3/4$ první. Váha každé?

      *2. Brigáda:* Adam $1/3$ celku $+ 100 "Kč"$. Bára $1/2$ zbytku $+ 50 "Kč"$. Na Cyrila zbylo $250 "Kč"$. Celá odměna?

      *⚡ Bonus:* V 1. skladu $3times$ více než ve 2. Po $-30$ a $+10$ stejně. Původně v 1.?
    ]
  ]
)


// ======================================================================
// 4. BLOK 1: ZADÁNÍ (10 minut práce)
// ======================================================================

== Blok 1: Zlomky #text(fill: aqua.darken(40%))[#sym.arrow] Rovnice (10 min)

#set text(size: 15.5pt)
#set par(leading: 0.85em)

#grid(
  columns: (1fr, 1.15fr),
  gutter: 14pt,
  [
    #task-box("Úloha 8: Zlevněná bunda")[
      Zlevněná bunda stojí $1 200 "Kč"$, což je o pětinu méně, než byla její původní cena.

      _Kolik korun stála bunda původně?_
    ]

    #v(6pt)
    #task-box("⚡ Bonus: Sportovní klub", color: rgb(245, 248, 255), stroke-color: rgb(180, 205, 245))[
      Ve sportovním klubu hraje $3/8$ členů florbal a $1/4$ členů volejbal. Florbalistů je o $15$ více než volejbalistů.

      _Kolik členů má klub celkem?_
    ]
  ],
  [
    #task-box("Úloha 9: Sad")[
      V sadu sklízeli v pondělí a úterý jablka a hrušky.

      *Pondělí:* Sklidili o třetinu méně jablek než hrušek. Hrušek sklidili $180 "kg"$.

      *Úterý:* Sklidili jablek a hrušek dohromady $210 "kg"$. Hrušek přitom bylo o třetinu méně než jablek.

      #v(3pt)
      + _Kolik kg jablek sklidili v pondělí?_
      + _Kolik kg jablek sklidili v úterý? (Zvol jablka jako $x$ a sestav rovnici!)_
    ]
  ]
)


// ======================================================================
// 5. BLOK 1: KONTROLA A ŘEŠENÍ (5 minut)
// ======================================================================

== Blok 1: Kontrola a řešení

#set text(size: 16.5pt)

#grid(
  columns: (1fr, 1.15fr),
  gutter: 16pt,
  [
    *Úloha 8 (Bunda):*
    - Základ za „než“ = původní cena ($x$)
    - Zlevněná cena: $4/5 x = 1 200 arrow bold(x = 1 500 "Kč")$

    #v(10pt)
    *⚡ Bonus (Sportovní klub):*
    - Rozdíl: $3/8 x - 1/4 x = 15$
    - $1/8 x = 15 arrow bold(x = 120 "členů")$
  ],
  [
    *Úloha 9 (Sad):*
    - *Pondělí:* Základ jsou hrušky ($180 "kg"$).
      Jablek je $2/3$ ze $180 = bold(120 "kg")$.
    - *Úterý (Pozor na základ!):*
      Základ za „než“ jsou tentokrát *jablka ($x$)*!
      Hrušky: $2/3 x$. Dohromady $210 "kg"$:
      $ x + 2/3 x = 210 quad | dot 3 \
        5x = 630 arrow bold(x = 126 "kg jablek") $
      _(Dílky: $5 "dílů" = 210 arrow 1 "díl" = 42 arrow 3 dot 42 = 126 "kg"$)_
  ]
)


// ======================================================================
// 6. BLOK 2: TECHNICKÝ AUDIT ROVNIC (10 minut práce)
// ======================================================================

== Blok 2: Technický audit rovnic (10 min)

#set text(size: 15.5pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  [
    #task-box("Rovnice A (Mínus před dvojčlenem)")[
      $ (3x - 1)/2 - (x - 3)/4 = 4 $
    ]
    #v(6pt)
    #task-box("Rovnice C (Desetinné číslo + zlomky)")[
      $ 0.5x - (2x - 1)/3 = 1 - (x + 2)/2 $
    ]
  ],
  [
    #task-box("Rovnice B (Neceločíselný výsledek)")[
      $ (2(x - 1))/3 - (3x + 1)/6 = x - 2 $
    ]
    #v(6pt)
    #task-box("⚡ Bonus pro rychlé stoly (Level Boss)", color: rgb(245, 248, 255), stroke-color: rgb(180, 205, 245))[
      $ (x - 1)/2 - 2 dot (2 - x)/3 = 5/6 $
    ]
  ]
)


// ======================================================================
// 7. BLOK 2: KONTROLA A PASTI (5 minut)
// ======================================================================

== Blok 2: Kontrola a pasti

#set text(size: 14pt)
#set par(leading: 0.7em)

#grid(
  columns: (1.05fr, 1.15fr),
  gutter: 12pt,
  [
    *Rovnice A* $(dot 4)$:
    $ 2(3x - 1) - (x - 3) = 16 \
      6x - 2 - x + 3 = 16 \
      5x + 1 = 16 arrow 5x = 15 arrow bold(x = 3) $
    #text(fill: red.darken(30%), size: 0.9em)[
      *Past:* Násobit čtyřkou i pravou stranu ($4 dot 4 = 16$)!
    ]

    #v(6pt)
    *Rovnice B* $(dot 6)$:
    $ 4(x - 1) - (3x + 1) = 6x - 12 \
      4x - 4 - 3x - 1 = 6x - 12 \
      x - 5 = 6x - 12 arrow 5x = 7 arrow bold(x = 7/5 = 1.4) $
    #text(fill: aqua.darken(50%), size: 0.9em)[
      *Pozor:* Neceločíselný výsledek je u Cermatu běžný!
    ]
  ],
  [
    *Rovnice C* $(0.5x = x/2, dot 6)$:
    $ 3x - 2(2x - 1) = 6 - 3(x + 2) \
      3x - 4x + 2 = 6 - 3x - 6 \
      -x + 2 = -3x arrow 2x = -2 arrow bold(x = -1) $
    #text(fill: red.darken(30%), size: 0.9em)[
      *Past:* Nezapomenout vynásobit $1$ šestkou ($= 6$)!
    ]

    #v(6pt)
    *⚡ Bonus* $(dot 6)$:
    $ 3(x - 1) - 4(2 - x) = 5 \
      3x - 3 - 8 + 4x = 5 arrow 7x = 16 arrow bold(x = 16/7) $
  ]
)


// ======================================================================
// 8. BLOK 3: SLOVNÍ ÚLOHY NA ROVNICE & BRIGÁDA (10 minut)
// ======================================================================

== Blok 3: Slovní úlohy & Brigáda (10 min)

#set text(size: 15.5pt)
#set par(leading: 0.85em)

#grid(
  columns: (1.1fr, 1.25fr),
  gutter: 14pt,
  [
    #task-box("Úloha 1: Tři bedny")[
      Tři bedny váží dohromady $125 "kg"$.

      Druhá bedna je o $15 "kg"$ těžší než první bedna. Třetí bedna váží $3/4$ toho, co váží první bedna.

      _Kolik kilogramů váží každá bedna?_
    ]

    #v(6pt)
    #task-box("⚡ Bonus: Sklady", color: rgb(245, 248, 255), stroke-color: rgb(180, 205, 245))[
      V 1. skladu bylo $3times$ více krabic než ve 2. skladu. Když z 1. odvezli $30$ krabic a do 2. přivezli $10$ krabic, bylo v obou stejně.

      _Kolik krabic bylo v 1. skladu původně?_
    ]
  ],
  [
    #task-box("Úloha 2: Odměna za brigádu (DÚ)")[
      Tři kamarádi – Adam, Bára a Cyril – si dělili odměnu za brigádu:

      - *Adam* si vzal $1/3$ z celé částky a k tomu navíc $100 "Kč"$.
      - *Bára* si vzala $1/2$ ze zbytku peněz a k tomu navíc $50 "Kč"$.
      - Na *Cyrila* zbylo posledních $250 "Kč"$.

      #v(2pt)
      _Kolik korun činila celková odměna?_ \
      _(Kdo měl doma, vysvětlí týmu!)_
    ]
  ]
)


// ======================================================================
// 9. BLOK 3: KONTROLA A ROZBOR (5 minut)
// ======================================================================

== Blok 3: Kontrola a řešení

#set text(size: 15.5pt)

#grid(
  columns: (1.05fr, 1.2fr),
  gutter: 14pt,
  [
    *Úloha 1 (Bedny):*
    - 1. bedna $= x$, 2. $= x + 15$, 3. $= 3/4 x$
    $ x + (x + 15) + 3/4 x = 125 \
      2x + 3/4 x = 110 quad | dot 4 \
      11x = 440 arrow bold(x = 40 "kg") $
    *Váhy:* $bold(40 "kg"), bold(55 "kg"), bold(30 "kg")$

    #v(6pt)
    *⚡ Bonus (Sklady):*
    $ 3x - 30 = x + 10 arrow 2x = 40 arrow x = 20 \
      "1. sklad:" 3 dot 20 = bold(60 "krabic") $
  ],
  [
    *Úloha 2 (Brigáda – Zpětný chod):*
    - *Po Adamovi:* Bára vzala $1/2$ zbytku $+ 50 "Kč"$.
      Zbylo Cyrilovi $250 "Kč"$.
      Tedy $1/2$ zbytku $= 250 + 50 = 300 "Kč"$.
      *Zbytek po Adamovi:* $300 dot 2 = bold(600 "Kč")$.

    - *Před Adamem:* Adam vzal $1/3$ celku $+ 100 "Kč"$.
      Zbylé $2/3$ celku pokrývají stovku $+ 600 "Kč"$:
      $2/3 x = 600 + 100 = 700 "Kč"$
      $1/3 x = 350 "Kč" arrow bold(x = 1 050 "Kč")$
  ]
)


// ======================================================================
// 10. EXIT TICKET (55–60 min)
// ======================================================================

== Exit Ticket: Vstupenka ze dveří (3 min)

#set text(size: 17pt)

#grid(
  columns: (1.1fr, 1fr),
  gutter: 16pt,
  [
    #task-box("1. Jen sestav rovnici (nepočítej!)")[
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

#v(0.6em)
#grid(
  columns: (1.1fr, 1fr),
  gutter: 16pt,
  [
    *Správná rovnice:* \
    $x + (x + 40) + 1/2 x = 500$
  ],
  [
    *Správné řešení:* \
    $3(x + 1) - 2(x - 2) = 12 \
    3x + 3 - 2x + 4 = 12 \
    x + 7 = 12 arrow bold(x = 5)$ \
    #text(size: 0.8em)[
      - $x = 13 arrow$ chyba v mínus před zlomkem
      - $x = -5 arrow$ nevynásobená pravá strana
    ]
  ]
)
