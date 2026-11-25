#set page(
  paper: "a4",
  margin: (x: 10mm, y: 7.5mm),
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
  size: 8.15pt,
  lang: "cs",
)

#set par(leading: 0.41em)
#set list(spacing: 0.22em)
#show math.equation: set text(size: 1.03em)

#let box-sec(fill: none, inset: (x: 7pt, y: 4.5pt), body) = {
  rect(
    width: 100%,
    fill: fill,
    stroke: 0.65pt + black,
    inset: inset,
    radius: 0pt,
    body,
  )
}

#text(size: 11.3pt, weight: "bold")[Lektorský tahák 7: Procenta v datech, grafech a úlohách „bez čísel“ (60 min)]
#v(2pt)
#line(length: 100%, stroke: 0.9pt + black)
#v(4pt)

// 1. HARMONOGRAM & RYTMUS / KRIZOVÝ ŘÁD
#grid(
  columns: (1.15fr, 1fr),
  gutter: 9pt,
  [
    #box-sec(fill: luma(246))[
      *Harmonogram (60 min):*
      - *00–05 min:* Do Now potichu + kontrola *postupů* DÚ v uličce (nepočítat DÚ na tabuli!). Rychlá kontrola Rozcvičky (60 s).
      - *05–22 min:* *Blok 1:* „NEŽ“ & Tělesa (dotažení 3.1–3.3 + geometrie)
      - *22–39 min:* *Blok 2:* Trik „Dosaď si stovku“ & Neúplná tabulka (kola)
      - *39–55 min:* *Blok 3:* Grafy (koláčový, sloupcový, chybějící sloupec)
      - *55–60 min:* Zadat Domácí dril (upozornit na 3 rovnice!) + Exit Ticket u dveří
    ]
  ],
  [
    #box-sec[
      *Rytmus bloku:* 2–3 min ticho (1A, 2A; rychlíci jedou ⚡ 1B–3B) $arrow$ *Checkpoint 30 s* (jen startovní odblokování!) $arrow$ dotažení + 30 s šepot se sousedem $arrow$ vypíchnout 1 hlavní Cermat past.
      #v(3pt)
      *Krizový jízdní řád (při časové tísni):*
      - *Nepodkročitelné minimum:* Blok 1 celý (včetně 3A), Blok 2 (`1A`, `2A`, `3A a, b`), Blok 3 (`1A` a `3A – Výběr SŠ`).
      - *Vypustit:* Blok 3 (`2A – Muzeum`), aby zbyl plný prostor na `3A` a v 55. min šel ven Exit Ticket.
    ]
  ],
)

#v(4.5pt)

// 2. ROZCVIČKA + DOMÁCÍ DRIL + EXIT TICKET
#grid(
  columns: (0.95fr, 1.12fr, 0.95fr),
  gutter: 7.5pt,
  [
    #box-sec[
      *Rozcvička (Do Now):* \
      *1.* $bold(1/5)$ | $bold(25thin\%)$ | $bold(1/25)$ | $bold(15thin\%)$ \
      *2a)* $75thin\%$: $1 thin 800 : 0","75 = bold(2 thin 400 "Kč")$ \
      #text(size: 7.3pt, fill: luma(70))[_Past: $+25thin\%$ z $1 thin 800 arrow 2 thin 250$._] \
      *2b)* $500 dot 0","8 dot 0","5 = bold(200 "Kč")$ \
      #text(size: 7.3pt, fill: luma(70))[_Past: $20+50 = 70thin\% arrow 150$._]
    ]
  ],
  [
    #box-sec[
      *Domácí dril (kontrola příště):* \
      *1.* $4x - 12 - 6x + 15 = 7 arrow bold(x = -2)$ \
      *2.* $dot 12$: $3x - 24 = 2x + 12 arrow bold(x = 36)$ \
      *3.* $dot 6$: $2(2x+3) - 3(x-2) = 18 arrow bold(x = 6)$ \
      *4.* *a)* $bold(600 "cm"^2)$ | *b)* $bold(4 thin 200 "cm"^3)$ \
      *5.* *a)* $27 : 0","45 = bold(60 "žáků")$ | *b)* $20/80 = bold(25thin\%)$
    ]
  ],
  [
    #box-sec[
      *Exit Ticket (diagnostika u dveří):* \
      *1. Chybějící sloupec:* $60 = 75thin\%$ ($3/4$) $arrow$ čtvrtek ($25thin\%$) $= 60 : 3 = bold(20 "lístků")$ _(celk. 80)_. \
      #text(size: 7.3pt, fill: luma(70))[_Vyšlo 15 = počítal $25thin\%$ z 60!_] \
      *2. Bez čísel:* $B=100, A=80 arrow 20/80 = bold(25thin\%)$ \
      #text(size: 7.3pt, fill: luma(70))[_Vyšlo 20 % = nepochopil základ NEŽ._]
    ]
  ],
)

#v(4.5pt)

