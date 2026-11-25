#set page(
  paper: "a4",
  margin: (x: 12mm, y: 8.5mm),
  footer: context [
    #set text(size: 7.8pt, fill: luma(110))
    #grid(
      columns: (1fr, 1fr),
      [JPZ Matematika – Procvičování zlomků, procent a celku],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  ],
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.2pt,
  lang: "cs",
)

#set par(leading: 0.48em)
#set list(spacing: 0.35em)
#show math.equation: set text(size: 1.06em)

// CERMAT styl: ostrý černý rámeček s výchozím textem úlohy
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

#let drill-item(num, prompt, work-len: 2.3cm, ans-len: 1.4cm) = {
  grid(
    columns: (1fr, auto),
    align: bottom,
    [#text(weight: "bold")[#num] #prompt],
    [#dot-line(work-len) $=$ #dot-line(ans-len)],
  )
}

#let part-item(num, prompt, ans-len: 1.7cm) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 6pt,
    align: bottom,
    [#text(weight: "bold")[#num] #prompt],
    dot-line(ans-len),
  )
}

// ======================================================================
// STRANA 1: POČTY SE ZÁKLADEM, RELATIVNÍ ČÁSTÍ A ČÁSTÍ
// ======================================================================

#grid(
  columns: (1fr, auto),
  align: bottom,
  [
    #text(size: 13pt, weight: "bold")[Pracovní list: Část, celek a procenta] \
    #text(size: 8.5pt, fill: luma(80))[Opakování k 1. a 2. lekci JPZ – základ, relativní část a část]
  ],
  align(right)[
    #text(size: 8.5pt)[Jméno: #box(line(length: 4.2cm, stroke: 0.5pt + black))]
  ],
)
#v(3pt)
#line(length: 100%, stroke: 1pt + black)
#v(5pt)

#cermat-box(fill: luma(246), stroke: 0.85pt + black, inset: (x: 9pt, y: 5.5pt))[
  *Klíčová myšlenka: Slovo „z / ze“ v matematice znamená NÁSOBENÍ ($dot$).*
  #v(3pt)
  #grid(
    columns: (1.12fr, 1fr),
    gutter: 12pt,
    [
      #set par(leading: 0.72em)
      - *Část z celku:* $"část" = "zlomek (nebo %)" dot "celek"$ \
        _Třetina z 240_ $= 1/3 dot 240 = 80$ \
        _40 % z 150_ $= 40/100 dot 150 = 2/5 dot 150 = 60$ \
        _$2/3$ ze zbytku ($3/5$)_ $= 2/3 dot 3/5 = 2/5$ celku
    ],
    [
      #set par(leading: 0.72em)
      - *Jaká část je to z celku?* $"zlomek" = "část"/"celek"$ _(do zákl. tvaru)_
      - *Hledáme celý základ (celek):* \
        Víme, že $3/4$ celku jsou $36$: \
        $1/4$ celku $= 36 : 3 = 12 arrow "celek" = 12 dot 4 = 48$.
    ],
  )
]

#v(6pt)

