#set page(
  paper: "a4",
  margin: (x: 10mm, y: 7.5mm),
  footer: context [
    #set text(size: 7.5pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Procenta v datech, grafech a úlohách „bez čísel“],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.7pt,
  lang: "cs",
)

#set par(leading: 0.45em)
#set list(spacing: 0.3em)
#show math.equation: set text(size: 1.04em)

// CERMAT styl: ostrý černý rámeček
#let cermat-box(fill: none, stroke: 0.75pt + black, inset: (x: 7.5pt, y: 5pt), body) = {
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

// Piktogram blesku pro bonusové výzvy
#let bolt-icon(w: 6pt, h: 8.5pt, fill: black) = box(
  width: w,
  height: h,
  baseline: 1.5pt,
  place(top + left, polygon(
    fill: fill,
    stroke: none,
    (w * 0.62, 0pt),
    (w * 0.08, h * 0.56),
    (w * 0.48, h * 0.56),
    (w * 0.34, h),
    (w * 0.94, h * 0.42),
    (w * 0.54, h * 0.42),
  )),
)

#let bonus-badge(code) = {
  box(
    fill: luma(236),
    stroke: 0.55pt + black,
    inset: (x: 3.5pt, y: 1.4pt),
    baseline: 1.5pt,
    [#bolt-icon(w: 5.2pt, h: 7.8pt) #h(1.5pt) #text(size: 7.8pt, weight: "bold")[#code]],
  )
}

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
  let bw = 1.4cm
  let bh = 0.72cm
  place(
    top + left,
    dx: lx - bw / 2,
    dy: ly - bh / 2,
    box(width: bw, height: bh, align(center + horizon, body)),
  )
}

// ======================================================================
// STRANA 1: ROZCVIČKA + BLOK 1 + BLOK 2 (1A–2B)
// ======================================================================

#grid(
  columns: (1fr, auto),
  align: bottom,
  [
    #text(size: 12.2pt, weight: "bold")[Pracovní list 7: Procenta v datech, grafech a úlohách „bez čísel“]
  ],
  align(right)[
    #text(size: 8.5pt)[Jméno: #box(line(length: 3.8cm, stroke: 0.5pt + black))]
  ],
)
#v(2.5pt)
#line(length: 100%, stroke: 1pt + black)
#v(4.5pt)

// ROZCVIČKA
*Rozcvička* #text(size: 8pt, fill: luma(80))[_(3 minuty samostatně, bez koukání do taháku)_]
#v(2.5pt)
#grid(
  columns: (0.92fr, 1.28fr),
  gutter: 10pt,
  [
    #cermat-box(inset: (x: 7.5pt, y: 5pt))[
      *1. Bleskový překlad (doplň zpaměti):*
      #v(5pt)
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 8pt,
        row-gutter: 8pt,
        [$20thin\% =$ #dot-line(1.05cm) #text(size: 7.2pt, fill: luma(80))[(zl.)]],
        [$1/4 =$ #dot-line(0.95cm)$thin\%$],
        [$4thin\% =$ #dot-line(1.05cm) #text(size: 7.2pt, fill: luma(80))[(zl.)]],
        [$0","15 =$ #dot-line(0.95cm)$thin\%$],
      )
      #v(5pt)
    ]
  ],
  [
    #cermat-box(inset: (x: 7.5pt, y: 5pt))[
      *2. Dvě rychlovky z minula:* \
      *a)* Tenisky stojí *po slevě $25thin\%$* přesně 1~800~Kč. Jaká byla původní cena? #box[#dot-line(1.2cm) Kč]
      #v(6pt)
      *b)* Z částky 500~Kč utratím dopoledne $20thin\%$ a odpoledne $50thin\%$ *ze zbytku*. Kolik korun mi zbylo? #box[#dot-line(1.2cm) Kč]
    ]
  ],
)

#v(6pt)

// ======================================================================
// BLOK 1: PRAVIDLO „ZA SLOVEM NEŽ“ A GEOMETRIE
// ======================================================================
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [*Blok 1: Pravidlo „ZA SLOVEM NEŽ“ a geometrie*],
  [#bolt-icon(w: 5.8pt, h: 8pt) *Výzva / Bonus* #text(size: 7.8pt, fill: luma(80))[_(pro rychlíky)_]],
)
#v(2.5pt)

