#set page(
  paper: "a4",
  margin: (x: 10mm, y: 7.5mm),
  footer: context [
    #set text(size: 7.2pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Lektorský tahák (Procenta a výpočetní trojúhelník)],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.3pt,
  lang: "cs",
)

#set par(leading: 0.42em)
#set list(spacing: 0.25em)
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

#text(size: 11.5pt, weight: "bold")[Lektorský tahák: Procenta a výpočetní trojúhelník (60 min)]
#v(2pt)
#line(length: 100%, stroke: 0.9pt + black)
#v(4pt)

// 1. HARMONOGRAM & KRIZOVÝ PLÁN
#grid(
  columns: (1.25fr, 1fr),
  gutter: 10pt,
  [
    #box-sec(fill: luma(246))[
      *Harmonogram (60 min):*
      - *00–04 min:* Rozcvička potichu + kontrola postupů DÚ v uličce
      - *04–08 min:* Tabule – trojúhelník + „pracovní převlek“ + pravidlo shody
      - *08–24 min:* Blok 1 (3 min ticho na 1.1–1.2 $arrow$ Checkpoint $arrow$ 1.3)
      - *24–40 min:* Blok 2 (sčítat vs. násobit; Checkpoint po 2.2)
      - *40–55 min:* Blok 3 („za slovem NEŽ“ $arrow$ 10 min na úlohu 3.3)
      - *55–60 min:* Zadat DÚ (1–5) + vybrat Vstupenky u dveří
    ]
  ],
  [
    #box-sec[
      *Tabule (04–08 min) & Krizový řád:* \
      Příklad na tabuli: *„Z 200 sedadel je 60 obsazených (30 %).“* \
      - Zakrýt rukou všechny 3 rohy; 30 % psát jako $0","3$ nebo $3/10$.
      - *Shoda:* Zlevněná cena nahoře = zbylá % dole!
      #v(3pt)
      *Při časové tísni:* \
      - *Nevypustit:* Blok 1 celý, Blok 2 (`2.1`, `2.2`), Blok 3 (`3.1`, `3.3`).
      - *Přeskočit:* Blok 2 (`2.3` bunda), Blok 3 (`3.2` čtverce).
    ]
  ],
)

#v(5pt)

// 2. VÝSLEDKY A PASTI – ROZCVIČKA, DÚ, VSTUPENKA
#grid(
  columns: (1fr, 1fr, 0.85fr),
  gutter: 8pt,
  [
    #box-sec[
      *Rozcvička:* \
      *1.* $4x - (3x - 2) = 8 arrow bold(x = 6)$ \
      #text(size: 7.5pt, fill: luma(70))[_Past: otočit $-2$ na $+2$ a násobit pravou stranu 4._] \
      *2.* A: $bold(1/4)$ | B: $bold(5thin\%)$ | C: $bold(0","04)$, $bold(1/25)$ | D: $bold(40thin\%)$, $bold(0","4)$
    ]
  ],
  [
    #box-sec[
      *Domácí úkol (kontrola příště):* \
      *1.* $4x - 10 = 6 arrow bold(x = 4)$ \
      *2.* $2x + 12 = 3x - 6 arrow bold(x = 18)$ \
      *3.* $3(3x+1) - 2(2x-5) = 48 arrow bold(x = 7)$ \
      *4.* $2(4x - 6) = bold(8x - 12)$ \
      *5.* $180 : 3/4 = 240$ celkem $arrow bold(60 "volných")$
    ]
  ],
  [
    #box-sec[
      *Vstupenka ze dveří:* \
      *1.* $3x - (x - 4) = 18$ \
      $2x + 4 = 18 arrow bold(x = 7)$ \
      *2. a)* $12 : 1/20 = bold(240 "míst")$ \
      *2. b)* $(10 - 8)/8 = 2/8 = bold(25thin\%)$
    ]
  ],
)

#v(5pt)

