#import "board_template.typ": *

#show: board-slides.with(
  font-size: 19pt,
)

// Piktogram blesku pro bonusové výzvy
#let bolt-icon(w: 11pt, h: 15pt, fill: aqua.darken(60%)) = box(
  width: w,
  height: h,
  baseline: 2pt,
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

#let bonus-box(title, body, inset: 10pt) = {
  rect(
    fill: aqua.lighten(92%),
    stroke: 1pt + aqua.darken(30%),
    inset: inset,
    radius: 6pt,
    width: 100%,
    [
      #if title != none [
        #bolt-icon(w: 9pt, h: 13pt) #h(2pt) #text(weight: "bold", fill: aqua.darken(65%), size: 0.92em)[#title]
        #v(4pt)
      ]
      #body
    ],
  )
}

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
      #task-box("1. Bleskový překlad (zpaměti)")[
        - $20thin\% =$ #h(6pt) $dots$ #text(size: 13pt, fill: luma(90))[(zlomek)]
        - $1/4 =$ #h(6pt) $dots thin\%$
        - $4thin\% =$ #h(6pt) $dots$ #text(size: 13pt, fill: luma(90))[(zlomek)]
        - $0","15 =$ #h(6pt) $dots thin\%$
      ]
    ],
    [
      #task-box("2. Dvě rychlovky z minula")[
        *a)* Tenisky stojí *po slevě $25thin\%$* přesně 1~800~Kč. Původní cena?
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
// 3. BLOK 1 – ZADÁNÍ (1A–2B)
// ======================================================================

== Blok 1: Pravidlo „ZA SLOVEM NEŽ“ a geometrie

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.62em)

  #grid(
    columns: (1.18fr, 1fr),
    gutter: 14pt,
    [
      #task-box("1A. Porovnání částek (A = 160 Kč, B = 200 Kč)")[
        *a)* O kolik % je $B$ větší *než $A$*? \
        *b)* O kolik % je $A$ menší *než $B$*?
      ]
      #v(8pt)
      #task-box("2A. Čtverce K a L")[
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
            #box(width: 3.7cm, height: 2.55cm)[
              #place(top + left, dx: 0.05cm, dy: 0.45cm, rect(width: 1.36cm, height: 1.36cm, fill: luma(244), stroke: 1.1pt + black))
              #place(top + left, dx: 0.56cm, dy: 0.94cm, text(size: 13pt, weight: "bold")[K])
              #place(top + left, dx: 0.25cm, dy: 1.95cm, text(size: 11.5pt)[4 cm])

              #place(top + left, dx: 1.80cm, dy: 0.11cm, rect(width: 1.70cm, height: 1.70cm, fill: aqua.lighten(82%), stroke: 1.1pt + black))
              #place(top + left, dx: 2.50cm, dy: 0.78cm, text(size: 13pt, weight: "bold")[L])
              #place(top + left, dx: 2.22cm, dy: 1.95cm, text(size: 11.5pt)[5 cm])
            ]
          ],
        )
      ]
    ],
    [
      #bonus-box("1B. Změna obou rozměrů")[
        #grid(
          columns: (1fr, auto),
          gutter: 8pt,
          align: horizon,
          [
            Obdélníku prodloužíme délku o $20thin\%$ a šířku zkrátíme o $20thin\%$. \
            _O kolik % se změní jeho obsah?_
          ],
          [
            #box(width: 3.1cm, height: 1.6cm)[
              #place(top + left, dx: 0.1cm, dy: 0.35cm, rect(width: 1.6cm, height: 1.0cm, stroke: (paint: luma(130), thickness: 0.9pt, dash: "dashed")))
              #place(top + left, dx: 0.1cm, dy: 0.52cm, rect(width: 1.98cm, height: 0.83cm, stroke: 1.1pt + black))
              #place(top + left, dx: 1.0cm, dy: 0.02cm, text(size: 10pt, weight: "bold")[+20 %])
              #place(top + left, dx: 2.15cm, dy: 0.72cm, text(size: 10pt, weight: "bold")[−20 %])
            ]
          ],
        )
      ]
      #v(8pt)
      #bonus-box("2B. Objem vs. povrch kvádru")[
        #grid(
          columns: (1fr, auto),
          gutter: 8pt,
          align: horizon,
          [
            Kvádr $4 times 2 times 2 "cm"$ rozřízneme napůl na krychli o hraně $2 "cm"$. Objem klesl o $50thin\%$. \
            _O kolik % se zmenšil *povrch* krychle oproti kvádru?_
          ],
          [
            #box(width: 3.5cm, height: 2.35cm)[
              #let s2 = 0.34cm
              #let ox2 = 1.15cm
              #let oy2 = 1.05cm
              #draw-cuboid(0, 0, 0, 2, 2, 2, s2, ox2, oy2)
              #draw-cuboid(2.45, 0, 0, 4.45, 2, 2, s2, ox2, oy2)
              #place(top + left, dx: 2.26cm, dy: 1.88cm, text(size: 10pt, weight: "bold")[4 cm])
              #place(top + left, dx: 0.18cm, dy: 1.62cm, text(size: 10pt, weight: "bold")[2 cm])
              #place(top + left, dx: 0.0cm, dy: 0.75cm, text(size: 10pt, weight: "bold")[2])
            ]
          ],
        )
      ]
    ],
  )
]

