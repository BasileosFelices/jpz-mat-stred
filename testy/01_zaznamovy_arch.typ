// ============================================================================
// ZÁZNAMOVÝ ARCH – DIDAKTICKÝ TEST 1 (Zkrácená verze, max. 31 bodů)
// Formát: A4 na výšku, oboustranný tisk na 1 list (2 strany)
// ============================================================================

#set page(
  paper: "a4",
  margin: (top: 15mm, bottom: 15mm, left: 15mm, right: 15mm),
  footer: context {
    let p = counter(page).get().first()
    set text(size: 8.5pt, fill: luma(60))
    line(length: 100%, stroke: 0.4pt + luma(160))
    v(-4pt)
    if p == 1 {
      align(right)[
        Záznamový arch k didaktickému testu 1 #h(10pt) *#p*
      ]
    } else {
      align(left)[
        *#p* #h(10pt) Záznamový arch k didaktickému testu 1
      ]
    }
  },
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.5pt,
  lang: "cs",
  fill: black,
)

#set par(leading: 0.5em)

// ============================================================================
// POMOCNÉ KOMPONENTY PRO ZÁZNAMOVÝ ARCH (STYL CERMAT)
// ============================================================================

// Miniaturní vektorové ikony [X] (křížek) a [■] (začernění při opravě)
#let icon-x(size: 8.5pt) = box(
  baseline: 1.5pt,
  width: size,
  height: size,
  {
    place(top + left, rect(width: size, height: size, fill: white, stroke: 0.65pt + black))
    place(top + left, line(start: (1.5pt, 1.5pt), end: (size - 1.5pt, size - 1.5pt), stroke: 0.9pt + black))
    place(top + left, line(start: (size - 1.5pt, 1.5pt), end: (1.5pt, size - 1.5pt), stroke: 0.9pt + black))
  },
)

#let icon-fill(size: 8.5pt) = box(
  baseline: 1.5pt,
  width: size,
  height: size,
  rect(width: size, height: size, fill: black, stroke: 0.65pt + black),
)

// Rohový štítek v levém horním rohu bílého pole
#let corner-tag(body) = box(
  fill: luma(246),
  stroke: (right: 0.55pt + black, bottom: 0.55pt + black),
  inset: (x: 5pt, y: 2.5pt),
  text(size: 8.2pt)[#body],
)

// Podtržená linka pro vepsání odpovědi
#let ans-line(len) = box(line(length: len, stroke: 0.55pt + luma(60)))

// Jemná čtvercová síť 5 × 5 mm pro pole s postupem (úlohy 3 a 4)
#let work-grid-box(
  width: 100%,
  height: 67mm,
  tag: [],
  bottom-bar: [],
  stroke-top: 0.7pt + black,
) = {
  box(width: width, height: height, clip: true, {
    // Bílý podklad
    place(top + left, rect(width: 100%, height: 100%, fill: white, stroke: none))

    // Světle šedá čtvercová síť 5 × 5 mm (v oblasti nad spodním pruhem)
    let grid-stroke = 0.35pt + luma(228)
    let cols = 36 // 36 × 5 mm = 180 mm (pokryje celou šířku pole)
    let rows = int(height / 5mm)
    for i in range(1, cols) {
      place(top + left, line(start: (i * 5mm, 0mm), end: (i * 5mm, height), stroke: grid-stroke))
    }
    for j in range(1, rows) {
      place(top + left, line(start: (0mm, j * 5mm), end: (180mm, j * 5mm), stroke: grid-stroke))
    }

    // Spodní bílý pruh pro zapsání výsledku (překryje mřížku pro perfektní čitelnost)
    place(
      bottom + left,
      rect(
        width: 100%,
        fill: white,
        stroke: (top: 0.45pt + luma(175)),
        inset: (x: 8pt, y: 5pt),
        bottom-bar,
      ),
    )

    // Rohový štítek vlevo nahoře
    place(top + left, corner-tag(tag))

    // Obvodový rámeček navrch
    place(
      top + left,
      rect(
        width: 100%,
        height: 100%,
        fill: none,
        stroke: (top: stroke-top, bottom: 0.7pt + black, left: 0.7pt + black, right: 0.7pt + black),
      ),
    )
  })
}

