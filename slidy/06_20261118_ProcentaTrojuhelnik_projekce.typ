#import "board_template.typ": *

#show: board-slides.with(
  font-size: 20pt,
)

// Pomocná funkce pro izometrické kreslení těles (Blok 3 – úloha 3.3)
#let iso-proj(x, y, z, s) = (
  (x - y) * 0.866 * s,
  (x + y) * 0.5 * s - z * s,
)

#let draw-cuboid(x0, y0, z0, x1, y1, z1, s, ox, oy) = {
  let p(x, y, z) = {
    let (px, py) = iso-proj(x, y, z, s)
    (ox + px, oy + py)
  }
  place(top + left, polygon(
    fill: luma(248),
    stroke: 0.9pt + black,
    p(x0, y0, z1), p(x1, y0, z1), p(x1, y1, z1), p(x0, y1, z1),
  ))
  place(top + left, polygon(
    fill: luma(200),
    stroke: 0.9pt + black,
    p(x1, y0, z0), p(x1, y1, z0), p(x1, y1, z1), p(x1, y0, z1),
  ))
  place(top + left, polygon(
    fill: luma(226),
    stroke: 0.9pt + black,
    p(x0, y1, z0), p(x1, y1, z0), p(x1, y1, z1), p(x0, y1, z1),
  ))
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
// 2. ROZCVIČKA
// ======================================================================

== Rozcvička

#[
  #set text(size: 16.5pt)
  #set par(leading: 0.72em)

  #grid(
    columns: (0.85fr, 1.35fr),
    gutter: 18pt,
    [
      #task-box("1. Rovnice")[
        #v(0.3em)
        #align(center)[$ x - (3x - 2)/4 = 2 $]
        #v(0.3em)
      ]
    ],
    [
      #task-box("2. Pracovní převlek procent")[
        #v(2pt)
        #table(
          columns: (auto, 1fr, 1fr, 1fr, 1fr),
          align: center + horizon,
          stroke: 0.7pt + black,
          inset: (x: 5pt, y: 6pt),
          [*Procenta*], [$25thin\%$], [$dots thin\%$], [$4thin\%$], [$dots thin\%$],
          [*Des. číslo*], [$0","25$], [$0","05$], [$dots$], [$dots$],
          [*Zlomek*], [$dots$], [$1/20$], [$dots$], [$2/5$],
        )
      ]
    ],
  )

  #pause

  #v(0.7em)
  #grid(
    columns: (0.85fr, 1.35fr),
    gutter: 18pt,
    [
      *Řešení 1:* \
      $4x - (3x - 2) = 8$ \
      $x + 2 = 8 arrow bold(x = 6)$
    ],
    [
      *Řešení 2:* \
      - A: $25thin\% = 0","25 = bold(1/4)$
      - B: $bold(5thin\%) = 0","05 = 1/20$
      - C: $4thin\% = bold(0","04) = bold(1/25)$
      - D: $bold(40thin\%) = bold(0","4) = 2/5$
    ],
  )
]

// ======================================================================
// 3. VÝPOČETNÍ TROJÚHELNÍK
// ======================================================================

== Výpočetní trojúhelník na procenta

