#set page(
  paper: "a4",
  margin: (x: 9.5mm, y: 6.5mm),
  footer: context [
    #set text(size: 7.2pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Lektorský tahák 7 (Procenta v datech a grafech)],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.4pt,
  lang: "cs",
)

#set par(leading: 0.47em)
#set list(spacing: 0.32em)
#show math.equation: set text(size: 1.02em)

#let box-sec(fill: none, inset: (x: 8pt, y: 4.8pt), body) = {
  rect(
    width: 100%,
    fill: fill,
    stroke: 0.65pt + black,
    inset: inset,
    radius: 0pt,
    body,
  )
}

#let checkpoint(body) = box(
  fill: luma(242),
  inset: (x: 5pt, y: 3pt),
  width: 100%,
  text(size: 8.0pt)[#body],
)

#let past(txt) = text(size: 7.7pt, fill: luma(85))[_(#txt)_]

#text(size: 11.4pt, weight: "bold")[Lektorský tahák 7: Procenta v datech a grafech (60 min)]
#v(2pt)
#line(length: 100%, stroke: 0.9pt + black)
#v(4.5pt)

// 1. HARMONOGRAM & RYTMUS / KRIZOVÝ ŘÁD
#grid(
  columns: (1.14fr, 1fr),
  gutter: 9pt,
  [
    #box-sec(fill: luma(246))[
      *Harmonogram (60 min)*
      #v(2pt)
      - *00–05 min:* Rozcvička potichu + kontrola postupů DÚ z minula v uličce _(nepočítat na tabuli!)_. Kontrola rozcvičky (60 s).
      - *05–22 min:* *Blok 1* – Základ za slovem „než“ & tělesa (`1.1–1.3`)
      - *22–39 min:* *Blok 2* – Dosazení $100$ & neúplná tabulka (`2.1–2.3`)
      - *39–55 min:* *Blok 3* – Grafy (`3.1` koláč, `3.2` muzeum, `3.3` SŠ)
      - *55–60 min:* Domácí dril (dobrovolný) + Exit Ticket u dveří
    ]
  ],
  [
    #box-sec[
      *Rytmus bloku:* 2–3 min ticho _(hlavní list; rychlíci odstřižky Bonus 1B–3B)_ $arrow$ *Checkpoint 30 s* _(jen startovní odblokování!)_ $arrow$ dotažení + 30 s šepot se sousedem $arrow$ vypíchnout 1 Cermat past.
      #v(4pt)
      *Krizový jízdní řád (při časové tísni):*
      - *Nevypustit:* Blok 1 celý (`1.1–1.3`), Blok 2 (`2.1`, `2.2`, `2.3 a, b`), Blok 3 (`3.1`, `3.3 – Výběr SŠ`).
      - *Vypustit:* Blok 3 (`3.2 – Muzeum`), aby zbyl čas na `3.3` a v 55. min šel ven Exit Ticket.
    ]
  ],
)

#v(5pt)

// 2. ROZCVIČKA + DOMÁCÍ DRIL + EXIT TICKET
#grid(
  columns: (0.98fr, 1.10fr, 1.0fr),
  gutter: 8pt,
  [
    #box-sec[
      *Rozcvička*
      #v(2pt)
      *1.* $bold(1/5)$ #h(6pt) $bold(25thin\%)$ #h(6pt) $bold(1/25)$ #h(6pt) $bold(15thin\%)$
      #v(3pt)
      *2a)* $75thin\%$: $1 thin 800 : 0","75 = bold(2 thin 400 "Kč")$ \
      #past[Past: $+25thin\%$ z $1 thin 800 arrow 2 thin 250$]
      #v(3pt)
      *2b)* $500 dot 0","8 dot 0","5 = bold(200 "Kč")$ \
      #past[Past: $20+50 = 70thin\% arrow 150$]
    ]
  ],
  [
    #box-sec[
      *Domácí dril (dobrovolný, klíč na listu)*
      #v(2pt)
      *1.* $4x - 12 - 6x + 15 = 7 arrow bold(x = -2)$ \
      *2.* $dot 12$: $3x - 24 = 2x + 12 arrow bold(x = 36)$ \
      *3.* $dot 6$: $2(2x+3) - 3(x-2) = 18 arrow bold(x = 6)$ \
      *4.* *a)* $bold(600 thin "cm"^2)$ #h(8pt) *b)* $bold(4 thin 200 thin "cm"^3)$ \
      *5.* *a)* $27 : 0","45 = bold(60 "žáků")$ #h(6pt) *b)* $20/80 = bold(25thin\%)$
    ]
  ],
  [
    #box-sec[
      *Exit Ticket (diagnostika u dveří)*
      #v(2pt)
      *1.* $60 = 75thin\%$ ($3/4$) $arrow$ čtvrtek ($25thin\%$) $= 60 : 3 = bold(20 "lístků")$ _(celk. 80)_ \
      #past[Vyšlo 15 = počítal $25thin\%$ z 60!]
      #v(3pt)
      *2.* $B = 100$, $A = 80 arrow 20/80 = bold(25thin\%)$ \
      #past[Vyšlo 20 % = nepochopil základ NEŽ]
    ]
  ],
)

#v(5pt)