// 1A + 1B
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      *1A.* Porovnáváme částky $A = 160 "Kč"$ a $B = 200 "Kč"$.
      #v(6pt)
      *a)* O kolik % je částka $B$ větší *než částka $A$*? #h(1fr) #box[#dot-line(1.25cm) %]
      #v(8pt)
      *b)* O kolik % je částka $A$ menší *než částka $B$*? #h(1fr) #box[#dot-line(1.25cm) %]
      #v(4pt)
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #grid(
        columns: (1fr, auto),
        gutter: 4pt,
        [
          #bonus-badge("1B") Obdélníku prodloužíme délku o $20thin\%$ a šířku zkrátíme o $20thin\%$. O kolik % se změní obsah?
        ],
        [
          #box(width: 2.15cm, height: 1.12cm)[
            #place(top + left, dx: 0.08cm, dy: 0.24cm, rect(width: 1.10cm, height: 0.72cm, stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed")))
            #place(top + left, dx: 0.08cm, dy: 0.36cm, rect(width: 1.38cm, height: 0.60cm, stroke: 0.75pt + black))
            #place(top + left, dx: 0.72cm, dy: 0.02cm, text(size: 6.5pt, weight: "bold")[+20 %])
            #place(top + left, dx: 1.50cm, dy: 0.50cm, text(size: 6.5pt, weight: "bold")[−20 %])
          ]
        ],
      )
      #v(7pt)
      #align(right)[#dot-line(2.2cm) o #dot-line(1.0cm) %]
    ]
  ],
)

#v(4pt)

// 2A + 2B
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      #grid(
        columns: (1fr, auto),
        gutter: 6pt,
        [
          *2A.* Čtverec $K$ má stranu $4 "cm"$, čtverec $L$ má stranu $5 "cm"$.
          #v(4pt)
          *a)* O kolik % je obvod $L$ větší *než obvod $K$*? \
          #align(right)[#dot-line(1.15cm) %]
          #v(4pt)
          *b)* O kolik % je obsah $K$ menší *než obsah $L$*? \
          #align(right)[#dot-line(1.15cm) %]
        ],
        [
          #box(width: 2.45cm, height: 1.85cm)[
            #place(top + left, dx: 0.05cm, dy: 0.38cm, rect(width: 0.92cm, height: 0.92cm, fill: luma(245), stroke: 0.75pt + black))
            #place(top + left, dx: 0.40cm, dy: 0.73cm, text(size: 7.8pt, weight: "bold")[K])
            #place(top + left, dx: 0.22cm, dy: 1.38cm, text(size: 6.8pt)[4 cm])

            #place(top + left, dx: 1.20cm, dy: 0.15cm, rect(width: 1.15cm, height: 1.15cm, fill: luma(230), stroke: 0.75pt + black))
            #place(top + left, dx: 1.67cm, dy: 0.62cm, text(size: 7.8pt, weight: "bold")[L])
            #place(top + left, dx: 1.50cm, dy: 1.38cm, text(size: 6.8pt)[5 cm])
          ]
        ],
      )
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #grid(
        columns: (1fr, auto),
        gutter: 4pt,
        [
          #bonus-badge("2B") Kvádr $4 times 2 times 2 "cm"$ rozřízneme napůl na krychli o hraně $2 "cm"$. Objem klesl o $50thin\%$. O kolik % se zmenšil *povrch* krychle oproti kvádru?
        ],
        [
          // Izometrický kvádr 4x2x2 rozříznutý napůl s malou mezerou mezi polovinami
          #box(width: 2.30cm, height: 1.58cm)[
            #let s2 = 0.22cm
            #let ox2 = 0.74cm
            #let oy2 = 0.70cm
            #draw-cuboid(0, 0, 0, 2, 2, 2, s2, ox2, oy2)
            #draw-cuboid(2.45, 0, 0, 4.45, 2, 2, s2, ox2, oy2)
            #place(top + left, dx: 1.48cm, dy: 1.26cm, text(size: 6.2pt)[4 cm])
            #place(top + left, dx: 0.14cm, dy: 1.08cm, text(size: 6.2pt)[2 cm])
            #place(top + left, dx: 0.00cm, dy: 0.48cm, text(size: 6.2pt)[2])
          ]
        ],
      )
      #v(9pt)
      #align(right)[O #dot-line(1.25cm) %]
    ]
  ],
)

