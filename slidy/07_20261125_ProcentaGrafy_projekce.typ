#import "board_template.typ": *

#show: board-slides.with(
  font-size: 19.5pt,
)

// Izometrické kreslení těles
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

// Výseč koláčového grafu
#let pie-slice(cx, cy, r, start-deg, end-deg, fill: white, stroke: 1.1pt + black) = {
  let steps = calc.max(14, int(calc.abs(end-deg - start-deg) / 2))
  let pts = ((cx, cy),)
  for i in range(steps + 1) {
    let a = (start-deg + (end-deg - start-deg) * i / steps) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  place(top + left, polygon(fill: fill, stroke: stroke, ..pts))
}

#let pie-label(cx, cy, r, mid-deg, frac, body) = {
  let a = mid-deg * 1deg
  let lx = cx + frac * r * calc.cos(a)
  let ly = cy + frac * r * calc.sin(a)
  let bw = 2.4cm
  let bh = 1.2cm
  place(
    top + left,
    dx: lx - bw / 2,
    dy: ly - bh / 2,
    box(width: bw, height: bh, align(center + horizon, body)),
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
// 2. ROZCVIČKA
// ======================================================================

== Rozcvička

#[
  #set text(size: 16pt)
  #set par(leading: 0.72em)

  #grid(
    columns: (0.9fr, 1.3fr),
    gutter: 16pt,
    [
      #task-box("1. Převody")[
        - $20thin\% =$ #h(6pt) $dots$ #text(size: 13pt, fill: luma(90))[(zlomek)]
        - $1/4 =$ #h(6pt) $dots thin\%$
        - $4thin\% =$ #h(6pt) $dots$ #text(size: 13pt, fill: luma(90))[(zlomek)]
        - $0","15 =$ #h(6pt) $dots thin\%$
      ]
    ],
    [
      #task-box("2. Procvičení z minula")[
        *a)* Tenisky stojí *po slevě $25thin\%$* přesně 1~800~Kč. Jaká byla původní cena?
        #v(6pt)
        *b)* Z částky 500~Kč utratím dopoledne $20thin\%$ a odpoledne $50thin\%$ *ze zbytku*. Kolik korun zbylo?
      ]
    ],
  )

  #pause

  #v(0.7em)
  #grid(
    columns: (0.9fr, 1.3fr),
    gutter: 16pt,
    [
      *Řešení 1:* \
      $20thin\% = bold(1/5)$ #h(12pt) $1/4 = bold(25thin\%)$ \
      $4thin\% = bold(1/25)$ #h(10pt) $0","15 = bold(15thin\%)$
    ],
    [
      *Řešení 2:*
      - *a)* Cena po slevě je $75thin\%$ ($0","75$): $1 thin 800 : 0","75 = bold(2 thin 400 "Kč")$
      - *b)* Zbytek po dopoledni $400 "Kč"$, pak polovina $arrow bold(200 "Kč")$
    ],
  )
]

// ======================================================================
// 3. BLOK 1 – ZADÁNÍ
// ======================================================================

