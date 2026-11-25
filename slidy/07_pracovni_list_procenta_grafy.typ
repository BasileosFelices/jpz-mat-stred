#set page(
  paper: "a4",
  margin: (x: 11mm, y: 7.5mm),
  footer: context [
    #set text(size: 7.5pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Procenta v datech a grafech],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9pt,
  lang: "cs",
)

#set par(leading: 0.48em)
#set list(spacing: 0.35em)
#show math.equation: set text(size: 1.05em)

// CERMAT styl: ostrý černý rámeček
#let cermat-box(fill: none, stroke: 0.75pt + black, inset: (x: 8pt, y: 5pt), body) = {
  rect(
    width: 100%,
    fill: fill,
    stroke: stroke,
    inset: inset,
    radius: 0pt,
    body,
  )
}

#let dot-line(len) = box(line(length: len, stroke: (paint: luma(100), thickness: 0.5pt, dash: "dotted")))

// Izometrické kreslení kvádrů (rozměry v cm, jednotka s)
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
    stroke: 0.65pt + black,
    p(x0, y0, z1), p(x1, y0, z1), p(x1, y1, z1), p(x0, y1, z1),
  ))
  place(top + left, polygon(
    fill: luma(205),
    stroke: 0.65pt + black,
    p(x1, y0, z0), p(x1, y1, z0), p(x1, y1, z1), p(x1, y0, z1),
  ))
  place(top + left, polygon(
    fill: luma(228),
    stroke: 0.65pt + black,
    p(x0, y1, z0), p(x1, y1, z0), p(x1, y1, z1), p(x0, y1, z1),
  ))
}

// Výseč koláčového grafu (úhel ve stupních, 0° = vpravo, -90° = nahoře)
#let pie-slice(cx, cy, r, start-deg, end-deg, fill: white, stroke: 0.75pt + black) = {
  let steps = calc.max(12, int(calc.abs(end-deg - start-deg) / 2))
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
  let bw = 1.5cm
  let bh = 0.76cm
  place(
    top + left,
    dx: lx - bw / 2,
    dy: ly - bh / 2,
    box(width: bw, height: bh, align(center + horizon, body)),
  )
}

// ======================================================================
// STRANA 1: ROZCVIČKA + BLOK 1 + BLOK 2 (2.1–2.2)
// ======================================================================

#grid(
  columns: (1fr, auto),
  align: bottom,
  [
    #text(size: 13pt, weight: "bold")[Pracovní list: Procenta v datech a grafech]
  ],
  align(right)[
    #text(size: 8.5pt)[Jméno: #box(line(length: 4.2cm, stroke: 0.5pt + black))]
  ],
)
#v(2.5pt)
#line(length: 100%, stroke: 1pt + black)
#v(5pt)

// ROZCVIČKA
*Rozcvička* #text(size: 8pt, fill: luma(105))[_(samostatně)_]
#v(3pt)
#grid(
  columns: (0.88fr, 1.32fr),
  gutter: 12pt,
  [
    #cermat-box[
      *1.* Doplň převody:
      #v(5pt)
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 10pt,
        row-gutter: 9pt,
        [$20thin\% =$ #dot-line(1.05cm) #text(size: 7.3pt, fill: luma(90))[(zl.)]],
        [$1/4 =$ #dot-line(1.0cm)$thin\%$],
        [$4thin\% =$ #dot-line(1.05cm) #text(size: 7.3pt, fill: luma(90))[(zl.)]],
        [$0","15 =$ #dot-line(1.0cm)$thin\%$],
      )
      #v(8pt)
    ]
  ],
  [
    #cermat-box[
      *2.* Procvičení z minula:
      #v(4pt)
      *a)* Tenisky stojí *po slevě $25thin\%$* přesně 1~800~Kč. Jaká byla jejich původní cena?
      #v(10pt)
      #align(right)[Původní cena: #dot-line(1.6cm) Kč]
      #v(5pt)
      *b)* Z částky 500~Kč utratím dopoledne $20thin\%$ a odpoledne $50thin\%$ *ze zbytku*. Kolik korun mi zbylo?
      #v(10pt)
      #align(right)[Zbylo: #dot-line(1.6cm) Kč]
    ]
  ],
)