#v(4pt)

// 3A + 3B (Tělesa A, B, C)
#grid(
  columns: (1.70fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      *3A.* Na podložce stojí základní kvádr $2 times 1 times 1 "cm"$ a tělesa A, B, C z několika základních kvádrů (C má uprostřed otvor $1 times 1 times 1 "cm"$). Přiřaď odpovědi (A–F):
      #v(2pt)
      #box(width: 100%, height: 1.85cm)[
        #let s = 0.29cm
        // Základní kvádr
        #draw-cuboid(0, 0, 0, 2, 1, 1, s, 0.95cm, 0.58cm)
        #place(top + left, dx: 0.22cm, dy: 1.20cm, text(size: 6.7pt, weight: "bold")[Zákl. kvádr])
        #place(top + left, dx: 0.28cm, dy: 1.48cm, text(size: 6.3pt, fill: luma(60))[($2 times 1 times 1 "cm"$)])

        // A: 2 kvádry
        #draw-cuboid(0, 0, 0, 2, 1, 1, s, 3.65cm, 0.45cm)
        #draw-cuboid(0, 1, 0, 2, 2, 1, s, 3.65cm, 0.45cm)
        #place(top + left, dx: 3.55cm, dy: 1.46cm, text(size: 7.4pt, weight: "bold")[A])

        // B: 3 kvádry
        #draw-cuboid(0, 0, 0, 2, 1, 1, s, 6.45cm, 0.34cm)
        #draw-cuboid(0, 1, 0, 2, 2, 1, s, 6.45cm, 0.34cm)
        #draw-cuboid(0, 2, 0, 2, 3, 1, s, 6.45cm, 0.34cm)
        #place(top + left, dx: 6.22cm, dy: 1.46cm, text(size: 7.4pt, weight: "bold")[B])

        // C: 5 kvádrů s otvorem
        #let oxC = 9.55cm
        #let oyC = 0.45cm
        #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
        #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
        #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
        #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
        #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
        #place(top + left, dx: 9.42cm, dy: 1.46cm, text(size: 7.4pt, weight: "bold")[C])
      ]
      #line(length: 100%, stroke: 0.4pt + luma(160))
      #v(3pt)
      #[
        #set text(size: 8.1pt)
        #grid(
          columns: (1fr, auto),
          column-gutter: 8pt,
          row-gutter: 4.5pt,
          align: bottom,
          [*1.* O kolik % větší je objem B než objem A?], dot-line(0.9cm),
          [*2.* O kolik % menší je objem B než objem C?], dot-line(0.9cm),
          [*3.* Otvor v C zaplníme odříznutou částí zákl. kvádru. O kolik % se zvětší objem C?], dot-line(0.9cm),
        )
      ]
      #v(4pt)
      #text(size: 7.6pt)[
        *A)* $10thin\%$ #h(6pt) *B)* $25thin\%$ #h(6pt) *C)* $33thin\%$ #h(6pt) *D)* $40thin\%$ #h(6pt) *E)* $50thin\%$ #h(6pt) *F)* více než $50thin\%$
      ]
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("3B") Kdybychom z původního tělesa C odebrali jeden celý základní kvádr, o kolik procent by byl objem tohoto upraveného tělesa C větší než objem tělesa B?
      #v(82pt)
      #align(right)[O #dot-line(1.5cm) %]
    ]
  ],
)

#v(6pt)

// ======================================================================
// BLOK 2: ÚLOHY „BEZ ČÍSEL“ (1A–2B na Straně 1, 3A+3B na Straně 2)
// ======================================================================
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [*Blok 2: Úlohy „bez čísel“ (Trik se stovkou)*],
  [#bolt-icon(w: 5.8pt, h: 8pt) *Výzva / Bonus* #text(size: 7.8pt, fill: luma(80))[_(zpětný chod)_]],
)
#v(2.5pt)

