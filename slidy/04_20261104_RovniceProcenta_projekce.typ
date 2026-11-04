#import "board_template.typ": *

#show: board-slides.with(
  font-size: 20pt,
)

// Čistý rámeček pro úlohy
#let task-box(title, body) = {
  rect(
    fill: luma(250),
    stroke: 1pt + luma(215),
    inset: 11pt,
    radius: 6pt,
    width: 100%,
    [
      #if title != none [
        #text(weight: "bold", fill: aqua.darken(60%), size: 0.95em)[#title]
        #v(4pt)
      ]
      #body
    ]
  )
}

// ======================================================================
// 1. QR KÓD (Odkaz na materiály)
// ======================================================================

== Odkaz na materiály

#align(center + horizon)[
  #import "@preview/cades:0.3.1": qr-code
  #qr-code("https://spelifil.notion.site/P-prava-na-JPZ-z-matematiky-1baa03ca34f64827ba03a9cb783771a2", width: 9.5cm)
]

// ======================================================================
// 2. ÚVOD: DVĚ PASTI U ROVNIC
// ======================================================================

== Dvě pasti u rovnic

#[
  #set text(size: 20pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    [
      #task-box("1. Celé číslo u zlomku")[
        #v(0.3em)
        $ x/3 + 2 = 5 $
        #v(0.3em)
      ]
    ],
    [
      #task-box("2. Mínus před zlomkem")[
        #v(0.3em)
        $ - (2x - 5)/3 $
        #v(0.3em)
      ]
    ]
  )

  #pause

  #v(0.8em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    align(center)[
      $ x/3 + 2 = 5 quad | dot 3 $
      #v(0.4em)
      $ x + bold(6) = bold(15) $
    ],
    align(center)[
      $ - (2x - 5) = -2x bold(+ 5) $
    ]
  )
]

// ======================================================================
// 3. BLOK 1: ČISTÉ ROVNICE – ZADÁNÍ
// ======================================================================

== Blok 1: Rovnice

#[
  #set text(size: 18pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    [
      #task-box("Rovnice A")[
        $ 3(2x - 4) - 2(x - 1) = 6 $
      ]
      #v(10pt)
      #task-box("Rovnice C")[
        $ (3x + 1)/2 - (2x - 5)/3 = 8 $
      ]
    ],
    [
      #task-box("Rovnice B")[
        $ x/3 + 2 = x/2 - 1 $
      ]
      #v(10pt)
      #task-box("Rovnice D")[
        $ 0","4(x - 5) = x - (x + 2)/2 $
      ]
    ]
  )
]

// ======================================================================
// 4. BLOK 1: VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#[
  #set text(size: 21pt)
  #set par(leading: 1.2em)

  #v(0.6em)
  #grid(
    columns: (1fr, 1fr),
    gutter: (24pt, 22pt),
    [
      *Rovnice A:* \
      #v(0.3em)
      $bold(x = 4)$
    ],
    [
      *Rovnice B:* \
      #v(0.3em)
      $bold(x = 18)$
    ],
    [
      *Rovnice C:* \
      #v(0.3em)
      $bold(x = 7)$
    ],
    [
      *Rovnice D:* \
      #v(0.3em)
      $bold(x = -10)$
    ]
  )
]

// ======================================================================
// 5. BLOK 2: VYJÁDŘETE V ZÁVISLOSTI NA X – ZADÁNÍ
// ======================================================================

== Blok 2

