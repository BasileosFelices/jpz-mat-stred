#set page(
  paper: "a4",
  margin: (x: 11mm, y: 7.5mm),
  footer: context [
    #set text(size: 7.5pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Rozbor 1. testu],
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
#show math.equation: set text(size: 1.06em)

// CERMAT styl: ostrý černý rámeček
#let cermat-box(fill: none, stroke: 0.75pt + black, inset: (x: 8pt, y: 5.5pt), body) = {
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

// ======================================================================
// STRANA 1: ROZCVIČKA + BLOK 1 + BLOK 2
// ======================================================================

#grid(
  columns: (1fr, auto),
  align: bottom,
  [
    #text(size: 13pt, weight: "bold")[Pracovní list: Rozbor 1. testu]
  ],
  align(right)[
    #text(size: 8.5pt)[Jméno: #box(line(length: 4.2cm, stroke: 0.5pt + black))]
  ],
)
#v(2.5pt)
#line(length: 100%, stroke: 1pt + black)
#v(6pt)

// ROZCVIČKA
*Rozcvička*
#v(3pt)
#grid(
  columns: (1.12fr, 0.98fr),
  gutter: 12pt,
  [
    #cermat-box[
      *1. Převod objemu:* Vypočtěte, o kolik litrů je objem $0","8 thin "m"^3$ větší než objem $150 thin "l"$. #text(size: 8pt, fill: luma(90))[_(Nápověda: $1 thin "m"^3 = 1 thin 000 thin "dm"^3$.)_]
      #v(26pt)
      #align(right)[O #dot-line(1.6cm) l]
    ]
  ],
  [
    #cermat-box[
      *2. Mocniny desetinných čísel:* Vypočtěte:
      #v(4pt)
      $(1","3^2 + 0","9^2) : 5 =$
      #v(18pt)
      #align(right)[Výsledek: #dot-line(1.6cm)]
    ]
  ],
)

#v(9pt)

// ======================================================================
// BLOK 1: ROVNICE „JEDEN BALÍK“ A SLOŽENÝ ZLOMEK
// ======================================================================
*Blok 1: Rovnice „jeden balík“ a složený zlomek* #text(size: 8pt, fill: luma(105))[_(nejdřív roznásob závorku; pozor na krácení křížem)_]
#v(3pt)

#grid(
  columns: (1.08fr, 0.92fr),
  gutter: 12pt,
  [
    #cermat-box[
      *1A. Rovnice* #text(size: 8pt, fill: luma(90))[_(nejdřív roznásob závorku!)_] \
      Řešte rovnici (uveďte celý postup):
      #v(4pt)
      #align(center)[
        $ 7/5 + (x - 3/8) dot 4 = 3/5 x + 33/10 $
      ]
      #v(114pt)
      #align(right)[$x =$ #dot-line(1.8cm)]
    ]
  ],
  [
    #cermat-box[
      *2A. Složený zlomek* #text(size: 8pt, fill: luma(90))[_(pozor na krácení křížem!)_] \
      Vypočtěte a výsledek zapište zlomkem v základním tvaru:
      #v(4pt)
      #align(center)[
        $ display((3/4 - 2/3) / (0","75 - 4/9 dot 3/8)) = $
      ]
      #v(92pt)
      #align(right)[Výsledek: #dot-line(1.8cm)]
    ]
  ],
)

#v(9pt)

// ======================================================================
// BLOK 2: CO ODEŠLO VS. CO ZBYLO (DVOJČE ÚLOHY 5)
// ======================================================================
*Blok 2: Co odešlo vs. Co ZBYLO* #text(size: 8pt, fill: luma(105))[_(ala úloha 5)_]
#v(3pt)

#cermat-box[
  *1A. Bleskový překlad* #text(size: 8pt, fill: luma(90))[_(sleduj, co ZBYLO)_] – doplň výrazem s $x$, jaká část sbírky zůstala doma:
  #v(5pt)
  #grid(
    columns: (1fr, 1.12fr),
    gutter: 14pt,
    [
      *a)* Lukáš má $x$ komiksů a půjčil $2/7$ sbírky \
      #v(3pt)
      $arrow$ zbylo mu #dot-line(2.2cm)
    ],
    [
      *b)* Terka má $x + 10$ knih a darovala $3/8$ sbírky \
      #v(3pt)
      $arrow$ zbylo jí #dot-line(2.6cm)
    ],
  )
  #v(4pt)
]

