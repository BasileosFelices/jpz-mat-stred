#set page(
  paper: "a4",
  margin: (x: 11mm, y: 8mm),
  footer: context [
    #set text(size: 7.5pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Procenta a výpočetní trojúhelník],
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

#let drill-item(num, prompt, work-len: 2.0cm, ans-len: 1.3cm) = {
  grid(
    columns: (1fr, auto),
    align: bottom,
    [#text(weight: "bold")[#num] #prompt],
    [#dot-line(work-len) $=$ #dot-line(ans-len)],
  )
}

// Izometrické kreslení kvádrů (rozměry v cm, jednotka s)
#let iso-proj(x, y, z, s) = {
  (
    (x - y) * 0.866 * s,
    (x + y) * 0.5 * s - z * s,
  )
}

#let draw-cuboid(x0, y0, z0, x1, y1, z1, s, ox, oy) = {
  let p(x, y, z) = {
    let (px, py) = iso-proj(x, y, z, s)
    (ox + px, oy + py)
  }
  // Horní stěna (z = z1)
  place(top + left, polygon(
    fill: luma(248),
    stroke: 0.65pt + black,
    p(x0, y0, z1), p(x1, y0, z1), p(x1, y1, z1), p(x0, y1, z1),
  ))
  // Pravá přední stěna (x = x1)
  place(top + left, polygon(
    fill: luma(205),
    stroke: 0.65pt + black,
    p(x1, y0, z0), p(x1, y1, z0), p(x1, y1, z1), p(x1, y0, z1),
  ))
  // Levá přední stěna (y = y1)
  place(top + left, polygon(
    fill: luma(228),
    stroke: 0.65pt + black,
    p(x0, y1, z0), p(x1, y1, z0), p(x1, y1, z1), p(x0, y1, z1),
  ))
}

// ======================================================================
// STRANA 1: ROZCVIČKA + VÝPOČETNÍ TROJÚHELNÍK + BLOK 1
// ======================================================================

#grid(
  columns: (1fr, auto),
  align: bottom,
  [
    #text(size: 13pt, weight: "bold")[Pracovní list: Procenta a výpočetní trojúhelník]
  ],
  align(right)[
    #text(size: 8.5pt)[Jméno: #box(line(length: 4.2cm, stroke: 0.5pt + black))]
  ],
)
#v(3pt)
#line(length: 100%, stroke: 1pt + black)
#v(6pt)

// ROZCVIČKA
*Rozcvička*
#v(3pt)
#grid(
  columns: (0.85fr, 1.35fr),
  gutter: 14pt,
  [
    #cermat-box(inset: (x: 8pt, y: 6pt))[
      *1.* Vyřeš rovnici:
      #v(2pt)
      #align(center)[$ x - (3x - 2)/4 = 2 $]
      #v(14pt)
      #align(right)[$x =$ #dot-line(1.5cm)]
    ]
  ],
  [
    *2.* Doplň tabulku zpaměti:
    #v(3pt)
    #table(
      columns: (auto, 1fr, 1fr, 1fr, 1fr),
      align: center + horizon,
      stroke: 0.6pt + black,
      inset: (x: 4pt, y: 4.5pt),
      [*Procenta*], [$25thin\%$], [#dot-line(0.9cm)$thin\%$], [$4thin\%$], [#dot-line(0.9cm)$thin\%$],
      [*Des. číslo*], [$0","25$], [$0","05$], [], [],
      [*Zlomek (zákl. tvar)*], [], [$1/20$], [], [$2/5$],
    )
  ],
)

#v(7pt)

