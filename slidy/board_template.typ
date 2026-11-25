#import "@preview/touying:0.8.0": *
#import themes.simple: *

// Re-exportujeme základní funkce touying, aby je nebylo nutné importovat zvlášť
#let pause = pause
#let slide = slide

/// Hlavní šablona pro prezentace na tabuli
#let board-slides(
  aspect-ratio: "16-9",
  footer: none,
  font-size: 21pt,
  math-size: 1.25em,
  leading: 1.15em,
  enum-spacing: 1.2em,
  primary-color: aqua.darken(50%),
  ..args,
  body,
) = {
  show: simple-theme.with(
    aspect-ratio: aspect-ratio,
    footer: footer,
    primary: primary-color,
    // Zobrazit nadpis pouze pokud není prázdný (aby slide bez názvu nezabíral vertikální místo)
    subslide-preamble: self => {
      let h = self.headings.find(h => h.depth == 2)
      if h != none and h.body != [] and h.body != [ ] {
        block(below: 1.2em, text(1.2em, weight: "bold", h.body))
      }
    },
    ..args,
  )

  // Typografická pravidla pro skvělou čitelnost z dálky
  set text(size: font-size)
  set par(leading: leading)
  set enum(spacing: enum-spacing)
  set list(spacing: enum-spacing)

  // Zvýraznění a zvětšení matematiky/zlomků
  show math.equation: set text(size: math-size)

  body
}

/// Rámeček pro slovní úlohu oddělující zadání od samotných otázek
/// Použití:
///   #task[Příběh/kontext][Otázky pod rámečkem]
/// nebo jen:
///   #task[Zadání i otázka v jednom rámečku]
#let task(body, ..args) = {
  let questions = args.pos().at(0, default: none)
  rect(
    fill: none,
    stroke: 1pt + luma(205),
    inset: 16pt,
    radius: 6pt,
    width: 100%,
    body,
  )
  if questions != none {
    v(1.1em)
    questions
  }
}

/// Čistý rámeček s volitelným nadpisem pro mřížky úloh (bez podbarvení)
#let task-box(title, body, inset: 11pt) = {
  rect(
    fill: none,
    stroke: 1pt + luma(205),
    inset: inset,
    radius: 6pt,
    width: 100%,
    [
      #if title != none [
        #text(weight: "bold", fill: aqua.darken(60%), size: 0.95em)[#title]
        #v(4pt)
      ]
      #body
    ],
  )
}

/// Zkratka pro dvou-sloupcové rozcvičky: vlevo zadání, vpravo po kliknutí (#pause) řešení
#let drill(zadani, reseni, columns: (1.2fr, 1fr)) = slide(composer: columns)[
  #zadani
][
  #pause
  #reseni
]