// ======================================================================
// 4. BLOK 1 – TĚLESA Z KVÁDRŮ (3A + 3B)
// ======================================================================

== Blok 1: Tělesa z kvádrů (Cermat úloha 15)

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.62em)

  #grid(
    columns: (1.55fr, 1fr),
    gutter: 14pt,
    [
      #task-box("3A. Základní kvádr 2 × 1 × 1 cm, otvor v C: 1 × 1 × 1 cm")[
        #box(width: 100%, height: 4.15cm)[
          #let s = 0.43cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.3cm, 0.72cm)
          #place(top + left, dx: 0.3cm, dy: 1.48cm, text(size: 10.5pt, weight: "bold")[Zákl. kvádr])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 5.2cm, 0.52cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 5.2cm, 0.52cm)
          #place(top + left, dx: 5.05cm, dy: 1.65cm, text(size: 11.5pt, weight: "bold")[A])

          #draw-cuboid(0, 0, 0, 2, 1, 1, s, 9.5cm, 0.38cm)
          #draw-cuboid(0, 1, 0, 2, 2, 1, s, 9.5cm, 0.38cm)
          #draw-cuboid(0, 2, 0, 2, 3, 1, s, 9.5cm, 0.38cm)
          #place(top + left, dx: 9.25cm, dy: 1.75cm, text(size: 11.5pt, weight: "bold")[B])

          #let oxC = 14.1cm
          #let oyC = 0.52cm
          #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
          #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
          #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
          #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
          #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
          #place(top + left, dx: 13.95cm, dy: 1.85cm, text(size: 11.5pt, weight: "bold")[C])

          #place(top + left, dx: 0.1cm, dy: 2.38cm, box(width: 100%, [
            *1.* O kolik % větší je objem B než A? \
            *2.* O kolik % menší je objem B než C? \
            *3.* O kolik % se zvětší objem C zaplněním otvoru?
          ]))
        ]
        #v(2pt)
        #text(size: 12.8pt)[
          *A)* 10 % #h(7pt) *B)* 25 % #h(7pt) *C)* 33 % #h(7pt) *D)* 40 % #h(7pt) *E)* 50 % #h(7pt) *F)* více než 50 %
        ]
      ]
    ],
    [
      #bonus-box("3B. Úprava tělesa C")[
        Kdybychom z původního tělesa $C$ odebrali jeden celý základní kvádr, o kolik procent by byl objem tohoto upraveného tělesa $C$ větší než objem tělesa $B$?
        #v(3.5em)
      ]
    ],
  )
]

