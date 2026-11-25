#import "board_template.typ": *

#show: board-slides.with(
  font-size: 20pt,
)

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
// 3. BLOK 1: OBVOD OBDÉLNÍKU A ZLOMKY – ZADÁNÍ
// ======================================================================

== Blok 1: Obdélník a zlomky

#[
  #set text(size: 16pt)
  #set par(leading: 0.72em)
  #set list(spacing: 0.6em)

  #grid(
    columns: (1fr, 1.08fr),
    gutter: 16pt,
    [
      #task-box("1. Rovnice")[
        #v(0.2em)
        $ 2x + 2/3 x + 12 = 60 $
        #v(0.2em)
      ]
      #v(10pt)
      #task-box("2. Obvod obdélníku")[
        Obdélník má kratší stranu $x$ a delší stranu $x + 5$.

        #v(4pt)
        - *a)* Zapište součet jen těchto dvou sousedních stran.
        - *b)* Zapište obvod celého obdélníku a výraz co nejvíce zjednodušte.
      ]
    ],
    [
      #task-box("3. Slovní úloha: Zahrada")[
        Obdélníková zahrada má obvod 60~metrů. Šířka zahrady je o 6~metrů větší než třetina její délky. Délku zahrady v metrech označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete šířku zahrady.
        - *b)* V závislosti na $x$ vyjádřete obvod celé zahrady a výraz zjednodušte.
        - *c)* Vypočítejte délku i šířku zahrady.
      ]
    ]
  )
]

// ======================================================================
// 4. BLOK 1: VÝSLEDKY
// ======================================================================

== Blok 1: Výsledky

#[
  #set text(size: 17.5pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #v(0.3em)
  #grid(
    columns: (0.95fr, 1.05fr, 1.25fr),
    gutter: 16pt,
    [
      *Rovnice 1:* \
      #v(0.3em)
      $bold(x = 18)$

      #v(0.4em)
      #text(size: 0.85em)[
        $2x + 2/3 x = 48 quad | dot 3$ \
        #v(0.1em)
        $8x = 144$
      ]
    ],
    [
      *Obdélník 2:*
      - *a)* $bold(2x + 5)$ \
        #text(size: 0.85em)[_($x + x + 5$)_]
      - *b)* $bold(4x + 10)$ \
        #text(size: 0.85em)[_($2 dot (2x + 5)$)_]
    ],
    [
      *Zahrada 3:*
      - *a)* $bold(x/3 + 6)$ \
        #text(size: 0.85em)[_(nebo $1/3 x + 6$)_]
      - *b)* $bold(2x + 2/3 x + 12)$ \
        #text(size: 0.85em)[_(nebo $8/3 x + 12$)_]
      - *c)* délka: $bold(18 upright("m"))$ \
        šířka: $bold(12 upright("m"))$
    ]
  )
]

// ======================================================================
// 5. BLOK 2: MÍNUS PŘED ZLOMKEM A TROJÚHELNÍK – ZADÁNÍ
// ======================================================================

== Blok 2: Trojúhelník a úhly

#[
  #set text(size: 16pt)
  #set par(leading: 0.72em)
  #set list(spacing: 0.6em)

  #grid(
    columns: (1fr, 1.08fr),
    gutter: 16pt,
    [
      #task-box("1. Rovnice")[
        #v(0.2em)
        $ x - (2x - 10)/3 = 12 $
        #v(0.2em)
      ]
      #v(10pt)
      #task-box("2. Rovnoramenný trojúhelník")[
        Rovnoramenný trojúhelník má základnu délky $x$~cm. Jeho rameno je o 4~cm kratší než dvojnásobek základny.

        #v(4pt)
        - *a)* Zapište délku jednoho ramene.
        - *b)* Zapište obvod tohoto trojúhelníku a výraz zjednodušte.
      ]
    ],
    [
      #task-box("3. Slovní úloha: Úhly v trojúhelníku")[
        V trojúhelníku $A B C$ je vnitřní úhel $beta$ o $15 degree$ menší než polovina úhlu $alpha$. Třetí vnitřní úhel $gamma$ je o $25 degree$ větší než úhel $alpha$. Velikost úhlu $alpha$ ve stupních označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete velikost úhlu $beta$ a velikost úhlu $gamma$.
        - *b)* Sestavte rovnici a vypočítejte velikost všech tří vnitřních úhlů trojúhelníku.
      ]
    ]
  )
]

// ======================================================================
// 6. BLOK 2: VÝSLEDKY
// ======================================================================

== Blok 2: Výsledky