// 1A + 1B
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      *1A. Trik „Dosaď si stovku“:* Petr má o $25thin\%$ více peněz než Pavel.
      #v(5pt)
      *a)* Zvol si, že Pavel má $100 "Kč"$. Kolik má Petr? #h(1fr) #box[#dot-line(1.25cm) Kč]
      #v(7pt)
      *b)* O kolik % má Pavel méně peněz než Petr? #h(1fr) #box[#dot-line(1.25cm) %]
      #v(3pt)
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("1B") Akcie firmy první měsíc klesly o $20thin\%$. O kolik procent musí v druhém měsíci vzrůst z této snížené hodnoty, aby se vrátily přesně na svou původní cenu?
      #v(14pt)
      #align(right)[O #dot-line(1.25cm) %]
    ]
  ],
)

#v(4pt)

// 2A + 2B
#grid(
  columns: (1.28fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      *2A.* Autobus jel z města $A$ do města $B$. Zpáteční cesta mu trvala o $20thin\%$ kratší dobu než cesta tam. O kolik procent byla doba cesty tam delší než doba zpáteční cesty?
      #v(4pt)
      #align(center)[
        #box(width: 6.4cm, height: 0.72cm)[
          #place(top + left, dx: 0.1cm, dy: 0.18cm, text(size: 8pt, weight: "bold")[A])
          #place(top + left, dx: 5.95cm, dy: 0.18cm, text(size: 8pt, weight: "bold")[B])
          #place(top + left, dx: 0.55cm, dy: 0.14cm, line(length: 5.2cm, stroke: 0.65pt + black))
          #place(top + left, dx: 5.65cm, dy: 0.08cm, text(size: 7.5pt)[▸])
          #place(top + left, dx: 2.2cm, dy: 0.0cm, box(fill: white, inset: (x: 3pt), text(size: 7pt)[tam: *100 %*]))
          #place(top + left, dx: 0.55cm, dy: 0.48cm, line(length: 5.2cm, stroke: (paint: luma(80), thickness: 0.65pt, dash: "dashed")))
          #place(top + left, dx: 0.50cm, dy: 0.42cm, text(size: 7.5pt)[◂])
          #place(top + left, dx: 2.15cm, dy: 0.36cm, box(fill: white, inset: (x: 3pt), text(size: 7pt, fill: luma(60))[zpět: −20 %]))
        ]
      ]
      #v(5pt)
      #align(right)[O #dot-line(1.3cm) %]
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("2B") Cena stanu byla před sezónou zvýšena o $25thin\%$. Po sezóně byla tato nová cena snížena o $12thin\%$ na konečných 3~300~Kč. Vypočítej původní cenu stanu před zdražením.
      #v(23pt)
      #align(right)[Původní cena: #dot-line(1.45cm) Kč]
    ]
  ],
)

#pagebreak()

// ======================================================================
// STRANA 2: BLOK 2 (3A–3B TABULKA) + BLOK 3 (GRAFY) + DOMÁCÍ DRIL
// ======================================================================