#v(7pt)

#cermat-box[
  *2A. Cermat slovní úloha (dvojče úlohy 5):* \
  Bára má ve sbírce o $5$ figurek více než Klára. Obě dívky zapůjčily část své sbírky na školní výstavu. Bára zapůjčila *dvě pětiny* své sbírky a Klára *jednu čtvrtinu* své sbírky. Po zapůjčení zůstal doma oběma dívkám *stejný* počet figurek.
  #v(5pt)
  *Určete:*
  - *a)* kolik figurek má ve své sbírce Bára,
  - *b)* kolik figurek zapůjčila Klára na výstavu.
  #v(140pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    align(right)[*a)* Bára má #dot-line(1.6cm) figurek],
    align(right)[*b)* Klára zapůjčila #dot-line(1.6cm) figurek],
  )
]

#pagebreak()

// ======================================================================
// STRANA 2: BLOK 3 + DOMÁCÍ CVIČENÍ (DRIL + DOBROVOLNÁ ODVETA + KLÍČ)
// ======================================================================

*Blok 3: Rychlé body z konce testu* #text(size: 8pt, fill: luma(105))[_(dvojče úlohy 11)_]
#v(3pt)

#grid(
  columns: (0.95fr, 1.05fr),
  gutter: 12pt,
  [
    #cermat-box[
      *1A. Rychlé 2 body* #text(size: 8pt, fill: luma(90))[_(dvojče 11.1 – přes dílky)_] \
      První den se na trhu prodaly *čtyři sedminy* celkového množství třešní. Druhý den se prodalo zbývajících $45 thin "kg"$ třešní. \
      Kolik kg třešní se prodalo za oba dny dohromady?
      #v(80pt)
      #align(right)[Celkem: #dot-line(1.6cm) kg]
    ]
  ],
  [
    #cermat-box[
      *2A. Procenta a zlomky* #text(size: 8pt, fill: luma(90))[_(dvojče 11.2 – pozor na „zbylo“)_] \
      Po prvním dni sklizně *zbylo* v sadu $60thin\%$ nesklizených jablek. Druhý den se sklidilo $70 thin "kg"$ a třetí den byla sklizena zbývající *jedna čtvrtina* všech jablek. \
      Kolik kg jablek se sklidilo celkem?
      #v(80pt)
      #align(right)[Celkem: #dot-line(1.6cm) kg]
    ]
  ],
)

#v(10pt)
#line(length: 100%, stroke: 0.85pt + black)
#v(6pt)

// ======================================================================
// DOMÁCÍ CVIČENÍ
// ======================================================================
#text(size: 10.5pt, weight: "bold")[Domácí cvičení] 
#v(5pt)

// A) POVINNÝ DOMÁCÍ DRIL
*A) Domácí dril na 15 minut*
#v(3pt)
#cermat-box[
  #grid(
    columns: (1.02fr, 1.08fr),
    gutter: 14pt,
    [
      *1. Převody objemů:*
      #v(3pt)
      *a)* O kolik litrů je $1","4 thin "m"^3$ větší než $350 thin "l"$? #h(1fr) #box[#dot-line(1.3cm) l]
      #v(5pt)
      *b)* Vypočítej v litrech: \
      #h(10pt) $0","06 thin "m"^3 + 2 thin 500 thin "cm"^3 =$ #dot-line(1.4cm) l
      #v(9pt)
      *2. Desetinné mocniny:*
      #v(3pt)
      $(1","4^2 - 0","8^2) : 6 =$ #dot-line(1.5cm)
      #v(9pt)
      *3. Zlomky* #text(size: 7.8pt, fill: luma(90))[_(přednost násobení a znaménka – dvojče 3.1)_]:
      #v(3pt)
      $-5/8 + 5/8 dot (0","2 - 1) - (-3/8) =$ #dot-line(1.4cm)
    ],
    [
      *4. Složený zlomek* #text(size: 7.8pt, fill: luma(90))[_(dvojče 3.2)_]:
      #v(4pt)
      #align(center)[
        $display((2/3 - 3/5) / (0","5 - 3/10 dot 5/9)) =$ #h(4pt) #dot-line(1.5cm)
      ]
      #v(16pt)
      *5. Rovnice* #text(size: 7.8pt, fill: luma(90))[_(nejdřív roznásob závorku – dvojče 4)_]:
      #v(4pt)
      #align(center)[
        $ 3/4 + (x - 5/12) dot 6 = 1/2 x + 15/4 $
      ]
      #v(12pt)
      #align(right)[$x =$ #dot-line(1.5cm)]
    ],
  )
]

