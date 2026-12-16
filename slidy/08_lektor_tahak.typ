#set page(
  paper: "a4",
  margin: (x: 9.5mm, y: 6.5mm),
  footer: context [
    #set text(size: 7.2pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Lektorský tahák 8 (Rozbor 1. testu – nejčastější pasti)],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.3pt,
  lang: "cs",
)

#set par(leading: 0.45em)
#set list(spacing: 0.30em)
#show math.equation: set text(size: 1.02em)

#let box-sec(fill: none, inset: (x: 8pt, y: 4.5pt), body) = {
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
  inset: (x: 5pt, y: 2.8pt),
  width: 100%,
  text(size: 7.9pt)[#body],
)

#let past(txt) = text(size: 7.6pt, fill: luma(85))[_(#txt)_]

#text(size: 11.4pt, weight: "bold")[Lektorský tahák 8: Rozbor 1. testu – 6 nejdražších úloh (60 min)]
#v(2pt)
#line(length: 100%, stroke: 0.9pt + black)
#v(4.5pt)

// 1. HARMONOGRAM & RYTMUS / KRIZOVÝ ŘÁD
#grid(
  columns: (1.18fr, 1fr),
  gutter: 9pt,
  [
    #box-sec(fill: luma(246))[
      *Realistický harmonogram (60 min)*
      #v(2pt)
      - *00–08 min:* *Do Now (3 min)* potichu před rozdáním testů + 1 věta k $"m"^3 = 1 thin 000 thin "l"$ a des. místům u $1","3^2$. *Pitva testu (5 min):* rozdat testy, promítnout klíč, rámec _„15 bodů jsme ještě nebrali“_, žáci si píšou *Z* (zbytečná) / *Č* (čas) / *N* (nebrali jsme).
      - *08–24 min:* *Blok 1* – 60 s „jeden balík“ ($2 dot (3 dot 4)$) + pravidlo _nejdřív roznásob závorku_. Samostatně *1A, 2A* (rychlíci *1B, 2B*).
      - *24–39 min:* *Blok 2* – 2 min ticho *1A* + kontrola $arrow$ *2A* (Bára & Klára) s Checkpointem po 3 min; na konci 30 s zkratka přes dílky.
      - *39–55 min:* *Blok 3* – 30 s taktika: _„K 11.1 čerství = 2 body za minutu.“_ *1A* (5 min) + *2A* (10 min). Rychlíci *1B, 2B (Tři stánky)*.
      - *55–60 min:* *Exit Ticket* (4 min u dveří) + jasně oddělit DÚ: _5 příkladů v Drilu povinně s postupem, Odveta D1–D3 dobrovolně_.
    ]
  ],
  [
    #box-sec[
      *Rytmus u každé úlohy:* 2–3 min absolutní ticho _(hlavní list; rychlíci odstřižky Bonus 1B–2B)_ $arrow$ *30 s Checkpoint na tabuli* _(jen 1. řádek!)_ $arrow$ samostatné dotažení + 30 s kontrola se sousedem $arrow$ bleskové ověření výsledku.
      #v(4pt)
      *Checkpointy (co napsat na tabuli):*
      - *Blok 1 / 1A:* rovnice po roznásobení závorky (stačí $dot 10$).
      - *Blok 2 / 2A:* rovnice ze zbytků $3/5 (x + 5) = 3/4 x$.
      - *Blok 3 / 2A:* převod $1/4 = 25thin\%$ a zdůraznit _„zbylo $60thin\%$“_.
      #v(4pt)
      *Krizový jízdní řád (při časové tísni):*
      - *Nepodkročitelné minimum:* Blok 1 (*1A + 2A*), Blok 2 (*1A + 2A*), Blok 3 (*1A* – rychlé vítězství za 4 min).
      - *Přesunout na doma:* Blok 3 (*2A – jablka*) do dobrovolné odvety, aby v 55. min šel ven Exit Ticket.
    ]
  ],
)