// 3A + 3B (Neúplná tabulka – Prodej kol)
#cermat-box(inset: (x: 7.5pt, y: 5pt))[
  *Blok 2 – 3A. Neúplná tabulka (Prodej kol):* Doplň chybějící údaje do tabulky a odpověz na otázky.
  #v(3.5pt)
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 10pt,
    [
      #table(
        columns: (auto, 1fr, 1fr, 1.3fr, 0.95fr),
        align: center + horizon,
        stroke: 0.6pt + black,
        fill: (_, y) => if y == 0 { luma(242) } else { none },
        inset: (x: 3.5pt, y: 5pt),
        [*Období*], [*Horská* \ *(ks)*], [*Ostatní* \ *(ks)*], [*Celkem* \ *(ks)*], [*Podíl* \ *horských*],
        [*Jaro*], [80], [#text(fill: luma(160))[?]], [#text(fill: luma(160))[?]], [$40thin\%$],
        [*Léto*], [#text(fill: luma(160))[?]], [#text(fill: luma(160))[?]], [#text(size: 7.2pt)[_(o $25thin\%$ více než na jaře)_] \ #dot-line(1.2cm)], [$36thin\%$],
      )
    ],
    [
      #set text(size: 8.2pt)
      *a)* Kolik všech kol se prodalo na jaře a v létě? \
      #h(10pt) Jaro: #dot-line(1.1cm) ks #h(8pt) Léto: #dot-line(1.1cm) ks
      #v(4pt)
      *b)* O kolik kusů více horských kol v létě než na jaře? #h(1fr) #box[#dot-line(0.9cm) ks]
      #v(4pt)
      *c)* O kolik % vzrostl prodej horských kol? #h(1fr) #box[#dot-line(1.0cm) %]
      #v(5pt)
      #box(fill: luma(249), stroke: 0.55pt + black, width: 100%, inset: (x: 5pt, y: 4pt))[
        #bonus-badge("3B") O kolik % vzrostl v létě oproti jaru prodej *ostatních* kol? #h(1fr) #box[#dot-line(1.0cm) %]
      ]
    ],
  )
]

#v(7pt)

// ======================================================================
// BLOK 3: PROCENTA V GRAFECH
// ======================================================================
#grid(
  columns: (1.62fr, 1fr),
  gutter: 10pt,
  [*Blok 3: Procenta v grafech*],
  [#bolt-icon(w: 5.8pt, h: 8pt) *Výzva / Bonus* #text(size: 7.8pt, fill: luma(80))[_(pro rychlíky)_]],
)
#v(3pt)

// 1A (Koláčový graf) + 1B
#grid(
  columns: (1.62fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      #grid(
        columns: (auto, 1fr),
        gutter: 10pt,
        [
          // Koláčový graf: Fotbal 35%, Basketbal 25%, Plavání 15%, Ostatní ? (25%)
          #box(width: 3.35cm, height: 3.35cm)[
            #place(top + left, dx: 0.1cm, dy: 0.02cm, text(size: 7.5pt, weight: "bold")[Anketa sportů])
            #let cx = 1.65cm
            #let cy = 1.84cm
            #let r = 1.36cm
            #pie-slice(cx, cy, r, -90, 36, fill: luma(205))
            #pie-slice(cx, cy, r, 36, 126, fill: luma(232))
            #pie-slice(cx, cy, r, 126, 180, fill: luma(178))
            #pie-slice(cx, cy, r, 180, 270, fill: white)

            #pie-label(cx, cy, r, -27, 0.54)[#text(size: 6.9pt)[*Fotbal*\ 35 %]]
            #pie-label(cx, cy, r, 81, 0.56)[#text(size: 6.7pt)[*Basket.*\ 25 %]]
            #pie-label(cx, cy, r, 153, 0.56)[#text(size: 6.1pt)[*Plavání*\ 15 %]]
            #pie-label(cx, cy, r, 225, 0.54)[#text(size: 6.9pt)[*Ostatní*\ *? %*]]
          ]
        ],
        [
          *1A.* Víme, že *plavání* zvolilo přesně 18~žáků.
          #v(6pt)
          *a)* Kolik % tvoří „Ostatní sporty“? #h(1fr) #box[#dot-line(1.0cm) %]
          #v(8pt)
          *b)* Kolik žáků se ankety zúčastnilo celkem? \
          #align(right)[#dot-line(1.1cm) žáků]
          #v(6pt)
          *c)* O kolik žáků více zvolilo fotbal než ostatní sporty? \
          #align(right)[#dot-line(1.1cm) žáků]
        ],
      )
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("1B") Kolik stupňů má středový úhel výseče „Fotbal“ ($35thin\%$) v kruhovém grafu z úlohy 1A?
      #v(51pt)
      #align(right)[#dot-line(1.6cm) °]
    ]
  ],
)

#v(5pt)