// ======================================================================
// 5. BLOK 1 – VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#[
  #set text(size: 15pt)
  #set par(leading: 0.85em)
  #set list(spacing: 0.65em)

  #grid(
    columns: (1.25fr, 1fr),
    gutter: 18pt,
    [
      *Hlavní trať (1A–3A):*
      - *1A:* *a)* $40/160 = bold(25thin\%)$ #h(8pt) *b)* $40/200 = bold(20thin\%)$
      - *2A Čtverce:* \
        *a)* Obvody $16, 20 "cm" arrow 4/16 = bold(25thin\%)$ \
        *b)* Obsahy $16, 25 "cm"^2 arrow 9/25 = bold(36thin\%)$
      - *3A Tělesa ($A=2, B=3, C=5$ kvádrů):* \
        *1.* $(3-2)/2 = bold(50thin\%)$ (*E*) \
        *2.* $(5-3)/5 = bold(40thin\%)$ (*D*) \
        *3.* Otvor $= 1 "cm"^3$, $C = 10 "cm"^3 arrow 1/10 = bold(10thin\%)$ (*A*)
    ],
    [
      *#bolt-icon(w: 10pt, h: 14pt) Bonusy (1B–3B):*
      - *1B Obdélník:* \
        $1","2 dot 0","8 = 0","96 arrow$ *zmenší se o $bold(4thin\%)$*
      - *2B Kvádr vs. krychle:* \
        $S_"kvádr" = 2(8+8+4) = 40 "cm"^2$ \
        $S_"krychle" = 6 dot 4 = 24 "cm"^2$ \
        Zmenšení: $16/40 = bold(40thin\%)$
      - *3B Upravené C:* \
        $C' = 4$ kvádry, $B = 3$ kvádry: \
        $(4-3)/3 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

// ======================================================================
// 6. BLOK 2 – ZADÁNÍ (1A–2B)
// ======================================================================

== Blok 2: Úlohy „bez čísel“ (Trik se stovkou)

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.65em)

  #grid(
    columns: (1.15fr, 1fr),
    gutter: 14pt,
    [
      #task-box("1A. Trik „Dosaď si stovku“")[
        Petr má o $25thin\%$ více peněz než Pavel.
        #v(4pt)
        *a)* Zvol si, že Pavel má $100 "Kč"$. Kolik má Petr? \
        *b)* O kolik % má Pavel méně peněz než Petr?
      ]
      #v(8pt)
      #task-box("2A. Autobus A ⇄ B (bez čísel)")[
        Zpáteční cesta trvala o $20thin\%$ kratší dobu než cesta tam. \
        _O kolik % byla doba cesty tam delší než doba zpáteční cesty?_
      ]
    ],
    [
      #bonus-box("1B. Návrat po poklesu")[
        Akcie firmy první měsíc klesly o $20thin\%$. \
        _O kolik % musí v druhém měsíci vzrůst z této snížené hodnoty, aby se vrátily na původní cenu?_
      ]
      #v(8pt)
      #bonus-box("2B. Zpětný chod (4bodový Cermat)")[
        Cena stanu byla před sezónou zvýšena o $25thin\%$. Po sezóně byla nová cena snížena o $12thin\%$ na konečných 3~300~Kč. \
        _Vypočítej původní cenu stanu._
      ]
    ],
  )
]

// ======================================================================
// 7. BLOK 2 – NEÚPLNÁ TABULKA (3A + 3B)
// ======================================================================

== Blok 2: Neúplná tabulka – Prodej kol

#[
  #set text(size: 15pt)
  #set par(leading: 0.68em)

  #task-box("3A. Doplň tabulku a odpověz:")[
    #table(
      columns: (auto, 1fr, 1fr, 1.55fr, 1fr),
      align: center + horizon,
      stroke: 0.9pt + black,
      fill: (_, y) => if y == 0 { aqua.lighten(88%) } else { none },
      inset: (x: 8pt, y: 8pt),
      [*Období*], [*Horská (ks)*], [*Ostatní (ks)*], [*Celkem (ks)*], [*Podíl horských*],
      [*Jaro*], [80], [?], [?], [$40thin\%$],
      [*Léto*], [?], [?], [_(o $25thin\%$ více než na jaře)_], [$36thin\%$],
    )
    #v(6pt)
    #grid(
      columns: (1.25fr, 1fr),
      gutter: 14pt,
      [
        *a)* Kolik všech kol se prodalo na jaře a kolik v létě? \
        *b)* O kolik kusů více horských kol v létě než na jaře? \
        *c)* O kolik % vzrostl prodej horských kol v létě oproti jaru?
      ],
      [
        #bonus-box("3B. Bonus k tabulce 3A")[
          O kolik % vzrostl v létě oproti jaru počet prodaných *ostatních (nehorských)* kol?
        ]
      ],
    )
  ]
]