// 1. ČÁST Z CELKU
*1. Část z celku („z“ přepiš na násobení)*
#v(2pt)
#cermat-box[
  U každého příkladu *nejprve zapiš výpočet jako součin* (např. *třetina z 180* $arrow 1/3 dot 180$) a poté jej vypočítej. U jednotek si nezapomeň převést celek na menší jednotku.
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  row-gutter: 7pt,
  drill-item("1.1", [$1/3$ ze $180$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.6", [$4/15$ z $0","45$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.2", [$2/5$ ze $150$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.7", [$25thin\%$ z $320$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.3", [$5/6$ ze $42$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.8", [$40thin\%$ ze $75$:], work-len: 2.2cm, ans-len: 1.4cm),
  drill-item("1.4", [$3/8$ ze $2 "kg"$ _(v g)_:], work-len: 1.9cm, ans-len: 1.4cm),
  drill-item("1.9", [$15thin\%$ z $200 "Kč"$:], work-len: 2.0cm, ans-len: 1.4cm),
  drill-item("1.5", [$7/12$ ze $3 "h"$ _(v min)_:], work-len: 1.8cm, ans-len: 1.4cm),
  drill-item("1.10", [$120thin\%$ z $50$:], work-len: 2.1cm, ans-len: 1.4cm),
)

#v(5pt)

// 2. RELATIVNÍ ČÁST
*2. Relativní část: převody, zbytek do celku a „část z části“*
#v(2pt)
#cermat-box[
  Procenta zapiš zlomkem v základním tvaru (a naopak) a urči zbytek do celku. V druhé části spočítej zlomek z jiného zlomku vynásobením a zkrať výsledek na základní tvar.
]
#v(4pt)

#grid(
  columns: (1.02fr, 1fr),
  gutter: 14pt,
  [
    *2.1 Doplň tabulku:*
    #v(2pt)
    #table(
      columns: (auto, 1fr, 1fr, 1.15fr),
      align: center + horizon,
      stroke: 0.6pt + black,
      inset: (x: 4pt, y: 4pt),
      [*Zadání*], [*Zlomek* \ *(zákl. tvar)*], [*Procenta*], [*Zbytek do celku* \ *(zlomkem)*],
      [$40thin\%$], [], [$40thin\%$], [],
      [$3/4$], [$3/4$], [], [],
      [$15thin\%$], [], [$15thin\%$], [],
      [$3/5$], [$3/5$], [], [],
    )
  ],
  [
    *2.2 Část z části (součin zlomků):*
    #v(3pt)
    *a)* $3/4 dot 8/9 =$ #dot-line(1.8cm) #h(10pt) *b)* $5/7 dot 14/15 =$ #dot-line(1.8cm)
    #v(4pt)
    *c)* Ze zbylých $3/5$ kapesného utratil Tomáš $2/3$ za knihu. Jakou část _původního_ kapesného utratil? \
    #v(2pt)
    Výpočet: #dot-line(3.1cm) $=$ #dot-line(1.7cm)
    #v(4pt)
    *d)* Z nádrže odčerpali dopoledne $40thin\%$ vody a odpoledne $2/3$ _ze zbytku_. Jaká část původní vody v nádrži ještě zbyla? \
    #v(2pt)
    Výpočet: #dot-line(3.1cm) $=$ #dot-line(1.7cm)
  ],
)

#v(5pt)

// 3. JAKÁ ČÁST CELKU
*3. Jaká část celku? (Výsledky zapiš zlomkem v základním tvaru)*
#v(2pt)
#cermat-box[
  Vyjádři zlomkem v základním tvaru, jakou část z celku tvoří daná hodnota ($"část"/"celek"$). Pozor na stejné jednotky a na to, co tvoří celý základ!
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  [
    #part-item("3.1", [Jakou částí z $240 "Kč"$ je $90 "Kč"$?], ans-len: 1.5cm)
    #v(5pt)
    #part-item("3.2", [Z $45$ jablek je $18$ červených. Jakou část tvoří červená?], ans-len: 1.5cm)
    #v(5pt)
    #part-item("3.3", [Jakou část z $1","5 "h"$ tvoří $25 "min"$?], ans-len: 1.5cm)
  ],
  [
    #part-item("3.4", [Ve třídě je $12$ chlapců a $16$ dívek. Jakou část ze _všech žáků_ tvoří dívky?], ans-len: 1.5cm)
    #v(6pt)
    *3.5* Z $250 "Kč"$ jsem utratil $50 "Kč"$. Jakou část jsem utratil (zlomkem) a kolik *procent* mi zbylo? \
    #v(2pt)
    Utratil: #dot-line(1.4cm) #h(10pt) Zbylo: #dot-line(1.4cm)
  ],
)

#v(5pt)

// 4. ZNÁME ČÁST, HLEDÁME CELEK
*4. Známe část, hledáme celek (základ)*
#v(2pt)
#cermat-box[
  Víme, kolik činí určitá část, a hledáme celý základ ($100thin\%$). Rozmysli si, kolika dílkům odpovídá známé číslo, najdi $1$ dílek a pak celý základ.
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  row-gutter: 4pt,
  part-item("4.1", [$3/4$ čísla $x$ jsou $36$. Urči $x$.], ans-len: 1.5cm),
  part-item("4.4", [$40thin\%$ ceny zájezdu je 3~200~Kč. Cena celého zájezdu?], ans-len: 1.5cm),
  part-item("4.2", [$5/8$ délky tyče je $40 "cm"$. Celá délka?], ans-len: 1.5cm),
  part-item("4.5", [Po slevě $20thin\%$ stojí tričko $320 "Kč"$. Původní cena?], ans-len: 1.5cm),
  part-item("4.3", [Po přečtení $5/7$ knihy zbývá $36$ stran. Kolik má kniha stran?], ans-len: 1.4cm),
  part-item("4.6", [Větší číslo je o třetinu větší než menší a rovná se $120$. Kolik je menší číslo?], ans-len: 1.4cm),
)