// 2A (Sloupcový graf – Muzeum) + 2B
#grid(
  columns: (1.62fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      #grid(
        columns: (auto, 1fr),
        gutter: 9pt,
        [
          // Sloupcový graf: Pátek 250, Sobota 350, Neděle 200
          #box(width: 4.2cm, height: 3.2cm)[
            #place(top + left, dx: 0.65cm, dy: 0.02cm, text(size: 7.4pt, weight: "bold")[Návštěvnost muzea])
            #let x0 = 0.72cm
            #let y0 = 2.72cm
            #let gw = 3.30cm
            #let gh = 2.24cm
            #let dy = 0.32cm
            #for i in range(8) {
              let yy = y0 - i * dy
              let val = i * 50
              place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 0.8pt + black } else { 0.4pt + luma(195) }))
              place(top + left, dx: 0cm, dy: yy - 0.14cm, box(width: 0.62cm, align(right, text(size: 6.7pt, fill: luma(60))[#val])))
            }
            #place(top + left, line(start: (x0, y0), end: (x0, y0 - gh - 0.12cm), stroke: 0.8pt + black))
            #place(top + left, dx: x0 + 0.30cm, dy: y0 - 5 * dy, rect(width: 0.66cm, height: 5 * dy, fill: luma(215), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 1.32cm, dy: y0 - 7 * dy, rect(width: 0.66cm, height: 7 * dy, fill: luma(175), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 2.34cm, dy: y0 - 4 * dy, rect(width: 0.66cm, height: 4 * dy, fill: luma(232), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 0.22cm, dy: y0 + 0.08cm, box(width: 0.82cm, align(center, text(size: 7pt)[Pátek])))
            #place(top + left, dx: x0 + 1.24cm, dy: y0 + 0.08cm, box(width: 0.82cm, align(center, text(size: 7pt)[Sobota])))
            #place(top + left, dx: x0 + 2.26cm, dy: y0 + 0.08cm, box(width: 0.82cm, align(center, text(size: 7pt)[Neděle])))
          ]
        ],
        [
          *2A.* Z grafu návštěvnosti muzea urči:
          #v(6pt)
          *a)* O kolik % byla návštěvnost v sobotu vyšší než v pátek?
          #v(10pt)
          #align(right)[#dot-line(1.3cm) %]
          #v(8pt)
          *b)* Kolik % ze všech návštěvníků za všechny tři dny přišlo v neděli?
          #v(10pt)
          #align(right)[#dot-line(1.3cm) %]
        ],
      )
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("2B") *Rovnice s $x$:* Bunda stála ve dvou internetových obchodech stejně ($x "Kč"$). První ji zlevnil o $20thin\%$ + doprava $90 "Kč"$. Druhý ji zlevnil o $35thin\%$ + doprava $270 "Kč"$. V obou zaplatíme celkem stejně. Původní cena?
      #v(18pt)
      #align(right)[$x =$ #dot-line(1.4cm) Kč]
    ]
  ],
)

#v(5pt)