#[
  #set text(size: 13.8pt)
  #set par(leading: 0.68em)
  #set list(spacing: 0.6em)

  #grid(
    columns: (1fr, 0.96fr, 1.04fr),
    gutter: 11pt,
    [
      #task-box("Úloha 1: Výtvarné potřeby")[
        Učitelka koupila do výtvarné výchovy celkem 23 kusů pomůcek, skicáky a sady vodovek. Jeden skicák stál 36~Kč a jedna sada vodovek stála 45~Kč. Za celý nákup zaplatila 936~Kč. Počet koupených skicáků označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete počet koupených sad vodovek.
        - *b)* V závislosti na $x$ vyjádřete, kolik korun stály všechny sady vodovek dohromady.
        - *c)* Sestavte rovnici a vypočítejte, kolik skicáků učitelka koupila.
      ]
    ],
    [
      #task-box("Úloha 2: Pozemek")[
        Pozemek tvaru obdélníku má obvod 84~metrů. Jeho delší strana je o 6~metrů kratší než trojnásobek kratší strany. Délku kratší strany pozemku v metrech označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete délku delší strany pozemku.
        - *b)* V závislosti na $x$ vyjádřete obvod tohoto pozemku a výraz zjednodušte.
        - *c)* Vypočítejte délku kratší i delší strany pozemku.
      ]
    ],
    [
      #task-box("Úloha 3: Soutěžní test")[
        Soutěžní test obsahoval celkem 25~otázek. Za každou správnou odpověď získal soutěžící 4~body, za každou špatnou odpověď se mu 2~body odečetly. Tomáš odpověděl na všechny otázky a získal celkem 52~bodů. Počet Tomášových *špatných* odpovědí označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete počet Tomášových správných odpovědí.
        - *b)* V závislosti na $x$ vyjádřete celkový počet bodů, které Tomáš získal, a výraz zjednodušte.
        - *c)* Kolik otázek zodpověděl Tomáš správně?
      ]
    ]
  )
]

// ======================================================================
// 6. BLOK 2: VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#[
  #set text(size: 17pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #v(0.3em)
  #grid(
    columns: (1.05fr, 0.95fr, 1fr),
    gutter: 16pt,
    [
      *Úloha 1 (Výtvarka):*
      - *a)* $bold(23 - x)$
      - *b)* $bold(45(23 - x))$ \
        #text(size: 0.85em)[_(nebo $1 thin 035 - 45x$)_]
      - *c)* $bold(11 "skicáků")$ \
        #text(size: 0.85em)[_(12 sad vodovek)_]
    ],
    [
      *Úloha 2 (Pozemek):*
      - *a)* $bold(3x - 6)$
      - *b)* $bold(8x - 12)$
      - *c)* kratší: $bold(12 "m")$ \
        delší: $bold(30 "m")$
    ],
    [
      *Úloha 3 (Test):*
      - *a)* $bold(25 - x)$
      - *b)* $bold(100 - 6x)$
      - *c)* $bold(17 "otázek")$ \
        #text(size: 0.85em)[_($x = 8$ špatných)_]
    ]
  )
]

// ======================================================================
// 7. MOST K PROCENTŮM – ÚVODNÍ IMPULS
// ======================================================================

== Procenta v rovnici

#[
  #set text(size: 20pt)
  #set par(leading: 1.2em)

  #v(0.4em)
  - $80 thin % "z" x quad arrow quad bold(0","8x)$

  #v(0.5em)
  - $"sleva o" 20 thin % quad arrow quad "zůstane" 80 thin % quad arrow quad bold(0","8x)$

  #v(0.5em)
  - $"zdražení o" 25 thin % quad arrow quad 125 thin % quad arrow quad bold(1","25x)$
]

// ======================================================================
// 8. BLOK 3: MOST K PROCENTŮM – ZADÁNÍ
// ======================================================================

== Blok 3