// Krátké odpovědní pole s rohovým štítkem (pro 2.1, 2.2, 5.1, 5.2, 6.1, 6.2)
#let short-box(height: 28mm, tag: none, content: [], stroke-left: 0.7pt + black) = {
  box(
    width: 100%,
    height: height,
    {
      place(
        top + left,
        rect(
          width: 100%,
          height: 100%,
          fill: white,
          stroke: (top: 0.7pt + black, bottom: 0.7pt + black, right: 0.7pt + black, left: stroke-left),
        ),
      )
      if tag != none {
        place(top + left, corner-tag(tag))
      }
      place(
        bottom + center,
        dy: -6.5mm,
        content,
      )
    },
  )
}

// Křížkovací čtvereček 6 × 6 mm na šedém pozadí (čistě bílý, tenoučký okraj pro tisk)
#let bubble() = rect(width: 6mm, height: 6mm, fill: white, stroke: 0.3pt + luma(165))

// Hlavní číslo úlohy v levém úzkém sloupci (7.5 mm)
#let outer-num(n) = align(left + top)[
  #pad(top: 1.5pt)[#text(size: 11pt, weight: "bold")[#n]]
]

// ============================================================================
// STRANA 1: HLAVIČKA + OTEVŘENÉ ÚLOHY 1–4
// ============================================================================

// Hlavička archu
#align(center)[
  #text(size: 13.5pt, weight: "bold", tracking: 0.02em)[Záznamový arch k didaktickému testu 1] \
  #v(-1pt)
  #text(size: 8.8pt, fill: luma(70))[Zkrácená verze – max. 31 bodů]
]

#v(5pt)

