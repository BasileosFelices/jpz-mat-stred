#set page(
  paper: "a4",
  margin: (x: 10mm, y: 5.5mm),
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 8.9pt,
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

#let strip(title, body) = {
  block(
    width: 100%,
    height: 100%,
    inset: (y: 3.5mm),
    [
      *#title*
      #v(3pt)
      #body
    ],
  )
}

#grid(
  columns: 1fr,
  rows: (1.06fr, 1.04fr, 0.90fr),
  stroke: (_, y) => (
    bottom: if y < 2 { (paint: luma(140), thickness: 0.55pt, dash: "dashed") } else { none },
  ),
  // ====================================================================
  // STRIP 1: BLOK 1
  // ====================================================================
  strip("Bonus – Blok 1")[
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *1B.*
      #v(2pt)
      #grid(
        columns: (1fr, 1.15fr),
        gutter: 14pt,
        [
          *a)* Kolik procent z $1","5$ hodiny představuje $18$ minut?
          #v(22pt)
          #align(right)[#dot-line(1.6cm) %]
        ],
        [
          *b)* Číslo $45$ představuje $3/20$ neznámého celku. Vypočítej, kolik je $40thin\%$ z tohoto celku.
          #v(10pt)
          #align(right)[Odpověď: #dot-line(1.6cm)]
        ],
      )
    ]

    #v(4.5pt)

    #grid(
      columns: (1fr, 1.25fr),
      gutter: 10pt,
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *2B.* V divadelním sále je $54$ volných sedadel, což je o $10thin\%$ méně, než kolik sedadel je obsazených. Kolik sedadel má celý divadelní sál dohromady?
          #v(36pt)
          #align(right)[Celkem: #dot-line(1.6cm) sedadel]
        ]
      ],
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *3B.* V knihovně bylo loni $18$ cizojazyčných knih, což představovalo $6thin\%$ všech knih. Letos dokoupili české knihy a zároveň přidali $2$ nové cizojazyčné knihy, takže všechny cizojazyčné knihy nyní tvoří $1/20$ nové celkové kapacity knihovny. O kolik *českých* knih se knihovna rozrostla?
          #v(16pt)
          #align(right)[O #dot-line(1.6cm) českých knih]
        ]
      ],
    )
  ],

  // ====================================================================
  // STRIP 2: BLOK 2
  // ====================================================================
  strip("Bonus – Blok 2")[
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *1B.* První zboží o ceně $x "Kč"$ nejprve zdražilo o $25thin\%$ a poté byla tato nová cena snížena o $20thin\%$. Druhé zboží o ceně $x "Kč"$ nejprve zdražilo o $20thin\%$ a poté byla nová cena snížena o $20thin\%$. Vyjádři konečnou cenu obou výrobků desetinným násobkem $x$ a urči, které zboží je nyní levnější.
      #v(18pt)
      #align(right)[1\. zboží: #dot-line(1.5cm) $dot x$ #h(14pt) 2\. zboží: #dot-line(1.5cm) $dot x$ #h(14pt) Levnější je: #dot-line(2.2cm)]
    ]

    #v(4.5pt)

    #grid(
      columns: (1.1fr, 1fr),
      gutter: 10pt,
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *2B.* V sadu rostou pouze jabloně, hrušně a švestky. Jabloně tvoří $40thin\%$ všech stromů. Hrušně tvoří $25thin\%$ *ze zbývajících* stromů a zbytek jsou švestky. Švestek je v sadu o $18$ více než jabloní. Kolik stromů roste v sadu celkem?
          #v(18pt)
          #align(right)[Celkem: #dot-line(1.6cm) stromů]
        ]
      ],
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *3B.* Cena stanu byla před sezónou zvýšena o $25thin\%$. Po sezóně byla tato nová cena snížena o $12thin\%$ na konečných 3~300~Kč. Vypočítej původní cenu stanu před zdražením.
          #v(29pt)
          #align(right)[Původní cena: #dot-line(1.6cm) Kč]
        ]
      ],
    )
  ],

  // ====================================================================
  // STRIP 3: BLOK 3
  // ====================================================================
  strip("Bonus – Blok 3")[
    #cermat-box(inset: (x: 8pt, y: 5pt))[
      *1B.* Petr má o $25thin\%$ více peněz než Pavel. O kolik procent má Pavel méně peněz než Petr?
      #v(18pt)
      #align(right)[O #dot-line(1.5cm) %]
    ]

    #v(4.5pt)

    #grid(
      columns: (1.1fr, 1fr),
      gutter: 10pt,
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *2B.* Vypočítej v $"cm"^2$ celkový povrch tělesa A a celkový povrch tělesa B ze zadání úlohy 3.3. O kolik procent je povrch tělesa B větší než povrch tělesa A?
          #v(18pt)
          $S_A =$ #dot-line(1.1cm) $"cm"^2$ #h(6pt) $S_B =$ #dot-line(1.1cm) $"cm"^2$ #h(6pt) o #dot-line(1.1cm) %
        ]
      ],
      [
        #cermat-box(inset: (x: 8pt, y: 5pt))[
          *3B.* Pokud z původního tělesa C (z úlohy 3.3) odebereme jeden celý základní kvádr, o kolik procent bude objem tohoto upraveného tělesa C větší než objem tělesa B?
          #v(18pt)
          #align(right)[O #dot-line(1.5cm) %]
        ]
      ],
    )
  ],
)