// VÝPOČETNÍ TROJÚHELNÍK (TAHÁK)
#cermat-box(fill: luma(246), stroke: 0.85pt + black, inset: (x: 9pt, y: 6pt))[
  *Přehled: Výpočetní trojúhelník na procenta*
  #v(4pt)
  #grid(
    columns: (auto, 1fr),
    gutter: 14pt,
    align: horizon,
    [
      // Vizuální trojúhelník
      #box(width: 4.4cm, height: 2.75cm)[
        #place(top + left, polygon(
          fill: white,
          stroke: 0.9pt + black,
          (2.2cm, 0cm), (0cm, 2.7cm), (4.4cm, 2.7cm),
        ))
        #place(top + left, line(start: (1.07cm, 1.38cm), end: (3.33cm, 1.38cm), stroke: 0.8pt + black))
        #place(top + left, dx: 1.3cm, dy: 0.72cm, box(width: 1.8cm, align(center)[
          #text(size: 8.5pt, weight: "bold")[ČÁST] \
          #text(size: 6.7pt, fill: luma(80))[(Kč, l, ks…)]
        ]))
        #place(top + left, dx: 0.42cm, dy: 1.84cm, box(width: 1.55cm, align(center)[
          #text(size: 8.2pt, weight: "bold")[CELEK] \
          #text(size: 6.7pt, fill: luma(80))[(100 %)]
        ]))
        #place(top + left, dx: 2.38cm, dy: 1.84cm, box(width: 1.6cm, align(center)[
          #text(size: 8.2pt, weight: "bold")[PODÍL] \
          #text(size: 6.7pt, fill: luma(80))[(des. č. / zl.)]
        ]))
        #place(top + left, dx: 2.02cm, dy: 1.86cm, box(width: 0.36cm, align(center)[
          #text(weight: "bold", size: 12.5pt)[$times$]
        ]))
      ]
    ],
    [
      #set par(leading: 0.56em)
      *1. Hledám ČÁST* _(zakryju vršek)_: #h(4pt) $"Část" = "Celek" dot "Podíl"$ \
      *2. Hledám CELEK* _(zakryju vlevo)_: #h(3pt) $"Celek" = "Část" : "Podíl"$ \
      *3. Hledám PODÍL* _(zakryju vpravo)_: #h(2pt) $"Podíl" = "Část"/"Celek"$
      #v(4pt)
      - *Pravidlo 1:* Procento píšeme vždy jako desetinné číslo ($20thin\% arrow 0","2$) nebo zlomek ($1/5$).
      - *Pravidlo 2:* Co je nahoře v Části, musí odpovídat Podílu dole (cena po slevě = zbylá procenta). U otázky *„o kolik % je X větší/menší NEŽ Y“* je nahoře *rozdíl* a dole v Celku hodnota *za slovem NEŽ*.
    ],
  )
]

#v(8pt)

// BLOK 1
*Blok 1*
#v(4pt)

*1.1* Vypočítej pomocí trojúhelníku (zapiš výpočet a výsledek):
#v(4pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  row-gutter: 8pt,
  drill-item("a)", [$30thin\%$ z $250 "Kč"$:], work-len: 2.1cm, ans-len: 1.2cm),
  drill-item("d)", [$15 "míst"$ je $4thin\%$ ($1/25$) celku. Celek:], work-len: 1.5cm, ans-len: 1.2cm),
  drill-item("b)", [$15thin\%$ ze $160 "m"$:], work-len: 2.1cm, ans-len: 1.2cm),
  drill-item("e)", [Kolik $\%$ z $80 "l"$ je $20 "l"$?], work-len: 1.8cm, ans-len: 1.2cm),
  drill-item("c)", [$24 "žáků"$ je $30thin\%$ celku. Celek:], work-len: 1.7cm, ans-len: 1.2cm),
  drill-item("f)", [Kolik $\%$ z $300 "Kč"$ je $45 "Kč"$?], work-len: 1.7cm, ans-len: 1.2cm),
)

#v(8pt)

*1.2* Slovní úlohy:
#v(4pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #cermat-box(inset: (x: 8pt, y: 6pt))[
      *a)* Horské kolo bylo zlevněno o $20thin\%$, přičemž samotná sleva činila 1~800~Kč. Jaká byla původní cena kola?
      #v(22pt)
      #align(right)[Původní cena: #dot-line(2.0cm) Kč]
    ]
  ],
  [
    #cermat-box(inset: (x: 8pt, y: 6pt))[
      *b)* Jiné kolo stojí *po slevě* $20thin\%$ přesně 9~600~Kč. Jaká byla původní cena tohoto kola?
      #v(22pt)
      #align(right)[Původní cena: #dot-line(2.0cm) Kč]
    ]
  ],
)

#v(8pt)

*1.3* Na parkovišti je 15~míst vyhrazeno pro zásobování. Zatímco loni tato místa představovala jednu dvacetinu celkové kapacity parkoviště, letos díky rozšíření parkoviště představují tato místa pouze $4thin\%$ celkové kapacity.
#v(3pt)
#cermat-box(inset: (x: 8pt, y: 6pt))[
  O kolik parkovacích míst se díky rozšíření parkoviště zvětšila jeho celková kapacita?
  #v(28pt)
  *A)* o 25~míst #h(12pt) *B)* o 50~míst #h(12pt) *C)* o 75~míst #h(12pt) *D)* o 125~míst #h(12pt) *E)* o jiný počet míst
]