#v(7pt)

// ======================================================================
// BLOK 1
// ======================================================================
*Blok 1* #text(size: 8pt, fill: luma(105))[_(nápověda: základ je hodnota za slovem „než“)_]
#v(3pt)

#grid(
  columns: (0.95fr, 1.15fr),
  gutter: 12pt,
  [
    #cermat-box[
      *1.1* Porovnáváme částky $A = 160 "Kč"$ a $B = 200 "Kč"$.
      #v(5pt)
      *a)* O kolik % je částka $B$ větší *než částka $A$*?
      #v(13pt)
      #align(right)[#dot-line(1.4cm) %]
      #v(6pt)
      *b)* O kolik % je částka $A$ menší *než částka $B$*?
      #v(13pt)
      #align(right)[#dot-line(1.4cm) %]
    ]
  ],
  [
    #cermat-box[
      #grid(
        columns: (1fr, auto),
        gutter: 8pt,
        [
          *1.2* Čtverec $K$ má stranu $4 "cm"$, čtverec $L$ má stranu $5 "cm"$.
        ],
        [
          #box(width: 2.65cm, height: 1.55cm)[
            #place(top + left, dx: 0.05cm, dy: 0.24cm, rect(width: 0.90cm, height: 0.90cm, fill: luma(245), stroke: 0.75pt + black))
            #place(top + left, dx: 0.39cm, dy: 0.58cm, text(size: 7.8pt, weight: "bold")[K])
            #place(top + left, dx: 0.22cm, dy: 1.22cm, text(size: 6.8pt)[4 cm])

            #place(top + left, dx: 1.30cm, dy: 0.02cm, rect(width: 1.12cm, height: 1.12cm, fill: luma(230), stroke: 0.75pt + black))
            #place(top + left, dx: 1.75cm, dy: 0.48cm, text(size: 7.8pt, weight: "bold")[L])
            #place(top + left, dx: 1.58cm, dy: 1.22cm, text(size: 6.8pt)[5 cm])
          ]
        ],
      )
      *a)* O kolik % je obvod $L$ větší *než obvod $K$*?
      #v(10pt)
      #align(right)[#dot-line(1.4cm) %]
      #v(5pt)
      *b)* O kolik % je obsah $K$ menší *než obsah $L$*?
      #v(10pt)
      #align(right)[#dot-line(1.4cm) %]
    ]
  ],
)

#v(6pt)