#v(5pt)

// 2. ROZCVIČKA + DOMÁCÍ CVIČENÍ + EXIT TICKET
#grid(
  columns: (0.85fr, 1.32fr, 0.93fr),
  gutter: 8pt,
  [
    #box-sec[
      *Rozcvička (Do Now)*
      #v(2pt)
      *1.* $0","8 thin "m"^3 = 800 thin "l"$ \
      $800 - 150 = bold(650 thin "l")$
      #v(4pt)
      *2.* $(1","69 + 0","81) : 5$ \
      $= 2","5 : 5 = bold(0","5)$ \
      #past[Past: $16","9$ místo $1","69$]
    ]
  ],
  [
    #box-sec[
      *Domácí cvičení (klíč na listu)*
      #v(2pt)
      *Dril 1:* *a)* $1 thin 400 - 350 = bold(1 thin 050 thin "l")$ #h(4pt) *b)* $60 + 2","5 = bold(62","5 thin "l")$ \
      *Dril 2:* $(1","96 - 0","64) : 6 = 1","32 : 6 = bold(0","22)$ \
      *Dril 3:* $-5/8 - 4/8 + 3/8 = -6/8 = bold(-3/4)$ \
      *Dril 4:* $1/15 : 1/3 = bold(1/5)$ #h(6pt) *Dril 5:* $3 + 24x - 10 = 2x + 15 arrow bold(x = 1)$ \
      *Odveta D1:* chyby: sečtení před násob., $-(-)$ $arrow bold(-9/10)$ \
      *Odveta D2:* $1/2 (x + 100) = 3/4 x arrow bold(x = 200 thin "Kč")$ #h(4pt) *D3:* viz Blok 3 / 2B
    ]
  ],
  [
    #box-sec[
      *Exit Ticket (4 min u dveří)*
      #v(2pt)
      *1.* $1/3 + 2x - 1/3 = 2/3 x + 4$ \
      $2x = 2/3 x + 4 arrow 4x = 12$ \
      $arrow bold(x = 3)$
      #v(3pt)
      *2.* $5/8 = 35 arrow 1/8 = 7$ \
      Původně $bold(56)$, rozdal $bold(21)$. \
      #past[Past: $35 : 3$ místo $: 5$]
    ]
  ],
)

#v(5pt)

// 3. BLOK 1
#box-sec[
  #grid(
    columns: (1.22fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 1 – Hlavní trať (1A, 2A)*
      #v(2pt)
      #checkpoint[*Checkpoint u 1A:* $7/5 + 4x - 3/2 = 3/5 x + 33/10$ _(stačí násobit $10$ místo $40$!)_. U *2A:* čitatel odčítat, jmenovatel krátit.]
      #v(3pt)
      *1A Rovnice:* $7/5 + 4x - 3/2 = 3/5 x + 33/10 slash dot 10$ \
      $14 + 40x - 15 = 6x + 33 arrow 34x = 34 arrow bold(x = 1)$
      #v(3pt)
      *2A Složený zlomek:* čitatel $9/12 - 8/12 = 1/12$; jmenovatel $3/4 - 1/6 = 7/12$ \
      $1/12 : 7/12 = bold(1/7)$ \
      #past[Past: zákaz krácení křížem v čitateli $3/4 - 2/3$, ale povinné krácení ve jmenovateli $4/9 dot 3/8$]
    ],
    [
      *BLOK 1 – Bonusy (1B, 2B)*
      #v(3pt)
      *1B Rovnice (mínus před závorkou):* \
      $5/6 - 3x + 7/4 = 1/3 x + 31/12 slash dot 12$ \
      $10 - 36x + 21 = 4x + 31 arrow -40x = 0 arrow bold(x = 0)$
      #v(4pt)
      *2B Složený zlomek (záporné výsledky):* \
      čitatel $2/5 - 3/5 = -1/5$; jmenovatel $12/30 - 25/30 = -13/30$ \
      $(-1/5) : (-13/30) = bold(6/13)$
    ],
  )
]