#[
  #set text(size: 16.5pt)
  #set par(leading: 0.78em)

  _„Z $200$ sedadel v kině je $60$ obsazených, což je $30thin\%$ ($0","3$ nebo $3/10$).“_

  #v(0.5em)
  #grid(
    columns: (auto, 1fr),
    gutter: 24pt,
    align: horizon,
    [
      #box(width: 8.0cm, height: 5.0cm)[
        #place(top + left, polygon(
          fill: white,
          stroke: 1.4pt + black,
          (4.0cm, 0cm), (0cm, 4.95cm), (8.0cm, 4.95cm),
        ))
        #place(top + left, line(start: (1.98cm, 2.5cm), end: (6.02cm, 2.5cm), stroke: 1.2pt + black))
        #place(top + left, dx: 2.5cm, dy: 1.25cm, box(width: 3.0cm, align(center)[
          #text(size: 15pt, weight: "bold")[ČÁST] \
          #text(size: 12pt, fill: aqua.darken(60%))[*60*]
        ]))
        #place(top + left, dx: 0.85cm, dy: 3.35cm, box(width: 2.6cm, align(center)[
          #text(size: 14pt, weight: "bold")[CELEK] \
          #text(size: 12pt, fill: aqua.darken(60%))[*200*]
        ]))
        #place(top + left, dx: 4.35cm, dy: 3.25cm, box(width: 2.7cm, align(center)[
          #text(size: 14pt, weight: "bold")[PODÍL] \
          #text(size: 11pt, fill: aqua.darken(60%))[*0,3* _(nebo $3/10$)_]
        ]))
        #place(top + left, dx: 3.65cm, dy: 3.42cm, box(width: 0.7cm, align(center)[
          #text(weight: "bold", size: 22pt)[$times$]
        ]))
      ]
    ],
    [
      *1. Hledám ČÁST:* $60 = 200 dot 0","3$ \
      *2. Hledám CELEK:* $200 = 60 : 0","3 = 60 : 3/10$ \
      *3. Hledám PODÍL:* $60/200 = 3/10 = 30thin\%$

      #pause
      #v(0.6em)
      #task-box("Dvě pravidla")[
        - *Pracovní převlek:* Procenta píšeme jako $0","3$ nebo $3/10$.
        - *Shoda:* Cena po slevě nahoře $=$ zbylá % dole. \
          Otázka *„o kolik % … NEŽ …“* $arrow "Rozdíl" / "za slovem NEŽ"$.
      ]
    ],
  )
]

// ======================================================================
// 4. BLOK 1 – ZADÁNÍ
// ======================================================================

== Blok 1: Zadání

#[
  #set text(size: 15pt)
  #set par(leading: 0.65em)
  #set list(spacing: 0.45em)

  #grid(
    columns: (1fr, 1.05fr),
    gutter: 14pt,
    [
      #task-box("1.1 Tři směry")[
        *a)* $30thin\%$ z $250 "Kč"$ #h(10pt) *b)* $15thin\%$ ze $160 "m"$ \
        *c)* $24 "žáků"$ je $30thin\%$ celku. Celek? \
        *d)* $15 "míst"$ je $4thin\%$ ($1/25$) celku. Celek? \
        *e)* Kolik % z $80 "l"$ je $20 "l"$? \
        *f)* Kolik % z $300 "Kč"$ je $45 "Kč"$?
      ]
      #v(8pt)
      #task-box("1.2 Horské kolo")[
        *a)* Sleva $20thin\%$ činila 1~800~Kč. Původní cena? \
        *b)* Kolo stojí *po slevě* $20thin\%$ přesně 9~600~Kč. Původní cena?
      ]
    ],
    [
      #task-box("1.3 Parkoviště (Cermat úloha)")[
        Na parkovišti je 15~míst vyhrazeno pro zásobování. Zatímco loni tato místa představovala jednu dvacetinu celkové kapacity parkoviště, letos díky rozšíření parkoviště představují tato místa pouze $4thin\%$ celkové kapacity.

        #v(5pt)
        _O kolik parkovacích míst se díky rozšíření parkoviště zvětšila jeho celková kapacita?_

        #v(6pt)
        *A)* o 25~míst #h(12pt) *B)* o 50~míst \
        *C)* o 75~míst #h(12pt) *D)* o 125~míst \
        *E)* o jiný počet míst
      ]
    ],
  )
]

// ======================================================================
// 5. BLOK 1 – VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#[
  #set text(size: 16.5pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #grid(
    columns: (1fr, 1fr, 1.15fr),
    gutter: 16pt,
    [
      *1.1 Tři směry:*
      - *a)* $250 dot 0","3 = bold(75 "Kč")$
      - *b)* $160 dot 0","15 = bold(24 "m")$
      - *c)* $24 : 0","3 = bold(80 "žáků")$
      - *d)* $15 : 1/25 = bold(375 "míst")$
      - *e)* $20/80 = 1/4 = bold(25thin\%)$
      - *f)* $45/300 = 15/100 = bold(15thin\%)$
    ],
    [
      *1.2 Horské kolo:*
      - *a)* Sleva $1 thin 800$ je $20thin\%$ ($0","2$): \
        $1 thin 800 : 0","2 = bold(9 thin 000 "Kč")$
      - *b)* Cena $9 thin 600$ je *80 %* ($0","8$): \
        $9 thin 600 : 0","8 = bold(12 thin 000 "Kč")$
    ],
    [
      *1.3 Parkoviště:*
      - Loni ($1/20$): \
        $15 : 1/20 = 300 "míst"$
      - Letos ($4thin\% = 1/25$): \
        $15 : 1/25 = 375 "míst"$
      - Rozdíl: $375 - 300 =$ \
        *o 75 míst* $arrow$ *C*
    ],
  )
]