#pagebreak()

// ======================================================================
// STRANA 2: SLOVNÍ ÚLOHY (DO FOROTY)
// ======================================================================

#text(size: 13pt, weight: "bold")[Slovní úlohy (do foroty)] \
#text(size: 8.5pt, fill: luma(80))[Řeš postupně v krocích. Vždy si nejprve ujasni, z čeho se daná část bere (z celku, nebo ze zbytku).]
#v(3pt)
#line(length: 100%, stroke: 1pt + black)
#v(7pt)

#let word-problem(num, title, text-box, question, height: 2.1cm) = {
  block(breakable: false)[
    *#num. #title*
    #v(2.5pt)
    #cermat-box(inset: (x: 9pt, y: 6.5pt))[
      #text-box
    ]
    #v(3.5pt)
    #question
    #v(height)
    #align(right)[
      #text(size: 8.8pt)[Odpověď: #box(line(length: 5.0cm, stroke: 0.55pt + black))]
    ]
  ]
}

#word-problem(
  "5",
  "Tomášovy úspory",
  [
    Tomáš měl našetřenou určitou částku. První den utratil $1/3$ všech svých úspor. Druhý den utratil $1/4$ ze zbytku peněz. Po těchto dvou dnech mu v pokladničce zbylo rovných $600$ Kč.
  ],
  [_Kolik korun měl Tomáš našetřeno původně?_],
  height: 2.2cm,
)

#v(9pt)

#word-problem(
  "6",
  "Zahradník",
  [
    Zahradník sázel stromky. V pátek zasadil $2/5$ všech stromků. V sobotu zasadil $1/3$ ze zbývajících stromků a na neděli mu zbylo posledních $24$ stromků.
  ],
  [_Kolik stromků měl zahradník původně?_],
  height: 2.2cm,
)

#v(9pt)

#word-problem(
  "7",
  "Klára a kniha",
  [
    Klára četla knihu. V pondělí přečetla $1/4$ knihy. V úterý přečetla $1/3$ knihy. Do konce jí zbývá ještě $50$ stran.
  ],
  [_Kolik stran má celá kniha?_],
  height: 2.2cm,
)

#v(9pt)

#word-problem(
  "8",
  "Dva sudy",
  [
    Větší sud má o třetinu větší objem než menší sud. Objem většího sudu je $360$ litrů.
  ],
  [_Vypočtěte v litrech objem menšího sudu._],
  height: 2.0cm,
)

#v(1fr)
#line(length: 100%, stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed"))
#v(4pt)
#[
  #set text(size: 7.5pt, fill: luma(85))
  #set par(leading: 0.72em)
  *Výsledky pro kontrolu (zakryj si při počítání):* \
  *1.* 1.1: $60$ | 1.2: $60$ | 1.3: $35$ | 1.4: $750 "g"$ | 1.5: $105 "min"$ | 1.6: $3/25 = 0","12$ | 1.7: $80$ | 1.8: $30$ | 1.9: $30 "Kč"$ | 1.10: $60$. \
  *2.* 2.1: $40thin\% = 2/5$ (zbytek $3/5$); $3/4 = 75thin\%$ (zb. $1/4$); $15thin\% = 3/20$ (zb. $17/20$); $3/5 = 60thin\%$ (zb. $2/5$). 2.2: a) $2/3$, b) $2/3$, c) $2/5$, d) $1/5$. \
  *3.* 3.1: $3/8$ | 3.2: $2/5$ | 3.3: $5/18$ | 3.4: $4/7$ | 3.5: utratil $1/5$, zbylo $80thin\%$. \
  *4.* 4.1: $48$ | 4.2: $64 "cm"$ | 4.3: $126$ stran | 4.4: 8~000~Kč | 4.5: $400 "Kč"$ | 4.6: $90$. \
  *Slovní úlohy:* *5.* 1~200~Kč | *6.* $60$ stromků | *7.* $120$ stran | *8.* $270$ litrů.
]