== Blok 1 #text(size: 14pt, weight: "regular", fill: luma(120))[_(nápověda: základ je hodnota za slovem „než“)_]

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.62em)

  #grid(
    columns: (1fr, 1.15fr),
    gutter: 14pt,
    [
      #task-box("1.1 Porovnání částek (A = 160 Kč, B = 200 Kč)")[
        *a)* O kolik % je $B$ větší *než $A$*? \
        *b)* O kolik % je $A$ menší *než $B$*?
      ]
    ],
    [
      #task-box("1.2 Čtverce K a L")[
        #grid(
          columns: (1fr, auto),
          gutter: 10pt,
          align: horizon,
          [
            Čtverec $K$ má stranu $4 "cm"$, čtverec $L$ má stranu $5 "cm"$.
            #v(4pt)
            *a)* O kolik % je obvod $L$ větší *než obvod $K$*? \
            *b)* O kolik % je obsah $K$ menší *než obsah $L$*?
          ],
          [
            #box(width: 3.4cm, height: 2.2cm)[
              #place(top + left, dx: 0.05cm, dy: 0.32cm, rect(width: 1.24cm, height: 1.24cm, fill: luma(244), stroke: 1.1pt + black))
              #place(top + left, dx: 0.50cm, dy: 0.76cm, text(size: 12pt, weight: "bold")[K])
              #place(top + left, dx: 0.22cm, dy: 1.66cm, text(size: 10.5pt)[4 cm])

              #place(top + left, dx: 1.65cm, dy: 0.01cm, rect(width: 1.55cm, height: 1.55cm, fill: aqua.lighten(82%), stroke: 1.1pt + black))
              #place(top + left, dx: 2.28cm, dy: 0.62cm, text(size: 12pt, weight: "bold")[L])
              #place(top + left, dx: 2.04cm, dy: 1.66cm, text(size: 10.5pt)[5 cm])
            ]
          ],
        )
      ]
    ],
  )

  #v(7pt)
  #task-box("1.3 Tělesa z kvádrů (základní kvádr 2 × 1 × 1 cm, otvor v C: 1 × 1 × 1 cm)")[
    #grid(
      columns: (1.05fr, 1fr),
      gutter: 14pt,
      align: horizon,
      [
        #box(width: 100%, height: 4.15cm)[
          #let s = 0.41cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.25cm, 0.72cm)
          #place(top + left, dx: 0.3cm, dy: 1.46cm, text(size: 9.8pt, weight: "bold")[Zákl. kvádr])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 5.1cm, 0.52cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 5.1cm, 0.52cm)
          #place(top + left, dx: 4.95cm, dy: 1.62cm, text(size: 11pt, weight: "bold")[A])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.55cm, 2.32cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 1.55cm, 2.32cm)
          #draw-cuboid(0, 2, 0, 2, 3, 1, s, 1.55cm, 2.32cm)
          #place(top + left, dx: 1.30cm, dy: 3.65cm, text(size: 11pt, weight: "bold")[B])

          #let oxC = 5.65cm
          #let oyC = 2.42cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
          #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
          #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
          #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
          #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
          #place(top + left, dx: 5.50cm, dy: 3.80cm, text(size: 11pt, weight: "bold")[C])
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
// 4. BLOK 1 – VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#[
  #set text(size: 16pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.85em)

  #grid(
    columns: (1fr, 1.05fr, 1.25fr),
    gutter: 16pt,
    [
      *1.1 Částky:*
      - *a)* $40/160 = 1/4 = bold(25thin\%)$
      - *b)* $40/200 = 1/5 = bold(20thin\%)$
    ],
    [
      *1.2 Čtverce:*
      - *a)* Obvody 16 a 20 cm: \
        $4/16 = bold(25thin\%)$
      - *b)* Obsahy 16 a $25 "cm"^2$: \
        $9/25 = bold(36thin\%)$
    ],
    [
      *1.3 Tělesa A, B, C:* \
      Počet kvádrů: $A=2, B=3, C=5$
      - *1.* $(3 - 2)/2 = 1/2 = bold(50thin\%)$ $arrow$ *E*
      - *2.* $(5 - 3)/5 = 2/5 = bold(40thin\%)$ $arrow$ *D*
      - *3.* Otvor $= 1 thin "cm"^3$, $C = 10 thin "cm"^3$: \
        $1/10 = bold(10thin\%)$ $arrow$ *A*
    ],
  )
]

// ======================================================================
// 5. BLOK 2 – ZADÁNÍ
// ======================================================================

== Blok 2 #text(size: 14pt, weight: "regular", fill: luma(120))[_(nápověda: když chybí konkrétní hodnota, dosaď si 100)_]