#pagebreak()

// ======================================================================
// STRANA 2: BLOK 2 + BLOK 3 + DOMÁCÍ ÚKOL
// ======================================================================

*Blok 2*
#v(3pt)

*2.1* Urči, kolik procent původní částky zbylo a kolik je to korun:
#v(3pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *a)* Z částky 1~000~Kč utratím dopoledne $20thin\%$ *z původní částky* a odpoledne dalších $30thin\%$ *z původní částky*.
      #v(10pt)
      Zbylo: #dot-line(1.1cm) % $=$ #dot-line(1.3cm) Kč
    ]
  ],
  [
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *b)* Z částky 1~000~Kč utratím dopoledne $20thin\%$ a odpoledne utratím $30thin\%$ *ze zbytku* peněz.
      #v(10pt)
      Zbylo: #dot-line(1.1cm) % $=$ #dot-line(1.3cm) Kč
    ]
  ],
)

#v(5pt)

*2.2* Vypočítej celek:
#v(3pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *a)* Klára přečetla v pondělí $35thin\%$ knihy a v úterý $2/5$ *celé knihy*. Do konce jí zbývá dočíst posledních 50~stran. Kolik stran má celá kniha?
      #v(21pt)
      #align(right)[Odpověď: #dot-line(1.8cm) stran]
    ]
  ],
  [
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *b)* Z plné nádrže odčerpali dopoledne $40thin\%$ vody a odpoledne odčerpali $2/3$ *ze zbytku* vody v nádrži. Poté v nádrži zůstalo 120~litrů vody. Kolik litrů vody bylo v nádrži původně?
      #v(10pt)
      #align(right)[Odpověď: #dot-line(1.8cm) litrů]
    ]
  ],
)

#v(6pt)

*2.3* Zimní bunda stála před sezónou 2~000~Kč. V říjnu ji obchod zdražil o $20thin\%$. V povánočním výprodeji tuto novou cenu zlevnil o $25thin\%$.
#v(3pt)
#cermat-box(inset: (x: 8pt, y: 5.5pt))[
  #grid(
    columns: (1fr, 1.15fr),
    gutter: 12pt,
    [
      *a)* Kolik korun stojí bunda po povánoční slevě?
      #v(14pt)
      #align(right)[#dot-line(1.8cm) Kč]
    ],
    [
      *b)* O kolik % je výsledná cena nižší než původní cena 2~000~Kč?
      #v(14pt)
      #align(right)[o #dot-line(1.3cm) %]
    ],
  )
]

#v(7pt)

*Blok 3*
#v(3pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    *3.1* Porovnáváme částky $A = 160 "Kč"$ a $B = 200 "Kč"$.
    #v(2.5pt)
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *a)* O kolik $\%$ je částka $B$ větší *než částka $A$*? #h(4pt) #dot-line(1.1cm) %
      #v(5pt)
      *b)* O kolik $\%$ je částka $A$ menší *než částka $B$*? #h(4pt) #dot-line(1.1cm) %
    ]
  ],
  [
    *3.2* Čtverec $K$ má stranu $4 "cm"$, čtverec $L$ má stranu $5 "cm"$.
    #v(2.5pt)
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *a)* O kolik $\%$ je *obvod* $L$ větší *než obvod $K$*? #h(4pt) #dot-line(1.1cm) %
      #v(5pt)
      *b)* O kolik $\%$ je *obsah* $K$ menší *než obsah $L$*? #h(4pt) #dot-line(1.1cm) %
    ]
  ],
)

#v(5pt)

*3.3* Na podložce stojí základní kvádr o rozměrech $2 "cm"$, $1 "cm"$ a $1 "cm"$ a další tři tělesa A, B, C sestavená z několika základních kvádrů (těleso C má uprostřed otvor $1 times 1 times 1 "cm"$). Přiřaďte ke každé otázce (1–3) správnou odpověď (A–F):

