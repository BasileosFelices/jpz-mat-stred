#set page(
  paper: "a4",
  margin: (x: 10mm, y: 5.5mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.8pt,
  lang: "cs",
)

#set par(leading: 0.46em)
#set list(spacing: 0.35em)
#show math.equation: set text(size: 1.05em)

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

#let strip(title, body) = {
  block(
    width: 100%,
    height: 100%,
    inset: (y: 3.5mm),
    [
      *#title*
      #v(4pt)
      #body
    ],
  )
}

#grid(
  columns: 1fr,
  rows: (1.06fr, 1.00fr, 0.94fr),
  stroke: (_, y) => (
    bottom: if y < 2 { (paint: luma(140), thickness: 0.55pt, dash: "dashed") } else { none },
  ),

  // ====================================================================
  // STRIP 1: BONUS – BLOK 1
  // ====================================================================
  strip("Bonus – Blok 1")[
    #grid(
      columns: (1fr, 1.25fr),
      gutter: 10pt,
      [
        #cermat-box[
          #grid(
            columns: (1fr, auto),
            gutter: 6pt,
            [
              *1B.* Obdélníku prodloužíme délku o $20thin\%$ a šířku zkrátíme o $20thin\%$. O kolik procent se změní jeho obsah?
            ],
            [
              #box(width: 2.1cm, height: 1.15cm)[
                #place(top + left, dx: 0.08cm, dy: 0.24cm, rect(width: 1.05cm, height: 0.70cm, stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed")))
                #place(top + left, dx: 0.08cm, dy: 0.36cm, rect(width: 1.32cm, height: 0.58cm, stroke: 0.75pt + black))
                #place(top + left, dx: 0.68cm, dy: 0.02cm, text(size: 6.5pt, weight: "bold")[+20 %])
                #place(top + left, dx: 1.44cm, dy: 0.48cm, text(size: 6.5pt, weight: "bold")[−20 %])
              ]
            ],
          )
          #v(16pt)
          #align(right)[#dot-line(2.6cm) o #dot-line(1.1cm) %]
        ]
      ],
      [
        #cermat-box[
          #grid(
            columns: (1fr, auto),
            gutter: 6pt,
            [
              *2B.* Kvádr má rozměry $4 times 2 times 2 "cm"$. Rozřízneme ho přesně napůl, čímž získáme krychli o hraně $2 "cm"$. Objem se zmenšil o $50thin\%$. O kolik procent se zmenšil *povrch* krychle oproti původnímu kvádru?
            ],
            [
              #box(width: 2.35cm, height: 1.60cm)[
                #let s2 = 0.22cm
                #let ox2 = 0.74cm
                #let oy2 = 0.70cm
                #draw-cuboid(0, 0, 0, 2, 2, 2, s2, ox2, oy2)
                #draw-cuboid(2.45, 0, 0, 4.45, 2, 2, s2, ox2, oy2)
                #place(top + left, dx: 1.48cm, dy: 1.26cm, text(size: 6.3pt)[4 cm])
                #place(top + left, dx: 0.14cm, dy: 1.08cm, text(size: 6.3pt)[2 cm])
                #place(top + left, dx: 0.00cm, dy: 0.48cm, text(size: 6.3pt)[2])
              ]
            ],
          )
          #v(6pt)
          #align(right)[O #dot-line(1.5cm) %]
        ]
      ],
    )

    #v(5pt)

    #cermat-box[
      *3B.* Kdybychom z původního tělesa C (z úlohy 1.3) odebrali jeden celý základní kvádr, o kolik procent by byl objem tohoto upraveného tělesa C větší než objem tělesa B?
      #v(14pt)
      #align(right)[O #dot-line(1.6cm) %]
    ]
  ],

  // ====================================================================
  // STRIP 2: BONUS – BLOK 2
  // ====================================================================
  strip("Bonus – Blok 2")[
    #grid(
      columns: (1fr, 1.15fr),
      gutter: 10pt,
      [
        #cermat-box[
          *1B.* Akcie firmy první měsíc klesly o $20thin\%$. O kolik procent musí v druhém měsíci vzrůst z této snížené hodnoty, aby se vrátily přesně na svou původní cenu?
          #v(26pt)
          #align(right)[O #dot-line(1.5cm) %]
        ]
      ],
      [
        #cermat-box[
          *2B.* Cena stanu byla před sezónou zvýšena o $25thin\%$. Po sezóně byla tato nová cena snížena o $12thin\%$ na konečných 3~300~Kč. Vypočítej původní cenu stanu před zdražením.
          #v(26pt)
          #align(right)[Původní cena: #dot-line(1.6cm) Kč]
        ]
      ],
    )

    #v(5pt)

    #cermat-box[
      *3B.* Z dat v tabulce úlohy 2.3 (Prodej kol) vypočítej, o kolik procent vzrostl v létě oproti jaru počet prodaných *ostatních (nehorských)* kol.
      #v(18pt)
      #align(right)[O #dot-line(1.6cm) %]
    ]
  ],

  // ====================================================================
  // STRIP 3: BONUS – BLOK 3
  // ====================================================================
  strip("Bonus – Blok 3")[
    #grid(
      columns: (0.88fr, 1.35fr),
      gutter: 10pt,
      [
        #cermat-box[
          *1B.* Kolik stupňů má středový úhel výseče „Fotbal“ ($35thin\%$) v kruhovém grafu z úlohy 3.1?
          #v(36pt)
          #align(right)[#dot-line(1.5cm) °]
        ]
      ],
      [
        #cermat-box[
          *2B.* Bunda stála ve dvou internetových obchodech původně stejně ($x "Kč"$). První obchod ji zlevnil o $20thin\%$, ale účtuje $90 "Kč"$ za dopravu. Druhý ji zlevnil o $35thin\%$, ale doprava stojí $270 "Kč"$. V obou obchodech zaplatíme celkem stejně. Jaká byla původní cena bundy?
          #v(16pt)
          #align(right)[Původní cena: #dot-line(1.6cm) Kč]
        ]
      ],
    )

    #v(5pt)

    #cermat-box[
      *3B.* K úloze 3.3 (Výběr SŠ): Po dni otevřených dveří si 15~žáků rozmyslelo gymnázium a přehlásili se na technickou školu.
      #v(4pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 14pt,
        [*a)* O kolik % *vzrostl* počet zájemců o technickou školu? #align(right)[#box[#dot-line(1.1cm) %]]],
        [*b)* O kolik % *klesl* počet zájemců o gymnázium? #align(right)[#box[#dot-line(1.1cm) %]]],
      )
    ]
  ],
)