#[
  #set text(size: 14.2pt)
  #set par(leading: 0.62em)

  #grid(
    columns: (1fr, 1.05fr),
    gutter: 14pt,
    [
      #task-box("2.1 Porovnání částek")[
        Petr má o $25thin\%$ více peněz než Pavel. \
        *a)* Zvol si, že Pavel má $100 "Kč"$. Kolik má Petr? \
        *b)* O kolik % má Pavel méně peněz než Petr?
      ]
    ],
    [
      #task-box("2.2 Autobus A ⇄ B")[
        Zpáteční cesta trvala o $20thin\%$ kratší dobu než cesta tam. \
        _O kolik % byla doba cesty tam delší než doba zpáteční cesty?_
      ]
    ],
  )

  #v(8pt)
  #task-box("2.3 Neúplná tabulka – Prodej kol")[
    #table(
      columns: (auto, 1fr, 1fr, 1.55fr, 1fr),
      align: center + horizon,
      stroke: 0.85pt + black,
      fill: (_, y) => if y == 0 { aqua.lighten(88%) } else { none },
      inset: (x: 7pt, y: 6.5pt),
      [*Období*], [*Horská (ks)*], [*Ostatní (ks)*], [*Celkem (ks)*], [*Podíl horských*],
      [*Jaro*], [80], [?], [?], [$40thin\%$],
      [*Léto*], [?], [?], [_(o $25thin\%$ více než na jaře)_], [$36thin\%$],
    )
    #v(4pt)
    *a)* Kolik všech kol dohromady prodal obchod na jaře a kolik v létě? \
    *b)* O kolik kusů více horských kol prodal obchod v létě než na jaře? \
    *c)* O kolik procent vzrostl prodej horských kol v létě oproti jaru?
  ]
]

// ======================================================================
// 6. BLOK 2 – VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#[
  #set text(size: 15.5pt)
  #set par(leading: 0.85em)
  #set list(spacing: 0.65em)

  #grid(
    columns: (0.9fr, 1.3fr),
    gutter: 18pt,
    [
      *2.1 Peníze:*
      - *a)* Pavel $= 100$, Petr $= bold(125 "Kč")$
      - *b)* $25/125 = 1/5 = bold(20thin\%)$
      #v(8pt)
      *2.2 Autobus:*
      - Tam $= 100 "min"$, zpět $= 80 "min"$
      - $20/80 = 1/4 = bold(25thin\%)$
    ],
    [
      *2.3 Prodej kol:*
      #table(
        columns: (auto, 1fr, 1fr, 1fr, 1fr),
        align: center + horizon,
        stroke: 0.75pt + black,
        fill: (_, y) => if y == 0 { aqua.lighten(88%) } else { none },
        inset: (x: 5pt, y: 5pt),
        [], [*Horská*], [*Ostatní*], [*Celkem*], [*Podíl*],
        [*Jaro*], [80], [*120*], [*200*], [$40thin\%$],
        [*Léto*], [*90*], [*160*], [*250*], [$36thin\%$],
      )
      - *a)* Jaro: *200 ks*, léto: *250 ks*
      - *b)* $90 - 80 = bold(10 "horských kol")$
      - *c)* $10/80 = 1/8 = bold(12","5thin\%)$ #text(size: 0.85em, fill: luma(90))[_(ne $40 - 36$)_]
    ],
  )
]

// ======================================================================
// 7. BLOK 3 – GRAF 3.1 A 3.2
// ======================================================================

== Blok 3: Grafy (3.1 a 3.2) #text(size: 14pt, weight: "regular", fill: luma(120))[_(čtení dat z grafů)_]