#[
  #set text(size: 17.5pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #v(0.3em)
  #grid(
    columns: (1fr, 1.05fr, 1.25fr),
    gutter: 16pt,
    [
      *Rovnice 1:* \
      #v(0.3em)
      $bold(x = 26)$

      #v(0.4em)
      #text(size: 0.85em)[
        $3x - (2x - 10) = 36$ \
        #v(0.1em)
        $x + 10 = 36$
      ]
    ],
    [
      *Trojúhelník 2:*
      - *a)* $bold(2x - 4)$
      - *b)* $bold(5x - 8)$ \
        #text(size: 0.85em)[_($x + 2(2x - 4)$)_]
    ],
    [
      *Úhly 3:*
      - *a)* $beta = bold(x/2 - 15)$ \
        $gamma = bold(x + 25)$
      - *b)* $alpha = bold(68 degree)$ \
        $beta = bold(19 degree)$ \
        $gamma = bold(93 degree)$ \
        #text(size: 0.8em)[_(součet $alpha + beta + gamma = 180 degree$)_]
    ]
  )
]

// ======================================================================
// 7. PŘECHOD K PROCENTŮM – ÚVODNÍ IMPULS
// ======================================================================

== Procenta a části celku

#[
  #set text(size: 20pt)
  #set par(leading: 1.2em)

  #v(0.4em)
  - $40 thin % "z celku" x quad arrow quad bold(0","4x)$

  #v(0.5em)
  - $"zvýšení o" 20 thin % quad arrow quad 120 thin % quad arrow quad bold(1","2x)$

  #v(0.5em)
  - $"zbytek do celku:" quad 100 thin % - 75 thin % = 25 thin % quad arrow quad bold(0","25x)$
]

// ======================================================================
// 8. BLOK 3: PROCENTA A ROVNICE – ZADÁNÍ
// ======================================================================

== Blok 3: Procenta a rovnice

#[
  #set text(size: 15.5pt)
  #set par(leading: 0.72em)
  #set list(spacing: 0.58em)

  #grid(
    columns: (1.08fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1. Rovnice")[
        #v(0.15em)
        $ x + 1","2x + 0","8x = 90 $
        #v(0.15em)
      ]
      #v(9pt)
      #task-box("2. Úloha A: Finanční odměna")[
        Tři sourozenci si rozdělili finanční odměnu. Nejstarší dostal 40~% z celkové odměny, prostřední dostal 0,35 celkové odměny a nejmladší dostal zbylých 350~Kč. Celkovou odměnu v korunách označte $x$.

        #v(4pt)
        - *a)* V závislosti na $x$ vyjádřete desetinným číslem nebo zlomkem, kolik korun dohromady dostali dva starší sourozenci.
        - *b)* Sestavte rovnici a vypočítejte celkovou odměnu $x$.
      ]
    ],
    [
      #task-box("3. Úloha B: Součástky")[
        Dílna vyráběla součástky v říjnu a v listopadu. V listopadu zvýšila výrobu o 20~% oproti říjnu. Za oba měsíce dohromady vyrobila dílna 660~součástek. Počet součástek vyrobených v říjnu označte $x$.

        #v(5pt)
        - *a)* V závislosti na $x$ vyjádřete jedním desetinným výrazem nebo zlomkem počet součástek vyrobených v listopadu.
        - *b)* Vypočítejte, o kolik součástek více vyrobila dílna v listopadu než v říjnu.
      ]
    ]
  )
]

// ======================================================================
// 9. BLOK 3: VÝSLEDKY
// ======================================================================

== Blok 3: Výsledky

#[
  #set text(size: 17.5pt)
  #set par(leading: 0.95em)
  #set list(spacing: 0.75em)

  #v(0.3em)
  #grid(
    columns: (1fr, 1.15fr, 1.1fr),
    gutter: 16pt,
    [
      *Rovnice 1:* \
      #v(0.3em)
      $bold(x = 30)$

      #v(0.4em)
      #text(size: 0.85em)[
        $3x = 90$ \
        _($1","0x + 1","2x + 0","8x$)_
      ]
    ],
    [
      *Úloha A (Odměna):*
      - *a)* $bold(0","75x)$ \
        #text(size: 0.85em)[_($0","4x + 0","35x$)_]
      - *b)* $bold(1 thin 400 "Kč")$ \
        #text(size: 0.85em)[_($0","25x = 350$)_]
    ],
    [
      *Úloha B (Součástky):*
      - *a)* $bold(1","2x)$
      - *b)* *o 60 součástek* \
        #v(2pt)
        #text(size: 0.85em)[
          říjen: 300 ks \
          listopad: 360 ks \
          rozdíl: $360 - 300$
        ]
    ]
  )
]

// ======================================================================
// 10. ZÁVĚR
// ======================================================================

== Závěr

#[
  #set text(size: 17pt)

  #grid(
    columns: (1.15fr, 1fr),
    gutter: 16pt,
    [
      #task-box("1. Geometrický výraz")[
        Rovnostranný trojúhelník má stranu délky #box[$(2x - 3)$~cm].

        #v(4pt)
        _Zapište a co nejvíce zjednodušte výraz pro obvod tohoto trojúhelníku._
      ]
    ],
    [
      #task-box("2. Vyřeš rovnici")[
        #v(0.4em)
        $ (x + 4)/3 - 2 = 3 $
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
      $bold(3(2x - 3) = 6x - 9)$
    ],
    [
      *Správné řešení:* \
      #v(0.2em)
      $bold(x = 11)$
    ]
  )
]