#v(3pt)
#cermat-box(inset: (x: 8pt, y: 5pt))[
  // Vodorovný pás se všemi 4 tělesy
  #box(width: 100%, height: 2.35cm)[
    #let s = 0.37cm
    // Základní kvádr
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 1.35cm, 0.72cm)
    #place(top + left, dx: 0.45cm, dy: 1.52cm, text(size: 7.4pt, weight: "bold")[Základní kvádr])
    #place(top + left, dx: 0.65cm, dy: 1.84cm, text(size: 6.9pt, fill: luma(60))[($2 times 1 times 1 "cm"$)])

    // Těleso A: 2 kvádry (2x2x1)
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 5.4cm, 0.55cm)
    #draw-cuboid(0, 1, 0, 2, 2, 1, s, 5.4cm, 0.55cm)
    #place(top + left, dx: 5.25cm, dy: 1.82cm, text(size: 8pt, weight: "bold")[A])

    // Těleso B: 3 kvádry (2x3x1)
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, 9.7cm, 0.42cm)
    #draw-cuboid(0, 1, 0, 2, 2, 1, s, 9.7cm, 0.42cm)
    #draw-cuboid(0, 2, 0, 2, 3, 1, s, 9.7cm, 0.42cm)
    #place(top + left, dx: 9.4cm, dy: 1.82cm, text(size: 8pt, weight: "bold")[B])

    // Těleso C: 5 kvádrů s otvorem 1x1x1 uprostřed
    #let oxC = 14.5cm
    #let oyC = 0.55cm
    #draw-cuboid(0, 0, 0, 2, 1, 1, s, oxC, oyC)
    #draw-cuboid(0, 1, 0, 1, 3, 1, s, oxC, oyC)
    #draw-cuboid(2, 0, 0, 3, 2, 1, s, oxC, oyC)
    #draw-cuboid(0, 0, 1, 2, 1, 2, s, oxC, oyC)
    #draw-cuboid(1, 2, 0, 3, 3, 1, s, oxC, oyC)
    #place(top + left, dx: 14.35cm, dy: 1.82cm, text(size: 8pt, weight: "bold")[C])
  ]
  #v(2pt)
  #line(length: 100%, stroke: 0.45pt + luma(160))
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    row-gutter: 5pt,
    align: bottom,
    [*1.* O kolik procent větší je objem tělesa B než objem tělesa A?], dot-line(1.2cm),
    [*2.* O kolik procent menší je objem tělesa B než objem tělesa C?], dot-line(1.2cm),
    [*3.* Ze základního kvádru odřízneme část, která přesně zaplní otvor uvnitř tělesa C. O kolik procent se zvětší objem tělesa C zaplněním otvoru touto částí?], dot-line(1.2cm),
  )
  #v(4pt)
  #text(size: 8.3pt)[
    *A)* o $10thin\%$ #h(10pt) *B)* o $25thin\%$ #h(10pt) *C)* o $33thin\%$ #h(10pt)
    *D)* o $40thin\%$ #h(10pt) *E)* o $50thin\%$ #h(10pt) *F)* o více než $50thin\%$
  ]
]

#v(7pt)

// DOMÁCÍ ÚKOL
*Domácí úkol* _(vypočítej do sešitu nebo na zadní stranu – vždy zapiš celý postup!)_
#v(3pt)
#grid(
  columns: (0.88fr, 1.2fr),
  gutter: 12pt,
  [
    *1.* $3(2x - 4) - 2(x - 1) = 6$ \
    #v(2pt)
    *2.* $x/3 + 2 = x/2 - 1$ \
    #v(2pt)
    *3.* $(3x + 1)/2 - (2x - 5)/3 = 8$
  ],
  [
    *4.* Obdélník má kratší stranu $x$ a delší stranu $3x - 6$. Zapiš a zjednoduš výraz pro jeho obvod: $o =$ #dot-line(1.9cm) \
    #v(3pt)
    *5.* V divadle je obsazeno 180~sedadel, což tvoří $75thin\%$ ($3/4$) celkové kapacity. Kolik sedadel je v divadle *volných*?
  ],
)

#v(1fr)
#line(length: 100%, stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
#v(3pt)
#[
  #set text(size: 7.5pt, fill: luma(85))
  *Klíč k domácímu úkolu (pro sebekontrolu doma):*
  *1.* $x = 4$ | *2.* $x = 18$ | *3.* $x = 7$ | *4.* $8x - 12$ | *5.* celkem 240 sedadel, volných $60$ sedadel.
]