// Identifikační a bodovací lišta
#rect(
  width: 100%,
  stroke: 0.8pt + black,
  inset: (x: 8pt, y: 5.5pt),
  grid(
    columns: (1fr, auto, auto),
    column-gutter: 12pt,
    align: bottom,
    [Jméno a příjmení: #box(line(length: 4.5cm, stroke: 0.5pt + black))],
    [Datum: #box(line(length: 2.3cm, stroke: 0.5pt + black))],
    [*Body:* #box(line(length: 1.0cm, stroke: 0.5pt + black)) #strong[\/ 31]],
  ),
)

#v(4pt)

// Instrukční rámeček
#rect(
  width: 100%,
  fill: luma(244),
  stroke: 0.6pt + luma(140),
  inset: (x: 9pt, y: 5pt),
  text(size: 8.3pt)[
    #set par(leading: 0.45em)
    - Pište modrou nebo černou propiskou (ne gumovacím perem).
    - Do bílých polí s postupem (úlohy *3* a *4*) zapisujte celý postup řešení.
    - V uzavřených úlohách (*7–11*) správnou možnost křížkujte #icon-x(). Oprava: chybný křížek začerněte #icon-fill() a křížkujte novou volbu.
  ],
)

#v(6pt)

// --- ŘÁDEK 1: ÚLOHA 1 (vlevo) + ÚLOHA 2 (vpravo) ---
#grid(
  columns: (7.5mm, 52mm, 6mm, 7.5mm, 1fr),
  align: top,
  outer-num("1"),
  short-box(
    height: 24mm,
    content: [#ans-line(2.8cm) #text(size: 9pt)[litrů]],
  ),
  [],
  outer-num("2"),
  grid(
    columns: (1fr, 1fr),
    short-box(
      height: 24mm,
      tag: [*2.1*],
      content: [#ans-line(3.6cm)],
    ),
    short-box(
      height: 24mm,
      tag: [*2.2*],
      content: [#ans-line(3.6cm)],
      stroke-left: none,
    ),
  ),
)

#v(5pt)

// --- ÚLOHA 3: Dva postupové boxy pod sebou (3.1 a 3.2) ---
#grid(
  columns: (7.5mm, 1fr),
  align: top,
  outer-num("3"),
  stack(
    dir: ttb,
    spacing: 0pt,
    work-grid-box(
      height: 62mm,
      tag: [*3.1* #h(3pt) Uveďte postup řešení.],
      bottom-bar: align(right)[
        #text(size: 8.8pt)[Výsledek (zlomek v zákl. tvaru): #ans-line(3.4cm)]
      ],
    ),
    work-grid-box(
      height: 62mm,
      tag: [*3.2* #h(3pt) Uveďte postup řešení.],
      stroke-top: 0.6pt + black,
      bottom-bar: align(right)[
        #text(size: 8.8pt)[Výsledek (zlomek v zákl. tvaru): #ans-line(3.4cm)]
      ],
    ),
  ),
)

#v(5pt)

// --- ÚLOHA 4: Jeden postupový box (rovnice) ---
#grid(
  columns: (7.5mm, 1fr),
  align: top,
  outer-num("4"),
  work-grid-box(
    height: 61mm,
    tag: [Uveďte postup řešení.],
    bottom-bar: grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 8.2pt, fill: luma(85))[_(zkoušku nezapisujte)_], text(size: 9.2pt)[*$x =$* #ans-line(3.4cm)],
    ),
  ),
)

// ============================================================================
// STRANA 2: ÚLOHY 5–6 + UZAVŘENÉ ÚLOHY 7–11 + BODOVACÍ TABULKA
// ============================================================================
#pagebreak()

// --- ÚLOHA 5 ---
#grid(
  columns: (7.5mm, 1fr),
  align: top,
  outer-num("5"),
  grid(
    columns: (1fr, 1fr),
    short-box(
      height: 31mm,
      tag: [*5.1*],
      content: [#ans-line(3.8cm) #text(size: 9pt)[modelů]],
    ),
    short-box(
      height: 31mm,
      tag: [*5.2*],
      content: [#ans-line(3.8cm) #text(size: 9pt)[modelů]],
      stroke-left: none,
    ),
  ),
)

#v(8pt)

// --- ÚLOHA 6 ---
#grid(
  columns: (7.5mm, 1fr),
  align: top,
  outer-num("6"),
  grid(
    columns: (1fr, 1fr),
    short-box(
      height: 31mm,
      tag: [*6.1*],
      content: [#ans-line(3.8cm) #text(size: 9pt)[cm]],
    ),
    short-box(
      height: 31mm,
      tag: [*6.2*],
      content: [#ans-line(3.8cm) #text(size: 9pt)[cm#super[2]]],
      stroke-left: none,
    ),
  ),
)

#v(14pt)

// --- ODDĚLOVACÍ PRVEK + LEGENDA PRO UZAVŘENÉ ÚLOHY ---
#line(length: 100%, stroke: 0.75pt + black)
#v(-2pt)
#grid(
  columns: (1fr, auto),
  align: horizon,
  text(size: 9.2pt, weight: "bold")[Uzavřené úlohy (správnou odpověď křížkujte)],
  text(size: 8.3pt, fill: luma(50))[
    #icon-x(size: 8.5pt) #h(2pt) správná volba #h(10pt) #icon-fill(size: 8.5pt) #h(2pt) oprava (začernění)
  ],
)
#v(6pt)

// --- ŠEDÝ KŘÍŽKOVACÍ BLOK (ÚLOHY 7–11) ---
#rect(
  width: 100%,
  fill: luma(218),
  stroke: 0.6pt + luma(150),
  inset: (x: 11mm, y: 9mm),
  radius: 0pt,
  {
    let col-gap = 3.5mm
    let row-gap = 3.5mm

    grid(
      columns: (auto, 1fr, auto),
      align: top,

      // === LEVÝ SLOUPEC ŠEDÉHO BLOKU: ÚLOHA 7 + ÚLOHY 8–10 ===
      stack(
        dir: ttb,
        // Úloha 7 (A / N)
        grid(
          columns: (11mm, 6mm, 6mm),
          column-gutter: (2mm, col-gap),
          row-gutter: row-gap,
          align: (left + horizon, center + horizon, center + horizon),
          text(size: 10.5pt, weight: "bold")[7], [*A*], [*N*],
          [*7.1*], bubble(), bubble(),
          [*7.2*], bubble(), bubble(),
          [*7.3*], bubble(), bubble(),
        ),

        v(11mm),

        // Úlohy 8–10 (sdílená hlavička A–E)
        grid(
          columns: (11mm, 6mm, 6mm, 6mm, 6mm, 6mm),
          column-gutter: (2mm, col-gap, col-gap, col-gap, col-gap),
          row-gutter: row-gap,
          align: (
            left + horizon,
            center + horizon,
            center + horizon,
            center + horizon,
            center + horizon,
            center + horizon,
          ),
          [], [*A*], [*B*], [*C*], [*D*], [*E*],
          text(size: 10pt, weight: "bold")[8], bubble(), bubble(), bubble(), bubble(), bubble(),
          text(size: 10pt, weight: "bold")[9], bubble(), bubble(), bubble(), bubble(), bubble(),
          text(size: 10pt, weight: "bold")[10], bubble(), bubble(), bubble(), bubble(), bubble(),
        ),
      ),

      // Prostřední volná mezera s jemnou dělicí linkou
      align(center)[
        #line(angle: 90deg, length: 68mm, stroke: 0.5pt + luma(175))
      ],

      // === PRAVÝ SLOUPEC ŠEDÉHO BLOKU: ÚLOHA 11 (A–F) ===
      grid(
        columns: (12mm, 6mm, 6mm, 6mm, 6mm, 6mm, 6mm),
        column-gutter: (2mm, col-gap, col-gap, col-gap, col-gap, col-gap),
        row-gutter: row-gap,
        align: (
          left + horizon,
          center + horizon,
          center + horizon,
          center + horizon,
          center + horizon,
          center + horizon,
          center + horizon,
        ),
        text(size: 10.5pt, weight: "bold")[11], [*A*], [*B*], [*C*], [*D*], [*E*], [*F*],
        [*11.1*], bubble(), bubble(), bubble(), bubble(), bubble(), bubble(),
        [*11.2*], bubble(), bubble(), bubble(), bubble(), bubble(), bubble(),
        [*11.3*], bubble(), bubble(), bubble(), bubble(), bubble(), bubble(),
      ),
    )
  },
)

// --- BODOVACÍ TABULKA PRO UČITELE (dole nad zápatím) ---
#v(1fr)
#text(size: 8.2pt, weight: "bold", fill: luma(70))[HODNOCENÍ TESTU)]
#v(3pt)
#table(
  columns: (2.1cm, ..((1fr,) * 11), 1.55cm),
  align: center + horizon,
  stroke: 0.6pt + luma(90),
  inset: (x: 3pt, y: 5pt),
  fill: (col, row) => if row == 0 { luma(236) } else if col == 12 { luma(246) } else { white },
  table.header(
    [*Úloha*], [*1*], [*2*],
    [*3*], [*4*], [*5*],
    [*6*], [*7*], [*8*],
    [*9*], [*10*], [*11*],
    [*Celkem*],
  ),
  [*Max.*], [1], [2],
  [4], [2], [3],
  [3], [4], [2],
  [2], [2], [6],
  [*31*], [*Získáno*], [],
  [], [], [],
  [], [], [],
  [], [], [],
  [], [],
)
#v(4pt)