// 1.3 Tělesa A, B, C
*1.3* Na podložce stojí základní kvádr o rozměrech $2 "cm"$, $1 "cm"$ a $1 "cm"$ a další tři tělesa A, B, C sestavená z několika základních kvádrů (těleso C má uprostřed otvor $1 times 1 times 1 "cm"$). Přiřaďte ke každé otázce (1–3) správnou odpověď (A–F):
#v(3pt)
#cermat-box[
  #box(width: 100%, height: 2.05cm)[
    #let s = 0.34cm
    // Základní kvádr
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.35cm, 0.62cm)
    #place(top + left, dx: 0.45cm, dy: 1.34cm, text(size: 7.2pt, weight: "bold")[Základní kvádr])
    #place(top + left, dx: 0.65cm, dy: 1.64cm, text(size: 6.7pt, fill: luma(60))[($2 times 1 times 1 "cm"$)])

    // Těleso A: 2 kvádry
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 5.4cm, 0.48cm)
    #draw-cuboid(0, 1, 0, 2, 2, 1, s, 5.4cm, 0.48cm)
    #place(top + left, dx: 5.25cm, dy: 1.62cm, text(size: 7.8pt, weight: "bold")[A])

    // Těleso B: 3 kvádry
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 9.7cm, 0.36cm)
    #draw-cuboid(0, 1, 0, 2, 2, 1, s, 9.7cm, 0.36cm)
    #draw-cuboid(0, 2, 0, 2, 3, 1, s, 9.7cm, 0.36cm)
    #place(top + left, dx: 9.4cm, dy: 1.62cm, text(size: 7.8pt, weight: "bold")[B])

    // Těleso C: 5 kvádrů s otvorem 1x1x1 uprostřed
    #let oxC = 14.5cm
    #let oyC = 0.48cm
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
    #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
    #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
    #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
    #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
    #place(top + left, dx: 14.35cm, dy: 1.62cm, text(size: 7.8pt, weight: "bold")[C])
  ]
  #v(2pt)
  #line(length: 100%, stroke: 0.45pt + luma(160))
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    row-gutter: 6pt,
    align: bottom,
    [*1.* O kolik procent větší je objem tělesa B než objem tělesa A?], dot-line(1.3cm),
    [*2.* O kolik procent menší je objem tělesa B než objem tělesa C?], dot-line(1.3cm),
    [*3.* Ze základního kvádru odřízneme část, která přesně zaplní otvor uvnitř tělesa C. O kolik procent se zvětší objem tělesa C zaplněním otvoru touto částí?], dot-line(1.3cm),
  )
  #v(6pt)
  #text(size: 8.2pt)[
    *A)* o $10thin\%$ #h(11pt) *B)* o $25thin\%$ #h(11pt) *C)* o $33thin\%$ #h(11pt)
    *D)* o $40thin\%$ #h(11pt) *E)* o $50thin\%$ #h(11pt) *F)* o více než $50thin\%$
  ]
]

#v(7pt)

// ======================================================================
// BLOK 2 (2.1–2.2 na Straně 1, 2.3 Tabulka na Straně 2)
// ======================================================================
*Blok 2* #text(size: 8pt, fill: luma(105))[_(nápověda: když chybí konkrétní hodnota, dosaď si $100$)_]
#v(3pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #cermat-box[
      *2.1* Petr má o $25thin\%$ více peněz než Pavel.
      #v(5pt)
      *a)* Zvol si, že Pavel má $100 "Kč"$. Kolik má Petr?
      #v(11pt)
      #align(right)[#dot-line(1.4cm) Kč]
      #v(5pt)
      *b)* O kolik procent má Pavel méně peněz než Petr?
      #v(13pt)
      #align(right)[#dot-line(1.4cm) %]
    ]
  ],
  [
    #cermat-box[
      *2.2* Autobus jel z města $A$ do města $B$. Zpáteční cesta mu trvala o $20thin\%$ kratší dobu než cesta tam. O kolik procent byla doba cesty tam delší než doba zpáteční cesty?
      #v(5pt)
      #align(center)[
        #box(width: 6.4cm, height: 0.76cm)[
          #place(top + left, dx: 0.1cm, dy: 0.20cm, text(size: 8pt, weight: "bold")[A])
          #place(top + left, dx: 5.95cm, dy: 0.20cm, text(size: 8pt, weight: "bold")[B])
          #place(top + left, dx: 0.55cm, dy: 0.16cm, line(length: 5.2cm, stroke: 0.65pt + black))
          #place(top + left, dx: 5.65cm, dy: 0.10cm, text(size: 7.5pt)[▸])
          #place(top + left, dx: 2.2cm, dy: 0.02cm, box(fill: white, inset: (x: 3pt), text(size: 7.2pt)[tam: *100 %*]))
          #place(top + left, dx: 0.55cm, dy: 0.52cm, line(length: 5.2cm, stroke: (paint: luma(80), thickness: 0.65pt, dash: "dashed")))
          #place(top + left, dx: 0.50cm, dy: 0.46cm, text(size: 7.5pt)[◂])
          #place(top + left, dx: 2.15cm, dy: 0.38cm, box(fill: white, inset: (x: 3pt), text(size: 7.2pt, fill: luma(60))[zpět: −20 %]))
        ]
      ]
      #v(16pt)
      #align(right)[O #dot-line(1.5cm) %]
    ]
  ],
)

