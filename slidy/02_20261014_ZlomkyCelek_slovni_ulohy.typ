#import "board_template.typ": *

#show: board-slides

// ======================================================================
// 1. BLOK: BLESKOVÁ CÍLENÁ ROZCVIČKA (8 minut)
// ======================================================================

#drill()[
  *Procvičování*
  + Vyjádři zlomkem v základním tvaru: Jaká část vody v sudu zůstane, když odčerpáme $40 %$?
  + Ze zbylých $3/5$ koláče snědl Petr $1/3$ z toho, co zbylo. Jaká část původního koláče na plechu ještě zbyla?
  + Po utracení $5/8$ kapesného mi zbylo $150$ Kč. Kolik bylo celé kapesné?
][
  *Výsledky:*
  + Zůstane $60 % = 60/100 = bold(3/5)$
  + $2/3 dot 3/5 = bold(2/5)$
  + $150 / 3 dot 8 = bold(400 "Kč")$ \
    $(150 : 3/8 = 400 "Kč")$
]


// ======================================================================
// 2. BLOK: SOUBOJ KONCEPTŮ – „ZE ZBYTKU“ VS. „Z CELKU“ (22 minut)
// ======================================================================

== Odkaz na prezentace

#import "@preview/cades:0.3.1": qr-code

#qr-code("https://spelifil.notion.site/P-prava-na-JPZ-z-matematiky-1baa03ca34f64827ba03a9cb783771a2", width: 10cm)


== Úloha 1: Tomášovy úspory

#task[
  Tomáš měl našetřenou určitou částku. První den utratil $1/3$ všech svých úspor. Druhý den utratil $1/4$ ze zbytku peněz. Po těchto dvou dnech mu v pokladničce zbylo rovných $600$ Kč.
][
  _Kolik korun měl Tomáš našetřeno původně?_

  #pause
  #v(0.6em)
  $1 200 "Kč"$
]

== Úloha 2: Zahradník

#task[
  Zahradník sázel stromky. V pátek zasadil $2/5$ všech stromků. V sobotu zasadil $1/3$ ze zbývajících stromků a na neděli mu zbylo posledních $24$ stromků.
][
  _Kolik stromků měl zahradník původně?_

  #pause
  #v(0.6em)
  *Výsledek:* $bold(60 "stromků")$
]

== Úloha 3: Klára a kniha

#task[
  Klára četla knihu. V pondělí přečetla $1/4$ knihy. V úterý přečetla $1/3$ knihy. Do konce jí zbývá ještě $50$ stran.
][
  _Kolik stran má celá kniha?_

  #pause
  #v(0.6em)
  $120 "stran"$
]

== Úloha 4: Nádrž s vodou

#task[
  Z nádrže plné vody bylo dopoledne odčerpáno $40 %$ jejího objemu. Odpoledne byly odčerpány $2/3$ ze zbytku vody v nádrži. Poté v nádrži zůstalo přesně $120$ litrů vody.
][
  - _Jaká část z původního objemu nádrže zbyla po dopoledním i odpoledním čerpání?_ (Vyjádřete zlomkem v základním tvaru.)
  - _Kolik litrů vody bylo v nádrži původně?_

  #pause
  #v(0.6em)
  1. $1/5$
  2. $600 "litrů"$
]

== Úloha 5: Třídenní túra

#task[
  Turista šel třídenní túru. První den ušel $1/3$ celé trasy. Druhý den ušel polovinu ze zbytku trasy. Třetí den ušel $3/4$ z nového zbytku a do cíle mu chyběly poslední $3$ km.
][
  _Kolik kilometrů měřila celá túra?_

  #pause
  #v(0.6em)
  *Výsledek:* $bold(36 "km")$
]


// ======================================================================
// 3. BLOK: DVA VELKÉ CHYTÁKY – ROZDÍL ČÁSTÍ A „NEŽ...“ (20 minut)
// ======================================================================

#speaker-note()[Tady začina blok tři. Rozdil]

== Úloha 6: Sportovní klub

#task[
  Ve sportovním klubu hraje $3/8$ všech členů florbal a $1/4$ všech členů volejbal. Florbalistů je o $15$ více než volejbalistů. Žádný člen nehraje oba tyto sporty současně.
][
  - _Jaká část ze všech členů klubu se nevěnuje ani jednomu z těchto dvou sportů?_ (Zapište zlomkem v základním tvaru.)
  - _Kolik členů má sportovní klub celkem?_

  #pause
  #v(0.6em)
  *Výsledky:* 1. $bold(3/8)$, 2. $bold(120 "členů")$
]

== Úloha 7: Dva sudy

#task[
  Větší sud má o třetinu větší objem než menší sud. Objem většího sudu je $360$ litrů.
][
  _Vypočtěte v litrech objem menšího sudu._

  #pause
  #v(0.6em)
  *Výsledek:* $bold(270 "litrů")$
]

== Úloha 8: Zlevněná bunda

#task[
  Zlevněná bunda stojí $1 200$ Kč, což je o pětinu méně, než byla její původní cena.
][
  _Kolik korun stála bunda původně?_

  #pause
  #v(0.6em)
  *Výsledek:* $bold(1 500 "Kč")$
]


== Úloha 9: Sad

#task()[
  V sadu sklízeli v pondělí a úterý jablka a hrušky.

  V pondělí sklidili o třetinu méně jablek než hrušek. Hrušek sklidili $180$ Kg.

  V úterý sklidili jablek a hrušek dohromady $210$ Kg. Hrušek přitom bylo o třetinu méně než jablek.
][
  + Kolik kilogramů jablek sklidili v pondělí?
  + Kolik kilogramů jablek sklidili v úterý?
]

// ======================================================================
// 4. BLOK: ZPĚTNÝ CHOD A EXIT TICKET (10 minut)
// ======================================================================

== Úloha 10: Odměna za brigádu

#task[
  Tři kamarádi – Adam, Bára a Cyril – si dělili odměnu za brigádu.

  Adam si vzal $1/3$ z celé částky a k tomu navíc $100$ Kč.

  Bára si vzala $1/2$ ze zbytku peněz a k tomu navíc $50$ Kč.

  Na Cyrila zbylo posledních $250$ Kč.
][
  _Kolik korun činila celková odměna za brigádu?_

  #pause
  #v(0.6em)
  *Výsledek:* $bold(1 050 "Kč")$
]

// == Exit Ticket

// #task[
//   Honza jel na kole. První hodinu ujel $2/5$ celé trasy. Druhou hodinu ujel $1/3$ ze zbytku trasy a do cíle mu zbývalo ještě $12$ km.
// ][
//   _Kolik kilometrů měřila celá trasa?_

//   #pause
//   #v(0.6em)
//   *Výsledek:* $bold(30 "km")$
// ]