#[
  #set text(size: 13.8pt)
  #set par(leading: 0.60em)

  #grid(
    columns: (1fr, 1.08fr),
    gutter: 14pt,
    [
      #task-box("3.1 Anketa sportů (plavání = 18 žáků)")[
        #align(center)[
          #box(width: 5.2cm, height: 4.8cm)[
            #let cx = 2.6cm
            #let cy = 2.4cm
            #let r = 2.2cm
            #pie-slice(cx, cy, r, -90, 36, fill: aqua.lighten(60%))
            #pie-slice(cx, cy, r, 36, 126, fill: aqua.lighten(84%))
            #pie-slice(cx, cy, r, 126, 180, fill: aqua.lighten(38%))
            #pie-slice(cx, cy, r, 180, 270, fill: white)

            #pie-label(cx, cy, r, -27, 0.56)[#text(size: 10.5pt)[*Fotbal*\ 35 %]]
            #pie-label(cx, cy, r, 81, 0.57)[#text(size: 10.5pt)[*Basket.*\ 25 %]]
            #pie-label(cx, cy, r, 153, 0.58)[#text(size: 9.6pt)[*Plavání*\ 15 %]]
            #pie-label(cx, cy, r, 225, 0.56)[#text(size: 10.5pt)[*Ostatní*\ *? %*]]
          ]
        ]
        *a)* Kolik % tvoří „Ostatní sporty“? \
        *b)* Kolik žáků se zúčastnilo celkem? \
        *c)* O kolik žáků více zvolilo fotbal než ostatní?
      ]
    ],
    [
      #task-box("3.2 Návštěvnost muzea")[
        #align(center)[
          #box(width: 6.6cm, height: 4.4cm)[
            #let x0 = 1.05cm
            #let y0 = 3.75cm
            #let gw = 5.3cm
            #let dy = 0.48cm
            #for i in range(8) {
              let yy = y0 - i * dy
              let val = i * 50
              place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 1.1pt + black } else { 0.5pt + luma(195) }))
              place(top + left, dx: 0cm, dy: yy - 0.18cm, box(width: 0.92cm, align(right, text(size: 10pt, fill: luma(60))[#val])))
            }
            #place(top + left, line(start: (x0, y0), end: (x0, y0 - 7.35 * dy), stroke: 1.1pt + black))
            #place(top + left, dx: x0 + 0.50cm, dy: y0 - 5 * dy, rect(width: 1.0cm, height: 5 * dy, fill: aqua.lighten(72%), stroke: 0.9pt + black))
            #place(top + left, dx: x0 + 2.15cm, dy: y0 - 7 * dy, rect(width: 1.0cm, height: 7 * dy, fill: aqua.lighten(45%), stroke: 0.9pt + black))
            #place(top + left, dx: x0 + 3.80cm, dy: y0 - 4 * dy, rect(width: 1.0cm, height: 4 * dy, fill: aqua.lighten(85%), stroke: 0.9pt + black))
            #place(top + left, dx: x0 + 0.35cm, dy: y0 + 0.12cm, box(width: 1.3cm, align(center, text(size: 10.5pt)[Pátek])))
            #place(top + left, dx: x0 + 2.00cm, dy: y0 + 0.12cm, box(width: 1.3cm, align(center, text(size: 10.5pt)[Sobota])))
            #place(top + left, dx: x0 + 3.65cm, dy: y0 + 0.12cm, box(width: 1.3cm, align(center, text(size: 10.5pt)[Neděle])))
          ]
        ]
        #v(6pt)
        *a)* O kolik % byla návštěvnost v sobotu vyšší než v pátek? \
        *b)* Kolik % ze všech návštěvníků za všechny tři dny přišlo v neděli?
      ]
    ],
  )
]

// ======================================================================
// 8. BLOK 3 – GRAF 3.3 (NEÚPLNÝ SLOUPCOVÝ GRAF)
// ======================================================================

== Blok 3: Neúplný sloupcový graf (3.3)