#pagebreak()

// ======================================================================
// STRANA 2: BLOK 2 (2.3 TABULKA) + BLOK 3 (GRAFY) + DOMÁCÍ DRIL
// ======================================================================

*2.3* Doplň chybějící údaje do tabulky prodejů kol a odpověz na otázky:
#v(3.5pt)
#cermat-box[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 14pt,
    [
      #table(
        columns: (auto, 1fr, 1fr, 1.35fr, 0.95fr),
        align: center + horizon,
        stroke: 0.65pt + black,
        fill: (_, y) => if y == 0 { luma(242) } else { none },
        inset: (x: 4pt, y: 6.5pt),
        [*Období*], [*Horská* \ *(ks)*], [*Ostatní* \ *(ks)*], [*Celkem* \ *(ks)*], [*Podíl* \ *horských*],
        [*Jaro*], [80], [#text(fill: luma(165))[?]], [#text(fill: luma(165))[?]], [$40thin\%$],
        [*Léto*], [#text(fill: luma(165))[?]], [#text(fill: luma(165))[?]], [#text(size: 7.4pt)[_(o $25thin\%$ více než na jaře)_] \ #dot-line(1.3cm)], [$36thin\%$],
      )
      #v(8pt)
    ],
    [
      *a)* Kolik všech kol dohromady prodal obchod na jaře a kolik v létě? \
      #v(8pt)
      #h(10pt) Jaro: #dot-line(1.2cm) ks #h(10pt) Léto: #dot-line(1.2cm) ks
      #v(8pt)
      *b)* O kolik kusů více horských kol prodal obchod v létě než na jaře? #h(1fr) #box[#dot-line(1.1cm) ks]
      #v(9pt)
      *c)* O kolik procent vzrostl prodej horských kol v létě oproti jaru? #h(1fr) #box[#dot-line(1.1cm) %]
    ],
  )
]

#v(7pt)

// ======================================================================
// BLOK 3
// ======================================================================
*Blok 3* #text(size: 8pt, fill: luma(105))[_(čtení a doplňování dat z grafů)_]
#v(4pt)

// 3.1 Koláčový graf
#cermat-box[
  #grid(
    columns: (auto, 1fr),
    gutter: 14pt,
    [
      #box(width: 3.7cm, height: 3.6cm)[
        #place(top + left, dx: 0.1cm, dy: 0.02cm, text(size: 8pt, weight: "bold")[Anketa sportů])
        #let cx = 1.85cm
        #let cy = 1.98cm
        #let r = 1.48cm
        #pie-slice(cx, cy, r, -90, 36, fill: luma(205))
        #pie-slice(cx, cy, r, 36, 126, fill: luma(232))
        #pie-slice(cx, cy, r, 126, 180, fill: luma(178))
        #pie-slice(cx, cy, r, 180, 270, fill: white)

        #pie-label(cx, cy, r, -27, 0.55)[#text(size: 7.3pt)[*Fotbal*\ 35 %]]
        #pie-label(cx, cy, r, 81, 0.56)[#text(size: 7.1pt)[*Basket.*\ 25 %]]
        #pie-label(cx, cy, r, 153, 0.57)[#text(size: 6.6pt)[*Plavání*\ 15 %]]
        #pie-label(cx, cy, r, 225, 0.55)[#text(size: 7.3pt)[*Ostatní*\ *? %*]]
      ]
    ],
    [
      *3.1* Víme, že *plavání* zvolilo přesně 18~žáků.
      #v(8pt)
      *a)* Kolik procent tvoří výseč „Ostatní sporty“? #h(1fr) #box[#dot-line(1.3cm) %]
      #v(14pt)
      *b)* Kolik žáků se ankety zúčastnilo celkem? #h(1fr) #box[#dot-line(1.3cm) žáků]
      #v(14pt)
      *c)* O kolik žáků více zvolilo fotbal než ostatní sporty? #h(1fr) #box[#dot-line(1.3cm) žáků]
    ],
  )
]

