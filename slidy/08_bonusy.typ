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
#show math.equation: set text(size: 1.06em)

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
  rows: (0.95fr, 0.98fr, 1.07fr),
  stroke: (_, y) => (
    bottom: if y < 2 { (paint: luma(140), thickness: 0.55pt, dash: "dashed") } else { none },
  ),

  // ====================================================================
  // STRIP 1: BONUS – BLOK 1
  // ====================================================================
  strip("Bonus – Blok 1 (Rovnice & složený zlomek)")[
    #grid(
      columns: (1.06fr, 0.94fr),
      gutter: 10pt,
      [
        #cermat-box[
          *1B.* #text(size: 7.8pt, fill: luma(90))[_(mínus před závorkou + překvapivý výsledek)_] \
          Řešte rovnici:
          #v(4pt)
          #align(center)[
            $ 5/6 - (x - 7/12) dot 3 = 1/3 x + 31/12 $
          ]
          #v(76pt)
          #align(right)[$x =$ #dot-line(1.6cm)]
        ]
      ],
      [
        #cermat-box[
          *2B.* #text(size: 7.8pt, fill: luma(90))[_(záporné výsledky ve složeném zlomku)_] \
          Vypočtěte a výsledek zapište zlomkem v základním tvaru:
          #v(4pt)
          #align(center)[
            $ display((0","4 - 3/4 dot 4/5) / (2/5 - 5/6)) = $
          ]
          #v(68pt)
          #align(right)[Výsledek: #dot-line(1.6cm)]
        ]
      ],
    )
  ],

  // ====================================================================
  // STRIP 2: BONUS – BLOK 2
  // ====================================================================
  strip("Bonus – Blok 2 (Co odešlo vs. Co ZBYLO)")[
    #grid(
      columns: (1fr, 1.05fr),
      gutter: 10pt,
      [
        #cermat-box[
          *1B.* #text(size: 7.8pt, fill: luma(90))[_(mix procent a zlomků)_] \
          Honza má $x$ kartiček, Marek o $20$ méně. Honza rozdal $3/5$ svých kartiček a Marek $35thin\%$ svých kartiček. Zapiš jedním zjednodušeným desetinným výrazem, kolik kartiček *oběma dohromady ZBYLO*.
          #v(64pt)
          #align(right)[Zbylo celkem: #dot-line(2.2cm)]
        ]
      ],
      [
        #cermat-box[
          *2B.* #text(size: 7.8pt, fill: luma(90))[_(těžší zbytek s rozdílem)_] \
          Ondřej má ve sbírce o $12$ odznaků více než Lukáš. Ondřej daroval $4/7$ svých odznaků a Lukáš daroval $1/4$ svých odznaků. Poté měl *Lukáš* doma o $9$ odznaků více než Ondřej. Určete, kolik odznaků měl původně Ondřej.
          #v(64pt)
          #align(right)[Ondřej měl původně: #dot-line(1.5cm) odznaků]
        ]
      ],
    )
  ],

  // ====================================================================
  // STRIP 3: BONUS – BLOK 3
  // ====================================================================
  strip("Bonus – Blok 3 (Rychlé body & Tři stánky – dvojče 11.3)")[
    #grid(
      columns: (0.76fr, 1.34fr),
      gutter: 10pt,
      [
        #cermat-box[
          *1B.* #text(size: 7.8pt, fill: luma(90))[_(zlomek ze zbytku)_] \
          První den se prodaly $3/7$ všech třešní. Druhý den se prodala *polovina zbytku* a na třetí den zbylo $36 thin "kg"$. Kolik kg třešní bylo původně?
          #v(110pt)
          #align(right)[Původně: #dot-line(1.5cm) kg]
        ]
      ],
      [
        #cermat-box[
          *2B. Tři stánky* #text(size: 7.8pt, fill: luma(90))[_(dvojče 11.3)_] \
          Na každém ze stánků A, B, C měli ráno stejnou zásobu meruněk ($x thin "kg"$). V poledne na stánku A zbylo $75thin\%$ jeho zásoby, na stánku B zbylo $55thin\%$ jeho zásoby a na stánku C zbylo $70 thin "kg"$ meruněk. Po poledni si stánky celkové zbývající množství meruněk mezi sebe rovnoměrně rozdělí. Na každém stánku tak budou k prodeji *tři pětiny* jeho původní zásoby.
          #v(4pt)
          *a)* Vyjádřete pomocí $x$, kolik kg meruněk je celkem na všech třech stáncích po rozdělení. #h(1fr) #box[#dot-line(1.6cm)]
          #v(6pt)
          *b)* Vypočítejte ranní zásobu meruněk na jednom stánku ($x$).
          #v(46pt)
          #align(right)[$x =$ #dot-line(1.6cm) kg]
        ]
      ],
    )
  ],
)