#[
  #set text(size: 15pt)
  #set par(leading: 0.68em)

  #task-box("3.3 Výběr SŠ (technickou školu si vybralo přesně 20 % všech dotázaných)")[
    #grid(
      columns: (auto, 1fr),
      gutter: 18pt,
      align: horizon,
      [
        #box(width: 7.8cm, height: 5.6cm)[
          #let x0 = 1.0cm
          #let y0 = 4.85cm
          #let gw = 6.5cm
          #let dy = 0.80cm
          #for i in range(6) {
            let yy = y0 - i * dy
            let val = i * 15
            place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 1.1pt + black } else { 0.5pt + luma(195) }))
            place(top + left, dx: 0cm, dy: yy - 0.18cm, box(width: 0.84cm, align(right, text(size: 11pt, fill: luma(60))[#val])))
          }
          #place(top + left, line(start: (x0, y0), end: (x0, y0 - 5.35 * dy), stroke: 1.1pt + black))
          #place(top + left, dx: x0 + 0.40cm, dy: y0 - 4 * dy, rect(width: 1.05cm, height: 4 * dy, fill: aqua.lighten(52%), stroke: 0.95pt + black))
          #place(top + left, dx: x0 + 1.95cm, dy: y0 - 3 * dy, rect(width: 1.05cm, height: 3 * dy, fill: aqua.lighten(72%), stroke: 0.95pt + black))
          #place(top + left, dx: x0 + 3.50cm, dy: y0 - 2.45 * dy, rect(width: 1.05cm, height: 2.45 * dy, fill: luma(248), stroke: (paint: luma(80), thickness: 1.1pt, dash: "dashed")))
          #place(top + left, dx: x0 + 3.50cm, dy: y0 - 1.55 * dy, box(width: 1.05cm, align(center, text(size: 18pt, weight: "bold", fill: luma(70))[?])))
          #place(top + left, dx: x0 + 5.05cm, dy: y0 - 1 * dy, rect(width: 1.05cm, height: 1 * dy, fill: aqua.lighten(86%), stroke: 0.95pt + black))

          #place(top + left, dx: x0 + 0.18cm, dy: y0 + 0.14cm, box(width: 1.5cm, align(center, text(size: 11pt)[Gymn.])))
          #place(top + left, dx: x0 + 1.73cm, dy: y0 + 0.14cm, box(width: 1.5cm, align(center, text(size: 11pt)[Ekonom.])))
          #place(top + left, dx: x0 + 3.28cm, dy: y0 + 0.14cm, box(width: 1.5cm, align(center, text(size: 11pt)[Techn. *?*])))
          #place(top + left, dx: x0 + 4.83cm, dy: y0 + 0.14cm, box(width: 1.5cm, align(center, text(size: 11pt)[Učiliště])))
        ]
      ],
      [
        *a)* Kolik deváťáků se ankety zúčastnilo celkem a jakou hodnotu má chybějící sloupec?
        #v(10pt)
        *b)* O kolik procent méně žáků si vybralo ekonomickou školu než gymnázium?
        #v(10pt)
        *c)* Kolik procent ze všech dotázaných deváťáků si vybralo ekonomickou školu?
      ],
    )
  ]
]

// ======================================================================
// 9. BLOK 3 – VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#[
  #set text(size: 15.5pt)
  #set par(leading: 0.92em)
  #set list(spacing: 0.75em)

  #grid(
    columns: (1fr, 1fr, 1.25fr),
    gutter: 16pt,
    [
      *3.1 Anketa sportů:*
      - *a)* $100 - 75 = bold(25thin\%)$
      - *b)* $18 : 0","15 = bold(120 "žáků")$
      - *c)* $35thin\% - 25thin\% = 10thin\%$ \
        $10thin\%$ ze $120 = bold(12 "žáků")$
    ],
    [
      *3.2 Muzeum:*
      - *a)* $(350 - 250)/250 =$ \
        $100/250 = bold(40thin\%)$
      - *b)* Celkem $800$: \
        $200/800 = bold(25thin\%)$
    ],
    [
      *3.3 Výběr SŠ:*
      - *a)* Známé $= 120 = 80thin\%$ \
        Celkem $= 120 : 0","8 = bold(150 "žáků")$ \
        Technická $= bold(30 "žáků")$
      - *b)* $(60 - 45)/60 = bold(25thin\%)$
      - *c)* $45/150 = bold(30thin\%)$
    ],
  )
]

// ======================================================================
// 10. ZÁVĚR (VSTUPENKA ZE DVEŘÍ)
// ======================================================================

== Vstupenka ze dveří

#[
  #set text(size: 16pt)

  #grid(
    columns: (1.1fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1.")[
        V grafu chybí údaj pro čtvrtek, který tvoří přesně $25thin\%$ všech prodaných lístků za týden. Ostatní dny dohromady = $60$ lístků. \
        _Kolik lístků se prodalo ve čtvrtek?_
      ]
    ],
    [
      #task-box("2.")[
        Anna má o $20thin\%$ méně peněz než Bára. \
        _O kolik procent má Bára více peněz než Anna?_
      ]
    ],
  )

  #pause

  #v(0.8em)
  #grid(
    columns: (1.1fr, 1fr),
    gutter: 16pt,
    [
      *Řešení 1:* \
      $60 = 75thin\%$ ($3/4$) celku \
      čtvrtek $= 25thin\%$ ($1/4$) $= 60 : 3 = bold(20 "lístků")$
    ],
    [
      *Řešení 2:* \
      Bára $= 100$, Anna $= 80$ \
      $20/80 = 1/4 = bold(25thin\%)$
    ],
  )
]