#v(5pt)

// 4. BLOK 2
#box-sec[
  #grid(
    columns: (1.22fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 2 – Hlavní trať (1A, 2A – dvojče úlohy 5)*
      #v(2pt)
      #checkpoint[*Checkpoint u 2A (po 3 min):* jen rovnice ze zbytků $3/5 (x + 5) = 3/4 x$. Na konci 30 s zkratka přes dílky.]
      #v(3pt)
      *1A Překlad (co ZBYLO):* *a)* $bold(5/7 x)$ #h(12pt) *b)* $bold(5/8 (x + 10))$
      #v(3pt)
      *2A Bára a Klára:* Klára $= x$, Bára $= x + 5$ \
      $3/5 (x + 5) = 3/4 x slash dot 20 arrow 12x + 60 = 15x arrow x = 20$ (Klára)
      #v(2pt)
      - *a)* Bára: $bold(25 "figurek")$ #h(8pt) *b)* Klára půjčila: $1/4 dot 20 = bold(5 "figurek")$ \
      #past[Past u b): napíšou $15$ (zbylo) nebo $20$ (celkem) místo $5$ (půjčila)!]
    ],
    [
      *BLOK 2 – Bonusy (1B, 2B)*
      #v(3pt)
      *1B Mix procent a zlomků:* \
      Honza zbylo $2/5 x = 0","4x$; Marek zbylo $65thin\% = 0","65(x - 20)$ \
      Celkem: $0","4x + 0","65x - 13 = bold(1","05x - 13)$
      #v(4pt)
      *2B Ondřej a Lukáš (rozdíl zbytků):* \
      Lukáš $= x$, Ondřej $= x + 12$ \
      $3/4 x = 3/7 (x + 12) + 9 slash dot 28 arrow 21x = 12x + 144 + 252$ \
      $9x = 396 arrow x = 44$ (Lukáš) $arrow$ Ondřej $bold(56 "odznaků")$
    ],
  )
]

#v(5pt)

// 5. BLOK 3
#box-sec[
  #grid(
    columns: (1.22fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 3 – Hlavní trať (1A, 2A – dvojče úlohy 11)*
      #v(2pt)
      #checkpoint[*Checkpoint u 2A:* převod $1/4 = 25thin\%$ a podtrhnout slovo *ZBYLO* ($60thin\%$ nesklizených = 2. + 3. den).]
      #v(3pt)
      *1A Třešně (dvojče 11.1):* \
      Zbylo $3/7 = 45 thin "kg" arrow 1/7 = 15 thin "kg" arrow 7/7 = bold(105 thin "kg")$ \
      #past[Past: dělí $45$ čtyřkou (prodané) místo trojkou (zbylé)!]
      #v(3pt)
      *2A Jablka (dvojče 11.2):* \
      2. den $= 60thin\% - 25thin\% = 35thin\% = 70 thin "kg" arrow 1thin\% = 2 thin "kg" arrow bold(200 thin "kg")$ \
      #past[Past: čtou „$60thin\%$ se sklidilo“ místo „zbylo“!]
    ],
    [
      *BLOK 3 – Bonusy (1B, 2B)*
      #v(3pt)
      *1B Zlomek ze zbytku:* \
      1. den $3/7$ (zbylo $4/7$), 2. den polovina zbytku $= 2/7$ \
      Zbylo na 3. den: $2/7 = 36 thin "kg" arrow 1/7 = 18 thin "kg" arrow bold(126 thin "kg")$
      #v(4pt)
      *2B Tři stánky (dvojče 11.3 / i Odveta D3):* \
      - *a)* Po rozdělení na 3 stáncích: $3 dot 3/5 x = bold(1","8x)$ _($9/5 x$)_
      - *b)* $0","75x + 0","55x + 70 = 1","8x arrow 0","5x = 70 arrow bold(x = 140 thin "kg")$
    ],
  )
]