#v(7pt)

// 3.2 Sloupcový graf – Muzeum
#cermat-box[
  #grid(
    columns: (auto, 1fr),
    gutter: 14pt,
    [
      #box(width: 4.7cm, height: 3.4cm)[
        #place(top + left, dx: 0.72cm, dy: 0.02cm, text(size: 8pt, weight: "bold")[Návštěvnost muzea])
        #let x0 = 0.78cm
        #let y0 = 2.90cm
        #let gw = 3.70cm
        #let dy = 0.34cm
        #for i in range(8) {
          let yy = y0 - i * dy
          let val = i * 50
          place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 0.8pt + black } else { 0.4pt + luma(195) }))
          place(top + left, dx: 0cm, dy: yy - 0.14cm, box(width: 0.68cm, align(right, text(size: 7pt, fill: luma(60))[#val])))
        }
        #place(top + left, line(start: (x0, y0), end: (x0, y0 - 7.35 * dy), stroke: 0.8pt + black))
        #place(top + left, dx: x0 + 0.35cm, dy: y0 - 5 * dy, rect(width: 0.72cm, height: 5 * dy, fill: luma(215), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 1.48cm, dy: y0 - 7 * dy, rect(width: 0.72cm, height: 7 * dy, fill: luma(175), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 2.61cm, dy: y0 - 4 * dy, rect(width: 0.72cm, height: 4 * dy, fill: luma(232), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 0.25cm, dy: y0 + 0.08cm, box(width: 0.92cm, align(center, text(size: 7.4pt)[Pátek])))
        #place(top + left, dx: x0 + 1.38cm, dy: y0 + 0.08cm, box(width: 0.92cm, align(center, text(size: 7.4pt)[Sobota])))
        #place(top + left, dx: x0 + 2.51cm, dy: y0 + 0.08cm, box(width: 0.92cm, align(center, text(size: 7.4pt)[Neděle])))
      ]
    ],
    [
      *3.2* Z grafu návštěvnosti muzea urči:
      #v(6pt)
      *a)* O kolik % byla návštěvnost v sobotu vyšší než v pátek?
      #v(15pt)
      #align(right)[#dot-line(1.5cm) %]
      #v(6pt)
      *b)* Kolik % ze všech návštěvníků za všechny tři dny přišlo v neděli?
      #v(15pt)
      #align(right)[#dot-line(1.5cm) %]
    ],
  )
]

#v(7pt)