#v(8pt)

// B) DOBROVOLNÁ ODVETA ZA TEST
*B) Dobrovolná procvičení k zbytku testu* 
#v(3pt)
#cermat-box(fill: luma(250))[
  *D1. Lovec chyb (dvojče 3.1):* Žák počítal $-3/5 + 3/5 dot (0","25 - 1) - (-3/20)$ takto: _„Sečtu $-3/5 + 3/5 = 0$, takže $0 dot (-0","75) - 3/20 = -3/20$.“_ Najdi *dvě chyby* a příklad správně vypočítej.
  #v(6pt)
  *D2. Rozehřátí na zbytek (dvojče úlohy 5):* Ema má o $100 thin "Kč"$ více než Sofie. Ema utratila polovinu svých peněz a Sofie čtvrtinu svých peněz. Po nákupu mají obě sestry stejně peněz. Kolik korun měla původně Sofie?
  #v(6pt)
  *D3. Tři stánky (dvojče 11.3):* Na každém ze stánků A, B, C měli ráno stejnou zásobu meruněk ($x thin "kg"$). V poledne na stánku A zbylo $75thin\%$ jeho zásoby, na stánku B zbylo $55thin\%$ jeho zásoby a na stánku C zbylo $70 thin "kg"$ meruněk. Po poledni si stánky celkové zbývající množství meruněk mezi sebe rovnoměrně rozdělí. Na každém stánku tak budou k prodeji *tři pětiny* jeho původní zásoby.
  #v(3pt)
  #h(10pt) *a)* Vyjádřete pomocí $x$, kolik kg meruněk je celkem na všech třech stáncích po rozdělení. \
  #h(10pt) *b)* Vypočítejte ranní zásobu meruněk na jednom stánku ($x$).
]

#v(1fr)
#line(length: 100%, stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
#v(3pt)
#[
  #set text(size: 7.3pt, fill: luma(80))
  #set par(leading: 0.44em)
  *Klíč k domácímu cvičení (pro sebekontrolu doma):* \
  *Dril 1:* *a)* $1 thin 400 - 350 = bold(1 thin 050 thin "l")$, *b)* $60 + 2","5 = bold(62","5 thin "l")$ _(protože $1 thin 000 thin "cm"^3 = 1 thin "l"$)_ |
  *Dril 2:* $(1","96 - 0","64) : 6 = 1","32 : 6 = bold(0","22)$ |
  *Dril 3:* $0","2 - 1 = -4/5 arrow -5/8 - 4/8 + 3/8 = -6/8 = bold(-3/4)$ |
  *Dril 4:* čitatel $1/15$, jmenovatel $1/2 - 1/6 = 1/3 arrow 1/15 dot 3 = bold(1/5)$ |
  *Dril 5:* $3/4 + 6x - 5/2 = 1/2 x + 15/4 slash dot 4 arrow 3 + 24x - 10 = 2x + 15 arrow 22x = 22 arrow bold(x = 1)$ \
  *D1:* Chyby: sečtení před násobením a ztráta mínus u $-(-3/20)$. Správně: $-3/5 - 9/20 + 3/20 = -18/20 = bold(-9/10)$ |
  * D2:* $1/2 (x + 100) = 3/4 x slash dot 4 arrow 2x + 200 = 3x arrow bold(x = 200 thin "Kč")$ |
  * D3:* *a)* $3 dot 3/5 x = bold(1","8x)$, *b)* $0","75x + 0","55x + 70 = 1","8x arrow 0","5x = 70 arrow bold(x = 140 thin "kg")$
]