// ======================================================================
// 8. BLOK 2 – VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.78em)
  #set list(spacing: 0.55em)

  #grid(
    columns: (1.25fr, 1fr),
    gutter: 16pt,
    [
      *Hlavní trať (1A–3A):*
      - *1A:* Pavel $= 100$, Petr $= bold(125 "Kč")$ $arrow 25/125 = bold(20thin\%)$
      - *2A:* Tam $= 100$, zpět $= 80 arrow 20/80 = bold(25thin\%)$
      - *3A Prodej kol:* \
        #table(
          columns: (auto, 1fr, 1fr, 1fr, 1fr),
          align: center + horizon,
          stroke: 0.7pt + black,
          fill: (_, y) => if y == 0 { luma(242) } else { none },
          inset: (x: 5pt, y: 4pt),
          [], [*Horská*], [*Ostatní*], [*Celkem*], [*Podíl*],
          [*Jaro*], [80], [*120*], [*200*], [$40thin\%$],
          [*Léto*], [*90*], [*160*], [*250*], [$36thin\%$],
        )
        *a)* Jaro *200*, léto *250* #h(8pt) *b)* $90-80 = bold(10 "ks")$ \
        *c)* $10/80 = 1/8 = bold(12","5thin\%)$ #text(size: 0.85em, fill: luma(80))[_(Past: $40-36=4thin\%$!)_]
    ],
    [
      *#bolt-icon(w: 10pt, h: 14pt) Bonusy (1B–3B):*
      - *1B Akcie:* $100 arrow 80 arrow 20/80 = bold(25thin\%)$
      - *2B Stan:* \
        $1","25 dot 0","88 = 1","10$ \
        $1","1 x = 3 thin 300 arrow bold(x = 3 thin 000 "Kč")$
      - *3B Ostatní kola:* \
        Jaro $120$, léto $160$: \
        $40/120 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

// ======================================================================
// 9. BLOK 3 – KOLÁČOVÝ GRAF (1A + 1B)
// ======================================================================

== Blok 3: Koláčový graf – Anketa sportů

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.64em)

  #grid(
    columns: (1.62fr, 1fr),
    gutter: 14pt,
    [
      #task-box("1A. Víme, že plavání zvolilo přesně 18 žáků")[
        #grid(
          columns: (auto, 1fr),
          gutter: 14pt,
          align: horizon,
          [
            #box(width: 6.2cm, height: 5.8cm)[
              #let cx = 3.1cm
              #let cy = 2.9cm
              #let r = 2.75cm
              #pie-slice(cx, cy, r, -90, 36, fill: aqua.lighten(60%))
              #pie-slice(cx, cy, r, 36, 126, fill: aqua.lighten(84%))
              #pie-slice(cx, cy, r, 126, 180, fill: aqua.lighten(38%))
              #pie-slice(cx, cy, r, 180, 270, fill: white)

              #pie-label(cx, cy, r, -27, 0.56)[#text(size: 12.5pt)[*Fotbal*\ 35 %]]
              #pie-label(cx, cy, r, 81, 0.57)[#text(size: 12.5pt)[*Basket.*\ 25 %]]
              #pie-label(cx, cy, r, 153, 0.58)[#text(size: 11.5pt)[*Plavání*\ 15 %]]
              #pie-label(cx, cy, r, 225, 0.56)[#text(size: 12.5pt)[*Ostatní*\ *? %*]]
            ]
          ],
          [
            *a)* Kolik % tvoří „Ostatní sporty“?
            #v(10pt)
            *b)* Kolik žáků se ankety zúčastnilo celkem?
            #v(10pt)
            *c)* O kolik žáků více zvolilo fotbal než ostatní sporty?
          ],
        )
      ]
    ],
    [
      #bonus-box("1B. Středový úhel")[
        Kolik stupňů má středový úhel výseče *„Fotbal“ ($35thin\%$)* v kruhovém grafu z úlohy 1A?
        #v(5em)
      ]
    ],
  )
]

// ======================================================================
// 10. BLOK 3 – SLOUPCOVÝ GRAF (2A + 2B)
// ======================================================================