#[
  #set text(size: 13.2pt)
  #set par(leading: 0.65em)
  #set list(spacing: 0.55em)

  #grid(
    columns: (1.12fr, 0.98fr, 0.94fr),
    gutter: 11pt,
    [
      #task-box("Úloha 1: Dva e-shopy")[
        Martin si chtěl koupit bundu, která stála v obou e-shopech původně stejně. První e-shop bundu zlevnil o 20~% z původní ceny, ale účtoval si 90~Kč za dopravu. Druhý e-shop stejnou bundu zlevnil o 35~% z původní ceny, ale doprava u něj stála 270~Kč. Martin zjistil, že v obou e-shopech by včetně dopravy zaplatil stejně. Původní cenu bundy v korunách označte $x$.

        #v(4pt)
        - *a)* V závislosti na $x$ vyjádřete desetinným číslem celkovou cenu nákupu v 1.~e-shopu.
        - *b)* V závislosti na $x$ vyjádřete desetinným číslem celkovou cenu nákupu ve 2.~e-shopu.
        - *c)* Sestavte rovnici a vypočítejte původní cenu bundy.
      ]
    ],
    [
      #task-box("Úloha 2: Lyžařský kurz")[
        Do dvou devátých tříd (9.~A a 9.~B) chodí dohromady 50~žáků. Na lyžařský kurz jelo 80~% žáků z 9.~A a 70~% žáků z 9.~B, což bylo dohromady 38~žáků. Celkový počet žáků ve třídě 9.~A označte $x$.

        #v(4pt)
        - *a)* V závislosti na $x$ vyjádřete celkový počet žáků ve třídě 9.~B.
        - *b)* V závislosti na $x$ vyjádřete desetinným číslem počet žáků z 9.~B, kteří jeli na kurz.
        - *c)* Sestavte rovnici a vypočítejte, kolik žáků chodí do 9.~A.
      ]
    ],
    [
      #task-box("Úloha 3: Učebnice")[
        Knihkupectví nakoupilo učebnice a ke každé si přirazilo marži (zdražení) 25~% k nákupní ceně. Při prodeji pak škole poskytlo slevu 45~Kč na každou učebnici. Škola tak za 10 těchto učebnic zaplatila celkem 2~300~Kč. Nákupní cenu jedné učebnice v korunách označte $x$.

        #v(4pt)
        - *a)* V závislosti na $x$ vyjádřete cenu jedné učebnice pro školu.
        - *b)* Vypočítejte nákupní cenu jedné učebnice.
      ]
    ]
  )
]

// ======================================================================
// 9. BLOK 3: VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#[
  #set text(size: 17pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #v(0.3em)
  #grid(
    columns: (1fr, 1.05fr, 0.95fr),
    gutter: 16pt,
    [
      *Úloha 1 (E-shopy):*
      - *a)* $bold(0","8x + 90)$
      - *b)* $bold(0","65x + 270)$
      - *c)* $bold(1 thin 200 "Kč")$
    ],
    [
      *Úloha 2 (Lyžák):*
      - *a)* $bold(50 - x)$
      - *b)* $bold(0","7(50 - x))$ \
        #text(size: 0.85em)[_(nebo $35 - 0","7x$)_]
      - *c)* $bold(30 "žáků")$
    ],
    [
      *Úloha 3 (Učebnice):*
      - *a)* $bold(1","25x - 45)$
      - *b)* $bold(220 "Kč")$
    ]
  )
]

// ======================================================================
// 10. EXIT TICKET
// ======================================================================

== Exit Ticket

#[
  #set text(size: 17pt)

  #grid(
    columns: (1.15fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1. Zapiš pouze výraz se závorkou")[
        V peněžence je celkem 15~mincí v hodnotách 10~Kč a 20~Kč. Počet desetikorun označte $x$.

        _Vyjádřete v závislosti na $x$, kolik korun tvoří všechny dvacetikoruny dohromady._
      ]
    ],
    [
      #task-box("2. Vyřeš rovnici")[
        #v(0.4em)
        $ (x + 1)/2 - (x - 2)/3 = 2 $
        #v(0.4em)
      ]
    ]
  )

  #pause

  #v(0.9em)
  #grid(
    columns: (1.15fr, 1fr),
    gutter: 16pt,
    [
      *Správný výraz:* \
      #v(0.2em)
      $bold(20(15 - x))$
    ],
    [
      *Správné řešení:* \
      #v(0.2em)
      $bold(x = 5)$
    ]
  )
]