// ======================================================================
// 6. BLOK 2 – ZADÁNÍ
// ======================================================================

== Blok 2: Zadání

#[
  #set text(size: 15pt)
  #set par(leading: 0.65em)
  #set list(spacing: 0.45em)

  #grid(
    columns: (1fr, 1.05fr),
    gutter: 14pt,
    [
      #task-box("2.1 Z částky 1 000 Kč")[
        *a)* Dopoledne utratím $20thin\%$ *z původní částky* a odpoledne dalších $30thin\%$ *z původní částky*. \
        *b)* Dopoledne utratím $20thin\%$ a odpoledne $30thin\%$ *ze zbytku*. \
        _Kolik % původní částky zbylo a kolik je to Kč?_
      ]
      #v(8pt)
      #task-box("2.3 Zimní bunda")[
        Bunda stála 2~000~Kč. V říjnu ji zdražili o $20thin\%$, po Vánocích novou cenu zlevnili o $25thin\%$. \
        *a)* Cena po slevě? \
        *b)* O kolik % je nižší než původní cena?
      ]
    ],
    [
      #task-box("2.2 Vypočítej celek")[
        *a) Kniha:* Klára přečetla v pondělí $35thin\%$ knihy a v úterý $2/5$ *celé knihy*. Do konce jí zbývá 50~stran. Kolik stran má celá kniha?

        #v(8pt)
        *b) Nádrž:* Z plné nádrže odčerpali dopoledne $40thin\%$ vody a odpoledne $2/3$ *ze zbytku*. Zůstalo 120~l vody. Kolik litrů bylo v nádrži původně?
      ]
    ],
  )
]

// ======================================================================
// 7. BLOK 2 – VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#[
  #set text(size: 16.5pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #grid(
    columns: (1fr, 1.1fr, 1fr),
    gutter: 16pt,
    [
      *2.1 Sčítání vs. násobení:*
      - *a) Z celku:* \
        $20thin\% + 30thin\% = 50thin\%$ \
        zbylo $bold(50thin\% = 500 "Kč")$
      - *b) Ze zbytku:* \
        $0","8 dot 0","7 = 0","56$ \
        zbylo $bold(56thin\% = 560 "Kč")$
    ],
    [
      *2.2 Celek:*
      - *a) Kniha* _(sčítáme)_: \
        $35thin\% + 40thin\% = 75thin\%$ \
        zbývá $25thin\% = 1/4$ \
        $50 : 1/4 = bold(200 "stran")$
      - *b) Nádrž* _(násobíme)_: \
        zbytek $3/5$, zůstala $1/3$ z něj: \
        $1/3 dot 3/5 = 1/5$ \
        $120 : 1/5 = bold(600 "litrů")$
    ],
    [
      *2.3 Zimní bunda:*
      - *a)* $2 thin 000 dot 1","2 = 2 thin 400 "Kč"$ \
        $2 thin 400 dot 0","75 = bold(1 thin 800 "Kč")$
      - *b)* Pokles o 200~Kč: \
        $200 / (2 thin 000) = bold(10thin\%)$ \
        #text(size: 0.85em)[_($1","2 dot 0","75 = 0","90$)_]
    ],
  )
]

// ======================================================================
// 8. BLOK 3 – ZADÁNÍ
// ======================================================================