== Blok 3: Sloupcový graf – Návštěvnost muzea

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.64em)

  #grid(
    columns: (1.58fr, 1fr),
    gutter: 14pt,
    [
      #task-box("2A. Z grafu návštěvnosti muzea urči:")[
        #grid(
          columns: (auto, 1fr),
          gutter: 14pt,
          align: horizon,
          [
            #box(width: 7.2cm, height: 5.4cm)[
              #let x0 = 1.15cm
              #let y0 = 4.65cm
              #let gw = 5.8cm
              #let dy = 0.59cm
              #for i in range(8) {
                let yy = y0 - i * dy
                let val = i * 50
                place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 1.1pt + black } else { 0.5pt + luma(195) }))
                place(top + left, dx: 0cm, dy: yy - 0.18cm, box(width: 1.0cm, align(right, text(size: 11pt, fill: luma(60))[#val])))
              }
              #place(top + left, line(start: (x0, y0), end: (x0, y0 - 7.35 * dy), stroke: 1.1pt + black))
              #place(top + left, dx: x0 + 0.55cm, dy: y0 - 5 * dy, rect(width: 1.1cm, height: 5 * dy, fill: aqua.lighten(72%), stroke: 0.95pt + black))
              #place(top + left, dx: x0 + 2.35cm, dy: y0 - 7 * dy, rect(width: 1.1cm, height: 7 * dy, fill: aqua.lighten(45%), stroke: 0.95pt + black))
              #place(top + left, dx: x0 + 4.15cm, dy: y0 - 4 * dy, rect(width: 1.1cm, height: 4 * dy, fill: aqua.lighten(85%), stroke: 0.95pt + black))
              #place(top + left, dx: x0 + 0.38cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 11.5pt)[Pátek])))
              #place(top + left, dx: x0 + 2.18cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 11.5pt)[Sobota])))
              #place(top + left, dx: x0 + 3.98cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 11.5pt)[Neděle])))
            ]
          ],
          [
            *a)* O kolik % byla návštěvnost v sobotu vyšší než v pátek?
            #v(14pt)
            *b)* Kolik % ze všech návštěvníků za všechny tři dny přišlo v neděli?
          ],
        )
      ]
    ],
    [
      #bonus-box("2B. Rovnice s x (Sleva + doprava)")[
        Bunda stála ve dvou internetových obchodech stejně ($x "Kč"$).
        #v(6pt)
        - 1. obchod: sleva $20thin\%$ + doprava $90 "Kč"$
        - 2. obchod: sleva $35thin\%$ + doprava $270 "Kč"$
        #v(6pt)
        V obou zaplatíme celkem stejně. _Jaká byla původní cena bundy?_
      ]
    ],
  )
]

// ======================================================================
// 10. BLOK 3 – NEÚPLNÝ SLOUPCOVÝ GRAF (3A + 3B)
// ======================================================================

== Blok 3: Neúplný sloupcový graf – Výběr SŠ