// 3. BLOK 1
#box-sec[
  #grid(
    columns: (1.25fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 1 – Hlavní list (1.1–1.3):* \
      *1.1* *a)* $250 dot 0","3 = bold(75 "Kč")$ | *b)* $160 dot 0","15 = bold(24 "m")$ \
      *c)* $24 : 0","3 = bold(80 "žáků")$ | *d)* $15 : 1/25 = bold(375 "míst")$ \
      *e)* $20/80 = 1/4 = bold(25thin\%)$ | *f)* $45/300 = bold(15thin\%)$ \
      *1.2* *a)* $1 thin 800 : 0","2 = bold(9 thin 000 "Kč")$ \
      *b)* $9 thin 600 : 0","8 = bold(12 thin 000 "Kč")$ #text(size: 7.5pt, fill: luma(70))[_(Past: +20 % z 9 600 = 11 520!)_] \
      *1.3 Parkoviště:* loni $15 : 1/20 = 300$, letos $15 : 1/25 = 375$ $arrow$ $375 - 300 = bold(75 "míst (C)")$
    ],
    [
      *BLOK 1 – Bonusy (1B–3B):* \
      *1B a)* $1","5 "h" = 90 "min" arrow 18/90 = bold(20thin\%)$ \
      *1B b)* Celek $= 45 : 3/20 = 300$; $40thin\% = bold(120)$ \
      *2B Divadlo:* $54$ je $90thin\%$ ($0","9$) obsazených $arrow$ obsaz. $54 : 0","9 = 60$ $arrow$ celkem $60 + 54 = bold(114 "sedadel")$ \
      *3B Knihovna:* loni $18 : 0","06 = 300$ (282 čes.); letos $18+2 = 20$ cizojaz. $= 1/20 arrow 400$ (380 čes.) $arrow$ $380 - 282 = bold(98 "českých knih")$
    ],
  )
]

#v(5pt)

// 4. BLOK 2
#box-sec[
  #grid(
    columns: (1.25fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 2 – Hlavní list (2.1–2.3):* \
      _Checkpoint po 2.2: proč u Kláry sčítáme a u nádrže násobíme._ \
      *2.1* *a)* $20+30 = 50thin\% arrow$ zbylo $bold(50thin\% = 500 "Kč")$ \
      *b)* $0","8 dot 0","7 = 0","56 arrow$ zbylo $bold(56thin\% = 560 "Kč")$ \
      *2.2 a) Kniha:* $35thin\% + 40thin\% = 75thin\%$, zbývá $25thin\% = 1/4 arrow 50 : 1/4 = bold(200 "stran")$ \
      *2.2 b) Nádrž:* zbytek $3/5$, zůstala $1/3$ z něj $arrow 1/3 dot 3/5 = 1/5 arrow 120 : 1/5 = bold(600 "l")$ \
      *2.3 Bunda:* *a)* $2 thin 000 dot 1","2 dot 0","75 = bold(1 thin 800 "Kč")$ | *b)* $200 / (2 thin 000) = bold(10thin\%)$
    ],
    [
      *BLOK 2 – Bonusy (1B–3B):* \
      *1B:* 1. zboží $x dot 1","25 dot 0","8 = bold(1","00 x)$; 2. zboží $x dot 1","2 dot 0","8 = bold(0","96 x) arrow$ *levnější je 2. zboží* \
      *2B Sad:* jabl. $40thin\%$, hruš. $0","25 dot 0","6 = 15thin\%$, švestky $45thin\%$. Rozdíl $45 - 40 = 5thin\%$ ($0","05$) $= 18 arrow 18 : 0","05 = bold(360 "stromů")$ \
      *3B Stan:* $1","25 dot 0","88 = 1","10 arrow 3 thin 300 : 1","1 = bold(3 thin 000 "Kč")$
    ],
  )
]

#v(5pt)

// 5. BLOK 3
#box-sec[
  #grid(
    columns: (1.25fr, 1fr),
    gutter: 12pt,
    [
      *BLOK 3 – Hlavní list (3.1–3.3):* \
      _Před 3.3: spočítat kvádry ($A=2, B=3, C=5$) a zakroužkovat „NEŽ …“!_ \
      *3.1* *a)* $40/160 = bold(25thin\%)$ | *b)* $40/200 = bold(20thin\%)$ \
      *3.2* *a)* obvody $16, 20$: $4/16 = bold(25thin\%)$ | *b)* obsahy $16, 25$: $9/25 = bold(36thin\%)$ \
      *3.3 Tělesa:* *1.* $(3-2)/2 = 1/2 = bold(50thin\% " (E)")$ \
      *2.* $(5-3)/5 = 2/5 = bold(40thin\% " (D)")$ #text(size: 7.5pt, fill: luma(70))[_(Past: $2/3$ dá F!)_] \
      *3.* otvor $1 thin "cm"^3$, těleso C $10 thin "cm"^3 arrow 1/10 = bold(10thin\% " (A)")$
    ],
    [
      *BLOK 3 – Bonusy (1B–3B):* \
      *1B:* Pavel $= 100$, Petr $= 125 arrow 25/125 = 1/5 = bold(20thin\%)$ \
      *2B:* $S_A = bold(16 thin "cm"^2)$, $S_B = bold(22 thin "cm"^2)$ (3 kvádry: $2(6+3+2)$) \
      Rozdíl $6/16 = 3/8 = bold(37","5thin\%)$ \
      *3B:* Upravené C má $4$ kvádry, B má $3$ kvádry: \
      $(4 - 3)/3 = 1/3 approx bold(33","3thin\%)$ _(tj. $33 1/3thin\%$)_
    ],
  )
]