== Blok 3: Zadání

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.62em)

  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    [
      #task-box("3.1 Porovnání částek (A = 160 Kč, B = 200 Kč)")[
        *a)* O kolik % je $B$ větší *než $A$*? \
        *b)* O kolik % je $A$ menší *než $B$*?
      ]
    ],
    [
      #task-box("3.2 Čtverce (K: 4 cm, L: 5 cm)")[
        *a)* O kolik % je obvod $L$ větší *než obvod $K$*? \
        *b)* O kolik % je obsah $K$ menší *než obsah $L$*?
      ]
    ],
  )

  #v(8pt)
  #task-box("3.3 Tělesa z kvádrů (základní kvádr 2 × 1 × 1 cm, otvor v C: 1 × 1 × 1 cm)")[
    #grid(
      columns: (1.05fr, 1fr),
      gutter: 14pt,
      align: horizon,
      [
        #box(width: 100%, height: 4.35cm)[
          #let s = 0.43cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.3cm, 0.72cm)
          #place(top + left, dx: 0.3cm, dy: 1.48cm, text(size: 10pt, weight: "bold")[Zákl. kvádr])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 5.2cm, 0.52cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 5.2cm, 0.52cm)
          #place(top + left, dx: 5.05cm, dy: 1.65cm, text(size: 11pt, weight: "bold")[A])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.6cm, 2.38cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 1.6cm, 2.38cm)
          #draw-cuboid(0, 2, 0, 2, 3, 1, s, 1.6cm, 2.38cm)
          #place(top + left, dx: 1.35cm, dy: 3.75cm, text(size: 11pt, weight: "bold")[B])

          #let oxC = 5.8cm
          #let oyC = 2.48cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
          #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
          #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
          #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
          #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
          #place(top + left, dx: 5.65cm, dy: 3.92cm, text(size: 11pt, weight: "bold")[C])
        ]
      ],
      [
        *1.* O kolik % větší je objem B než A? \
        *2.* O kolik % menší je objem B než C? \
        *3.* O kolik % se zvětší objem C zaplněním otvoru?
        #v(6pt)
        #text(size: 13pt)[
          *A)* 10 % #h(6pt) *B)* 25 % #h(6pt) *C)* 33 % \
          *D)* 40 % #h(6pt) *E)* 50 % #h(6pt) *F)* více než 50 %
        ]
      ],
    )
  ]
]

// ======================================================================
// 9. BLOK 3 – VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#[
  #set text(size: 16pt)
  #set par(leading: 1.0em)
  #set list(spacing: 0.9em)

  #grid(
    columns: (1fr, 1fr, 1.2fr),
    gutter: 16pt,
    [
      *3.1 Částky:*
      - *a)* $40/160 = 1/4 = bold(25thin\%)$
      - *b)* $40/200 = 1/5 = bold(20thin\%)$
    ],
    [
      *3.2 Čtverce:*
      - *a)* Obvody 16 a 20 cm: \
        $4/16 = bold(25thin\%)$
      - *b)* Obsahy 16 a $25 "cm"^2$: \
        $9/25 = bold(36thin\%)$
    ],
    [
      *3.3 Tělesa A, B, C:* \
      Počet kvádrů: $A=2, B=3, C=5$
      - *1.* $(3 - 2)/2 = 1/2 = bold(50thin\%)$ $arrow$ *E*
      - *2.* $(5 - 3)/5 = 2/5 = bold(40thin\%)$ $arrow$ *D*
      - *3.* Otvor $= 1 "cm"^3$, $C = 10 "cm"^3$: \
        $1/10 = bold(10thin\%)$ $arrow$ *A*
    ],
  )
]

// ======================================================================
// 10. ZÁVĚR (VSTUPENKA ZE DVEŘÍ)
// ======================================================================

== Vstupenka ze dveří

#[
  #set text(size: 16.5pt)

  #grid(
    columns: (0.9fr, 1.25fr),
    gutter: 16pt,
    [
      #task-box("1. Rovnice")[
        #v(0.3em)
        #align(center)[$ x - (x - 4)/3 = 6 $]
        #v(0.3em)
      ]
    ],
    [
      #task-box("2. Procenta")[
        *a)* 12~míst tvoří $5thin\%$ ($1/20$) kapacity. Celková kapacita? \
        *b)* Stavba X (8~krychlí), stavba Y (10~krychlí). O kolik % je Y větší než X?
      ]
    ],
  )

  #pause

  #v(0.9em)
  #grid(
    columns: (0.9fr, 1.25fr),
    gutter: 16pt,
    [
      *Řešení 1:* \
      $3x - (x - 4) = 18 arrow bold(x = 7)$
    ],
    [
      *Řešení 2:* \
      - *a)* $12 : 1/20 = bold(240 "míst")$
      - *b)* $(10 - 8)/8 = 2/8 = bold(25thin\%)$
    ],
  )
]