#[
  #set text(size: 14.5pt)
  #set par(leading: 0.64em)

  #grid(
    columns: (1.58fr, 1fr),
    gutter: 14pt,
    [
      #task-box("3A. Technickou školu si vybralo přesně 20 % všech dotázaných")[
        #grid(
          columns: (auto, 1fr),
          gutter: 14pt,
          align: horizon,
          [
            #box(width: 7.4cm, height: 5.5cm)[
              #let x0 = 0.95cm
              #let y0 = 4.75cm
              #let gw = 6.2cm
              #let dy = 0.78cm
              #for i in range(6) {
                let yy = y0 - i * dy
                let val = i * 15
                place(top + left, line(start: (x0, yy), end: (x0 + gw, yy), stroke: if i == 0 { 1.1pt + black } else { 0.5pt + luma(195) }))
                place(top + left, dx: 0cm, dy: yy - 0.18cm, box(width: 0.80cm, align(right, text(size: 11pt, fill: luma(60))[#val])))
              }
              #place(top + left, line(start: (x0, y0), end: (x0, y0 - 5.35 * dy), stroke: 1.1pt + black))
              #place(top + left, dx: x0 + 0.35cm, dy: y0 - 4 * dy, rect(width: 1.0cm, height: 4 * dy, fill: aqua.lighten(52%), stroke: 0.95pt + black))
              #place(top + left, dx: x0 + 1.85cm, dy: y0 - 3 * dy, rect(width: 1.0cm, height: 3 * dy, fill: aqua.lighten(72%), stroke: 0.95pt + black))
              #place(top + left, dx: x0 + 3.35cm, dy: y0 - 2.45 * dy, rect(width: 1.0cm, height: 2.45 * dy, fill: luma(248), stroke: (paint: luma(80), thickness: 1.1pt, dash: "dashed")))
              #place(top + left, dx: x0 + 3.35cm, dy: y0 - 1.55 * dy, box(width: 1.0cm, align(center, text(size: 18pt, weight: "bold", fill: luma(70))[?])))
              #place(top + left, dx: x0 + 4.85cm, dy: y0 - 1 * dy, rect(width: 1.0cm, height: 1 * dy, fill: aqua.lighten(86%), stroke: 0.95pt + black))

              #place(top + left, dx: x0 + 0.12cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 10.5pt)[Gymn.])))
              #place(top + left, dx: x0 + 1.62cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 10.5pt)[Ekonom.])))
              #place(top + left, dx: x0 + 3.12cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 10.5pt)[Techn. *?*])))
              #place(top + left, dx: x0 + 4.62cm, dy: y0 + 0.14cm, box(width: 1.45cm, align(center, text(size: 10.5pt)[Učiliště])))
            ]
          ],
          [
            *a)* Kolik deváťáků celkem a kolik na technické?
            #v(6pt)
            *b)* O kolik % méně si vybralo ekonomickou než gymnázium?
            #v(6pt)
            *c)* Kolik % ze všech si vybralo ekonomickou?
          ],
        )
      ]
    ],
    [
      #bonus-box("3B. Přesun mezi sloupci")[
        Po dni otevřených dveří si 15~žáků rozmyslelo gymnázium a přehlásili se na technickou školu.
        #v(8pt)
        *a)* O kolik % *vzrostl* počet zájemců o technickou školu?
        #v(8pt)
        *b)* O kolik % *klesl* počet zájemců o gymnázium?
      ]
    ],
  )
]

// ======================================================================
// 11. BLOK 3 – VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#[
  #set text(size: 15pt)
  #set par(leading: 0.85em)
  #set list(spacing: 0.62em)

  #grid(
    columns: (1.25fr, 1fr),
    gutter: 18pt,
    [
      *Hlavní trať (1A–3A):*
      - *1A Koláčový graf:* \
        *a)* $100 - 75 = bold(25thin\%)$ #h(8pt) *b)* $18 : 0","15 = bold(120 "žáků")$ \
        *c)* $35thin\% - 25thin\% = 10thin\%$ ze $120 = bold(12 "žáků")$
      - *2A Muzeum:* \
        *a)* $100/250 = bold(40thin\%)$ #h(8pt) *b)* $200/800 = bold(25thin\%)$
      - *3A Výběr SŠ:* \
        *a)* Známé $= 120 = 80thin\%$ $arrow$ celkem $bold(150 "žáků")$, technická $bold(30 "žáků")$ \
        *b)* $(60-45)/60 = bold(25thin\%)$ #h(8pt) *c)* $45/150 = bold(30thin\%)$
    ],
    [
      *#bolt-icon(w: 10pt, h: 14pt) Bonusy (1B–3B):*
      - *1B Středový úhel:* \
        $0","35 dot 360 degree = bold(126 degree)$ \
        #text(size: 0.85em, fill: luma(80))[($10thin\% = 36 degree arrow 3 dot 36 degree + 18 degree$)]
      - *2B E-shopy (rovnice):* \
        $0","8x + 90 = 0","65x + 270$ \
        $0","15x = 180 arrow bold(x = 1 thin 200 "Kč")$
      - *3B Přesun 15 žáků:* \
        *a)* Technická $30 arrow 45$: $15/30 = bold(+50thin\%)$ \
        *b)* Gymnázium $60 arrow 45$: $15/60 = bold(-25thin\%)$
    ],
  )
]

// ======================================================================
// 12. ZÁVĚR (VSTUPENKA ZE DVEŘÍ)
// ======================================================================

== Vstupenka ze dveří

#[
  #set text(size: 16pt)

  #grid(
    columns: (1.1fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1. Chybějící sloupec")[
        V grafu chybí údaj pro čtvrtek, který tvoří přesně $25thin\%$ všech prodaných lístků za týden. Ostatní dny dohromady = $60$ lístků. \
        _Kolik lístků se prodalo ve čtvrtek?_
      ]
    ],
    [
      #task-box("2. Procenta bez čísel („NEŽ“ + stovka)")[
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