// 3.3 Neúplný sloupcový graf – Výběr SŠ
#cermat-box[
  *3.3* V anketě mezi deváťáky si každý vybral právě jeden typ střední školy. Ve sloupcovém grafu chybí údaj pro technickou školu, ale víme, že *technickou školu si vybralo přesně $20thin\%$ všech dotázaných deváťáků*.
  #v(6pt)
  #grid(
    columns: (auto, 1fr),
    gutter: 14pt,
    [
      #box(width: 5.1cm, height: 3.65cm)[
        #place(top + left, dx: 0.65cm, dy: 0.0cm, text(size: 8pt, weight: "bold")[Výběr střední školy])
        #let x0 = 0.65cm
        #let y0 = 3.08cm
        #let gw = 4.30cm
        #let dy = 0.48cm
        #for i in range(6) {
          let yy = y0 - i * dy
          let val = i * 15
          place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 0.8pt + black } else { 0.4pt + luma(195) }))
          place(top + left, dx: 0cm, dy: yy - 0.14cm, box(width: 0.54cm, align(right, text(size: 7pt, fill: luma(60))[#val])))
        }
        #place(top + left, line(start: (x0, y0), end: (x0, y0 - 5.3 * dy), stroke: 0.8pt + black))
        #place(top + left, dx: x0 + 0.25cm, dy: y0 - 4 * dy, rect(width: 0.70cm, height: 4 * dy, fill: luma(185), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 1.30cm, dy: y0 - 3 * dy, rect(width: 0.70cm, height: 3 * dy, fill: luma(218), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 2.35cm, dy: y0 - 2.45 * dy, rect(width: 0.70cm, height: 2.45 * dy, fill: luma(250), stroke: (paint: luma(90), thickness: 0.75pt, dash: "dashed")))
        #place(top + left, dx: x0 + 2.35cm, dy: y0 - 1.55 * dy, box(width: 0.70cm, align(center, text(size: 12pt, weight: "bold", fill: luma(70))[?])))
        #place(top + left, dx: x0 + 3.40cm, dy: y0 - 1 * dy, rect(width: 0.70cm, height: 1 * dy, fill: luma(236), stroke: 0.65pt + black))
        #place(top + left, dx: x0 + 0.10cm, dy: y0 + 0.08cm, box(width: 1.0cm, align(center, text(size: 6.8pt)[Gymn.])))
        #place(top + left, dx: x0 + 1.15cm, dy: y0 + 0.08cm, box(width: 1.0cm, align(center, text(size: 6.8pt)[Ekonom.])))
        #place(top + left, dx: x0 + 2.20cm, dy: y0 + 0.08cm, box(width: 1.0cm, align(center, text(size: 6.8pt)[Techn. *?*])))
        #place(top + left, dx: x0 + 3.25cm, dy: y0 + 0.08cm, box(width: 1.0cm, align(center, text(size: 6.8pt)[Učiliště])))
      ]
    ],
    [
      *a)* Kolik deváťáků se ankety zúčastnilo celkem a jakou hodnotu má chybějící sloupec? \
      #v(14pt)
      Celkem: #dot-line(1.2cm) #h(10pt) Technická: #dot-line(1.2cm) žáků
      #v(10pt)
      *b)* O kolik % méně žáků si vybralo ekonomickou než gymnázium?
      #v(16pt)
      #align(right)[#dot-line(1.4cm) %]
      #v(8pt)
      *c)* Kolik % ze všech dotázaných si vybralo ekonomickou školu?
      #v(16pt)
      #align(right)[#dot-line(1.4cm) %]
    ],
  )
]

#v(10pt)

// ======================================================================
// DOMÁCÍ DRIL + KLÍČ
// ======================================================================
*Domácí dril na 10 minut*
#v(4pt)
#grid(
  columns: (0.92fr, 1.18fr),
  gutter: 12pt,
  [
    *1.* $4(x - 3) - 3(2x - 5) = 7$ \
    #v(4pt)
    *2.* $x/4 - 2 = x/6 + 1$ \
    #v(4pt)
    *3.* $(2x + 3)/3 - (x - 2)/2 = 3$
  ],
  [
    *4.* Převody: *a)* $0","06 thin "m"^2 =$ #dot-line(1.3cm) $"cm"^2$ #h(6pt) *b)* $4","2 thin "l" =$ #dot-line(1.3cm) $"cm"^3$ \
    #v(5pt)
    *5. a)* $27$ žáků tvoří $45thin\%$ všech žáků. Kolik žáků je celkem? \
    #v(4pt)
    *5. b)* Částka vzrostla z $80 "Kč"$ na $100 "Kč"$. O kolik % vzrostla?
  ],
)

#v(1fr)
#line(length: 100%, stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
#v(3pt)
#[
  #set text(size: 7.4pt, fill: luma(85))
  *Klíč k domácímu drilu (pro sebekontrolu):*
  *1.* $4x - 12 - 6x + 15 = 7 arrow bold(x = -2)$ |
  *2.* $3x - 24 = 2x + 12 arrow bold(x = 36)$ |
  *3.* $2(2x + 3) - 3(x - 2) = 18 arrow bold(x = 6)$ |
  *4. a)* $bold(600 thin "cm"^2)$, *b)* $bold(4 thin 200 thin "cm"^3)$ |
  *5. a)* $27 : 0","45 = bold(60 "žáků")$, *b)* $20/80 = bold(25thin\%)$
]