// 3A (Neúplný sloupcový graf – Výběr SŠ) + 3B
#grid(
  columns: (1.62fr, 1fr),
  gutter: 10pt,
  [
    #cermat-box[
      *3A.* V anketě si každý deváťák vybral jeden typ SŠ. Chybí údaj pro technickou školu, ale víme, že *technickou školu si vybralo přesně $20thin\%$ všech dotázaných*.
      #v(4pt)
      #grid(
        columns: (auto, 1fr),
        gutter: 9pt,
        [
          // Neúplný sloupcový graf: Gymnázium 60, Ekonomická 45, Technická ?, Učiliště 15
          #box(width: 4.55cm, height: 3.3cm)[
            #place(top + left, dx: 0.58cm, dy: 0.0cm, text(size: 7.3pt, weight: "bold")[Výběr střední školy])
            #let x0 = 0.58cm
            #let y0 = 2.75cm
            #let gw = 3.85cm
            #let dy = 0.43cm
            #for i in range(6) {
              let yy = y0 - i * dy
              let val = i * 15
              place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 0.8pt + black } else { 0.4pt + luma(195) }))
              place(top + left, dx: 0cm, dy: yy - 0.13cm, box(width: 0.48cm, align(right, text(size: 6.7pt, fill: luma(60))[#val])))
            }
            #place(top + left, line(start: (x0, y0), end: (x0, y0 - 5.3 * dy), stroke: 0.8pt + black))
            #place(top + left, dx: x0 + 0.22cm, dy: y0 - 4 * dy, rect(width: 0.62cm, height: 4 * dy, fill: luma(185), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 1.15cm, dy: y0 - 3 * dy, rect(width: 0.62cm, height: 3 * dy, fill: luma(218), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 2.08cm, dy: y0 - 2.45 * dy, rect(width: 0.62cm, height: 2.45 * dy, fill: luma(250), stroke: (paint: luma(90), thickness: 0.75pt, dash: "dashed")))
            #place(top + left, dx: x0 + 2.08cm, dy: y0 - 1.55 * dy, box(width: 0.62cm, align(center, text(size: 11pt, weight: "bold", fill: luma(70))[?])))
            #place(top + left, dx: x0 + 3.01cm, dy: y0 - 1 * dy, rect(width: 0.62cm, height: 1 * dy, fill: luma(236), stroke: 0.65pt + black))
            #place(top + left, dx: x0 + 0.08cm, dy: y0 + 0.08cm, box(width: 0.9cm, align(center, text(size: 6.4pt)[Gymn.])))
            #place(top + left, dx: x0 + 1.01cm, dy: y0 + 0.08cm, box(width: 0.9cm, align(center, text(size: 6.4pt)[Ekonom.])))
            #place(top + left, dx: x0 + 1.94cm, dy: y0 + 0.08cm, box(width: 0.9cm, align(center, text(size: 6.4pt)[Techn. *?*])))
            #place(top + left, dx: x0 + 2.87cm, dy: y0 + 0.08cm, box(width: 0.9cm, align(center, text(size: 6.4pt)[Učiliště])))
          ]
        ],
        [
          #set text(size: 8.1pt)
          *a)* Celkem deváťáků: #h(1fr) #dot-line(0.95cm) \
          #v(4pt)
          Technická škola: #h(1fr) #box[#dot-line(0.95cm) žáků]
          #v(7pt)
          *b)* O kolik % méně žáků si vybralo ekonomickou než gymnázium? \
          #align(right)[#dot-line(1.1cm) %]
          #v(7pt)
          *c)* Kolik % ze všech dotázaných si vybralo ekonomickou? \
          #align(right)[#dot-line(1.1cm) %]
        ],
      )
    ]
  ],
  [
    #cermat-box(fill: luma(249))[
      #bonus-badge("3B") Po dni otevřených dveří si 15~žáků rozmyslelo gymnázium a přehlásili se na technickou školu.
      #v(12pt)
      *a)* O kolik % *vzrostl* počet zájemců o technickou školu?
      #v(18pt)
      #align(right)[O #dot-line(1.3cm) %]
      #v(14pt)
      *b)* O kolik % *klesl* počet zájemců o gymnázium?
      #v(18pt)
      #align(right)[O #dot-line(1.3cm) %]
    ]
  ],
)

#v(8pt)

// ======================================================================
// DOMÁCÍ DRIL NA 10 MINUT + KLÍČ
// ======================================================================
*Domácí dril na 10 minut* _(vypočítej do sešitu nebo na zadní stranu – u každého příkladu *musí být celý postup*, jinak se neuznává!)_
#v(4pt)
#grid(
  columns: (0.95fr, 1.15fr),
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
  #set text(size: 7.3pt, fill: luma(85))
  *Klíč k domácímu drilu (pro sebekontrolu):*
  *1.* $4x - 12 - 6x + 15 = 7 arrow bold(x = -2)$ |
  *2.* $3x - 24 = 2x + 12 arrow bold(x = 36)$ |
  *3.* $2(2x + 3) - 3(x - 2) = 18 arrow bold(x = 6)$ |
  *4. a)* $bold(600 thin "cm"^2)$, *b)* $bold(4 thin 200 thin "cm"^3)$ |
  *5. a)* $27 : 0","45 = bold(60 "žáků")$, *b)* $20/80 = bold(25thin\%)$
]