// 3. BLOK 1
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 1 – Hlavní list (1.1–1.3)*
      #v(2pt)
      #checkpoint[*Checkpoint před 1.3:* nahlásit kvádry ($A=2, B=3, C=5$) a zakroužkovat *NEŽ + písmeno za ním* (= jmenovatel).]
      #v(3pt)
      *1.1 Částky:* *a)* $40/160 = bold(25thin\%)$ #h(10pt) *b)* $40/200 = bold(20thin\%)$
      #v(3pt)
      *1.2 Čtverce:* *a)* obvody $16, 20$: $4/16 = bold(25thin\%)$ \
      #h(16pt) *b)* obsahy $16, 25$: $9/25 = bold(36thin\%)$ #past[Past: tipovat u obsahu $20thin\%$ nebo $25thin\%$]
      #v(3pt)
      *1.3 Tělesa ($A=4, B=6, C=10 thin "cm"^3$):* \
      #[
        #set list(spacing: 0.48em)
        - *1.* $(3-2)/2 = bold(50thin\%)$ (*E*) #h(8pt) *2.* $(5-3)/5 = bold(40thin\%)$ (*D*) #past[Past: $2/3 arrow$ F]
        - *3.* otvor $= 1 thin "cm"^3$ (půl ZK!), $C = 10 thin "cm"^3 arrow 1/10 = bold(10thin\%)$ (*A*) #past[Past: $2/10 arrow 20thin\%$]
      ]
    ],
    [
      *BLOK 1 – Bonusy (1B–3B)*
      #v(3pt)
      *1B Obdélník:* $1","2 dot 0","8 = 0","96 arrow$ *zmenší se o $bold(4thin\%)$*
      #v(4pt)
      *2B Kvádr vs. krychle:* \
      $S_"kvádr" = 2(8 + 8 + 4) = 40 thin "cm"^2$, $S_"krychle" = 6 dot 4 = 24 thin "cm"^2$ \
      Zmenšení: $(40 - 24)/40 = 16/40 = bold(40thin\%)$ \
      #past[Pointa: poloviční objem neznamená poloviční povrch!]
      #v(4pt)
      *3B Upravené C:* $C' = 4$ ZK, $B = 3$ ZK $arrow (4-3)/3 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

#v(5pt)

// 4. BLOK 2
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 2 – Hlavní list (2.1–2.3)*
      #v(2pt)
      #checkpoint[*Checkpoint u 2.3:* napsat na tabuli jen jaro: `80 : 0,4 = 200 kol celkem`.]
      #v(3pt)
      *2.1 Peníze:* *a)* Pavel $= 100$, Petr $= bold(125 "Kč")$ #h(8pt) *b)* $25/125 = bold(20thin\%)$
      #v(3pt)
      *2.2 Autobus:* tam $= 100 "min"$, zpět $= 80 "min" arrow 20/80 = bold(25thin\%)$
      #v(3pt)
      *2.3 Tabulka (Prodej kol):* \
      - *a)* Jaro: $80 : 0","4 = bold(200 "ks")$ _(ost. 120)_; Léto: $200 dot 1","25 = bold(250 "ks")$
      - *b)* Léto horská: $0","36 dot 250 = 90 "ks" arrow 90 - 80 = bold(10 "horských kol")$
      - *c)* Základ jaro ($80$): $10/80 = 1/8 = bold(12","5thin\%)$ #past[Past: $40thin\% - 36thin\% = 4thin\%$]
    ],
    [
      *BLOK 2 – Bonusy (1B–3B)*
      #v(3pt)
      *1B Akcie:* $100 arrow 80 arrow 20/80 = bold(25thin\%)$
      #v(4pt)
      *2B Stan:* \
      $1","25 dot 0","88 = 5/4 dot 22/25 = 1","1$ \
      $1","1 x = 3 thin 300 arrow bold(x = 3 thin 000 "Kč")$ #past[Past: $+25thin\% - 12thin\% = +13thin\%$]
      #v(4pt)
      *3B Ostatní kola:* \
      Jaro $120$, léto $250 - 90 = 160$ \
      $40/120 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

#v(5pt)

// 5. BLOK 3
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 3 – Hlavní list (3.1–3.3)*
      #v(2pt)
      #checkpoint[*Checkpoint u 3.3:* *„Když chybí $20thin\%$, kolik % vidíme?“* `60 + 45 + 15 = 120 = 80 %`.]
      #v(3pt)
      *3.1 Koláč:* *a)* $100 - 75 = bold(25thin\%)$ #h(8pt) *b)* $18 : 0","15 = bold(120 "žáků")$ #h(8pt) *c)* $10thin\%$ ze $120 = bold(12 "žáků")$
      #v(3pt)
      *3.2 Muzeum:* *a)* $(350-250)/250 = 100/250 = bold(40thin\%)$ #h(8pt) *b)* $200/800 = bold(25thin\%)$
      #v(3pt)
      *3.3 Výběr SŠ:* \
      - *a)* Známé $= 120 = 80thin\% arrow$ Celkem $= 120 : 0","8 = bold(150 "žáků")$; Technická $= bold(30 "žáků")$ \
        #past[Hlavní Cermat past: spočítat $20thin\%$ ze $120 = 24$ žáků!]
      - *b)* Základ gymn. ($60$): $(60-45)/60 = 15/60 = bold(25thin\%)$ #h(8pt) *c)* $45/150 = bold(30thin\%)$
    ],
    [
      *BLOK 3 – Bonusy (1B–3B)*
      #v(3pt)
      *1B Středový úhel:* $0","35 dot 360 degree = bold(126 degree)$ \
      #past[Rychle z hlavy: $10thin\% = 36 degree arrow 3 dot 36 degree + 18 degree = 126 degree$]
      #v(4pt)
      *2B Bunda (rovnice s $x$):* \
      $0","8 x + 90 = 0","65 x + 270 arrow 0","15 x = 180 arrow bold(x = 1 thin 200 "Kč")$
      #v(4pt)
      *3B Přesun 15 žáků:* \
      #[
        #set list(spacing: 0.48em)
        - *a)* Technická $30 arrow 45$: $15/30 = bold(+50thin\%)$
        - *b)* Gymnázium $60 arrow 45$: $15/60 = bold(-25thin\%)$
      ]
    ],
  )
]