// 3. BLOK 1
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 11pt,
    [
      *BLOK 1 – Hlavní trať (1A–3A):* \
      _Checkpoint před 3A:_ nahlásit kvádry ($A=2, B=3, C=5$) a zakroužkovat *NEŽ + písmeno za ním* (= jmenovatel). \
      *1A:* *a)* $40/160 = bold(25thin\%)$ | *b)* $40/200 = bold(20thin\%)$ \
      *2A Čtverce:* *a)* obvody $16, 20$: $4/16 = bold(25thin\%)$ | *b)* obsahy $16, 25$: $9/25 = bold(36thin\%)$ \
      #text(size: 7.3pt, fill: luma(70))[_Past: tipovat u obsahu stejných $20thin\%$ nebo $25thin\%$ jako u strany/obvodu._] \
      *3A Tělesa ($A=4, B=6, C=10 "cm"^3$):* \
      *1.* $(3-2)/2 = bold(50thin\%)$ (*E*) | *2.* $(5-3)/5 = bold(40thin\%)$ (*D*) #text(size: 7.3pt, fill: luma(70))[_Past: $2/3 arrow$ F_] \
      *3.* otvor $= 1 thin "cm"^3$ (půl ZK!), $C = 10 thin "cm"^3 arrow 1/10 = bold(10thin\%)$ (*A*) #text(size: 7.3pt, fill: luma(70))[_Past: $2/10 arrow 20thin\%$!_]
    ],
    [
      *BLOK 1 – ⚡ Bonusy (1B–3B):* \
      *1B Obdélník:* $1","2 dot 0","8 = 0","96 arrow$ *zmenší se o $bold(4thin\%)$* \
      *2B Kvádr vs. krychle:* \
      $S_"kvádr" = 2(8 + 8 + 4) = 40 "cm"^2$, $S_"krychle" = 6 dot 4 = 24 "cm"^2$ \
      Zmenšení: $(40 - 24)/40 = 16/40 = 2/5 = bold(40thin\%)$ \
      #text(size: 7.3pt, fill: luma(70))[_Pointa: poloviční objem neznamená poloviční povrch!_] \
      *3B Upravené C:* $C' = 4$ ZK, $B = 3$ ZK $arrow (4-3)/3 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

#v(4.5pt)

// 4. BLOK 2
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 11pt,
    [
      *BLOK 2 – Hlavní trať (1A–3A):* \
      _Checkpoint u 3A:_ napsat na tabuli jen jaro: `80 : 0,4 = 200 kol celkem`. \
      *1A Stovka:* *a)* Pavel $= 100$, Petr $= bold(125 "Kč")$ | *b)* $25/125 = bold(20thin\%)$ \
      *2A Autobus:* tam $= 100 "min"$, zpět $= 80 "min" arrow 20/80 = bold(25thin\%)$ \
      *3A Tabulka (Kola):* \
      - *a)* Jaro: $80 : 0","4 = bold(200 "ks")$ _(ost. 120)_; Léto: $200 dot 1","25 = bold(250 "ks")$ \
      - *b)* Léto horská: $0","36 dot 250 = 90 "ks" arrow 90 - 80 = bold(10 "horských kol")$ \
      - *c)* Základ jaro ($80$): $10/80 = 1/8 = bold(12","5thin\%)$ #text(size: 7.3pt, fill: luma(70))[_Past: $40thin\% - 36thin\% = 4thin\%$!_]
    ],
    [
      *BLOK 2 – ⚡ Bonusy (1B–3B):* \
      *1B Akcie:* $100 arrow 80 arrow 20/80 = bold(25thin\%)$ \
      *2B Stan (4bodový Cermat):* \
      $1","25 dot 0","88 = 5/4 dot 22/25 = 1","1$ \
      $1","1 x = 3 thin 300 arrow bold(x = 3 thin 000 "Kč")$ \
      #text(size: 7.3pt, fill: luma(70))[_Past: $+25thin\% - 12thin\% = +13thin\%$!_] \
      *3B Ostatní kola:* \
      Jaro $120$, léto $250 - 90 = 160 arrow 40/120 = 1/3 approx bold(33","3thin\%)$ _($33 1/3thin\%$)_
    ],
  )
]

#v(4.5pt)

// 5. BLOK 3
#box-sec[
  #grid(
    columns: (1.28fr, 1fr),
    gutter: 11pt,
    [
      *BLOK 3 – Hlavní trať (1A–3A):* \
      _Checkpoint u 3A:_ *„Když chybí $20thin\%$, kolik % vidíme?“* `60 + 45 + 15 = 120 = 80 %`. \
      *1A Koláč:* *a)* $100 - 75 = bold(25thin\%)$ | *b)* $18 : 0","15 = bold(120 "žáků")$ | *c)* $10thin\%$ ze $120 = bold(12 "žáků")$ \
      *2A Muzeum:* *a)* $(350-250)/250 = 100/250 = bold(40thin\%)$ | *b)* $200/800 = bold(25thin\%)$ \
      *3A Výběr SŠ:* \
      - *a)* Známé $= 120 = 80thin\% arrow$ Celkem $= 120 : 0","8 = bold(150 "žáků")$; Techn. $= bold(30 "žáků")$ \
        #text(size: 7.3pt, fill: luma(70))[_Hlavní Cermat past: spočítat $20thin\%$ ze $120 = 24$ žáků!_] \
      - *b)* Základ gymn. ($60$): $(60-45)/60 = 15/60 = bold(25thin\%)$ | *c)* $45/150 = bold(30thin\%)$
    ],
    [
      *BLOK 3 – ⚡ Bonusy (1B–3B):* \
      *1B Středový úhel:* $0","35 dot 360 degree = bold(126 degree)$ \
      #text(size: 7.3pt, fill: luma(70))[_Rychle z hlavy: $10thin\% = 36 degree arrow 3 dot 36 degree + 18 degree = 126 degree$._] \
      *2B E-shopy (rovnice s $x$):* \
      $0","8 x + 90 = 0","65 x + 270$ \
      $0","15 x = 180 arrow bold(x = 1 thin 200 "Kč")$ \
      *3B Přesun 15 žáků:* \
      - *a)* Technická $30 arrow 45$: $15/30 = bold(+50thin\%)$ \
      - *b)* Gymnázium $60 arrow 45$: $15/60 = bold(-25thin\%)$
    ],
  )
]
