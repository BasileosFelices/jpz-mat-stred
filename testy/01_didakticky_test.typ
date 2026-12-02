// ============================================================================
// DIDAKTICKÝ TEST 1 – MATEMATIKA (Tréninkový test ve stylu CERMAT JPZ)
// Časový limit: 45 minut | Maximální počet bodů: 31
// ============================================================================

#set page(
  paper: "a4",
  margin: (top: 13.5mm, bottom: 14.5mm, left: 15mm, right: 15mm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(90))
      grid(
        columns: (1fr, 1fr),
        [Didaktický test 1 – Matematika],
        align(right)[Časový limit: 45 minut | Max. 31 bodů],
      )
      v(-4pt)
      line(length: 100%, stroke: 0.4pt + luma(160))
    }
  },
  footer: context {
    set text(size: 8.5pt, fill: luma(80))
    line(length: 100%, stroke: 0.4pt + luma(160))
    v(-4pt)
    grid(
      columns: (1fr, auto, 1fr),
      [Tréninkový didaktický test (JPZ)],
      align(center)[*– #counter(page).display("1") –*],
      align(right)[Strana #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Arial", "Helvetica"),
  size: 9.8pt,
  lang: "cs",
  fill: black,
)

#set par(
  leading: 0.52em,
  spacing: 0.72em,
  justify: false,
)

#show math.equation: set text(
  font: ("STIX Two Math", "New Computer Modern Math"),
  size: 1.06em,
)

// ============================================================================
// POMOCNÉ KOMPONENTY VE STYLU CERMAT
// ============================================================================

// Hlavička úlohy: číslo v černém štítku vlevo, linka, bodové hodnocení vpravo
#let task-header(num, points) = {
  v(2pt)
  grid(
    columns: (auto, 1fr, auto),
    align: bottom,
    gutter: 6pt,
    box(
      fill: black,
      inset: (x: 6pt, y: 2.2pt),
      text(fill: white, weight: "bold", size: 9.2pt)[#num],
    ),
    line(length: 100%, stroke: 0.75pt + black),
    text(size: 8.5pt, weight: "bold", fill: luma(50))[#points],
  )
  v(4pt)
}

// Výchozí text / obrázek / tabulka – typický CERMAT ostrý rámeček
#let source-box(title, body, inset-y: 7.5pt) = {
  rect(
    width: 100%,
    stroke: 0.8pt + black,
    fill: luma(250),
    inset: (x: 10pt, y: inset-y),
    radius: 0pt,
    [
      #text(size: 8.5pt, weight: "bold", tracking: 0.04em)[#title]
      #v(4pt)
      #body
    ],
  )
  v(5pt)
}

// Pokynový pruh
#let instruction-banner(body) = {
  rect(
    width: 100%,
    fill: luma(238),
    stroke: (left: 2.5pt + black, rest: 0.5pt + luma(170)),
    inset: (x: 9pt, y: 4.5pt),
    radius: 0pt,
    text(size: 9pt)[#body],
  )
  v(4pt)
}

// Podúloha (textová – zarovnaná na horní okraj)
#let subtask(label, body, gap: 5pt) = {
  grid(
    columns: (26pt, 1fr),
    column-gutter: 4pt,
    align: (top + left, top + left),
    [*#label*],
    body,
  )
  v(gap)
}

// Podúloha (výpočetní – číslo vertikálně na střed výrazu, výraz vlevo v display režimu)
#let math-subtask(label, expr, gap: 6pt) = {
  grid(
    columns: (28pt, 1fr),
    column-gutter: 6pt,
    align: (horizon + left, horizon + left),
    [*#label*],
    expr,
  )
  v(gap)
}

// Možnosti A–E / A–F (kompaktní řádkování bez zbytečných mezer)
#let choices(items, cols: 1) = {
  if cols == 1 {
    grid(
      columns: (20pt, 1fr),
      column-gutter: 2pt,
      row-gutter: 4.5pt,
      ..items.map(((letter, content)) => ([*#letter)*], content)).flatten(),
    )
  } else {
    grid(
      columns: (1fr,) * cols,
      row-gutter: 4.5pt,
      column-gutter: 12pt,
      ..items.map(((letter, content)) => grid(
        columns: (18pt, 1fr),
        column-gutter: 2pt,
        [*#letter)*],
        content,
      )),
    )
  }
}

// Zaškrtávací čtvereček pro A / N (styl CERMAT)
#let check-sq() = box(rect(width: 11pt, height: 11pt, stroke: 0.75pt + black, fill: white))

// Pomocná funkce pro vykreslení oblouku (úhlu) pomocí curve
#let angle-arc(cx, cy, r, start-deg, end-deg, stroke: 0.8pt + black, fill: none) = {
  let steps = calc.max(16, int(calc.abs(end-deg - start-deg) / 3))
  let pts = ()
  for i in range(steps + 1) {
    let a = (start-deg + (end-deg - start-deg) * i / steps) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  if fill != none {
    let poly-pts = ((cx, cy),) + pts
    place(top + left, polygon(fill: fill, stroke: none, ..poly-pts))
  }
  place(
    top + left,
    curve(
      stroke: stroke,
      curve.move(pts.first()),
      ..pts.slice(1).map(p => curve.line(p)),
    ),
  )
}

// Pomocná funkce pro umístění popisku přesně na střed souřadnice (x, y)
#let label-at(x, y, body, w: 18pt, h: 14pt) = {
  place(
    top + left,
    dx: x - w / 2,
    dy: y - h / 2,
    box(width: w, height: h, align(center + horizon, body)),
  )
}

// ============================================================================
// GRAFIKA 1: ÚLOHA 6 – Kružnice k, vodorovný vepsaný čtverec ABCD a kosočtverec AECF
// ============================================================================
#let fig-uloha-6() = {
  let W = 7.6cm
  let H = 6.9cm
  let cx = W / 2
  let cy = H / 2
  let R = 3.05cm // velký, přehledný poloměr (odpovídá 12 cm)
  let h = R / calc.sqrt(2) // polovina strany čtverce

  // Klasická vodorovná orientace proti směru hodinových ručiček:
  // A vlevo dole, B vpravo dole, C vpravo nahoře, D vlevo nahoře
  let A = (cx - h, cy + h)
  let B = (cx + h, cy + h)
  let C = (cx + h, cy - h)
  let D = (cx - h, cy - h)

  // F leží na úhlopříčce BD ve vzdálenosti 7/12 * R od D => 5/12 * R od středu směrem k D
  let f-frac = 5.0 / 12.0
  let F = (cx - f-frac * h, cy - f-frac * h)
  let E = (cx + f-frac * h, cy + f-frac * h)

  box(width: W, height: H, {
    // 1. Kružnice k (bílé pozadí)
    place(
      top + left,
      dx: cx - R,
      dy: cy - R,
      circle(radius: R, fill: white, stroke: 0.9pt + black),
    )

    // 2. Čtyři šedé trojúhelníky (ADF, CDF, ABE, CBE)
    let shade = luma(208)
    place(top + left, polygon(fill: shade, stroke: none, A, D, F))
    place(top + left, polygon(fill: shade, stroke: none, C, D, F))
    place(top + left, polygon(fill: shade, stroke: none, A, B, E))
    place(top + left, polygon(fill: shade, stroke: none, C, B, E))

    // 3. Kosočtverec AECF – bílý s plným obrysem
    place(top + left, polygon(fill: white, stroke: 0.95pt + black, A, E, C, F))

    // 4. Obrys čtverce ABCD
    place(top + left, polygon(fill: none, stroke: 0.95pt + black, A, B, C, D))

    // 5. Úhlopříčka BD (tenká plná čára, přesně jako na předloze)
    place(
      top + left,
      line(start: D, end: B, stroke: 0.75pt + black),
    )

    // 6. Popisky vrcholů A, B, C, D (mírně vně kružnice ve směru od středu)
    let ext = 0.28cm
    label-at(A.at(0) - ext, A.at(1) + ext, [$A$])
    label-at(B.at(0) + ext, B.at(1) + ext, [$B$])
    label-at(C.at(0) + ext, C.at(1) - ext, [$C$])
    label-at(D.at(0) - ext, D.at(1) - ext, [$D$])

    // Popisky F a E uvnitř bílého kosočtverce u vrcholů (bez křížení čar)
    label-at(F.at(0) + 0.34cm, F.at(1) + 0.04cm, [$F$])
    label-at(E.at(0) - 0.34cm, E.at(1) - 0.04cm, [$E$])

    // Popisek kružnice k u levého obvodu
    let ka = 162deg
    label-at(cx + (R + 0.28cm) * calc.cos(ka), cy + (R + 0.28cm) * calc.sin(ka), [$k$])
  })
}

// ============================================================================
// GRAFIKA 2: ÚLOHA 7 – Pravidelný pětiúhelník se středem S a úhly α, β, γ
// ============================================================================
#let fig-uloha-7() = {
  let W = 7.4cm
  let H = 6.2cm
  let cx = W / 2
  let cy = H / 2 + 0.20cm
  let R = 2.85cm

  // Vrcholy pravidelného pětiúhelníku (horní vrchol přesně nahoře: -90°)
  let v(idx) = {
    let ang = (-90 + idx * 72) * 1deg
    (cx + R * calc.cos(ang), cy + R * calc.sin(ang))
  }
  let V0 = v(0)
  let V1 = v(1)
  let V2 = v(2)
  let V3 = v(3)
  let V4 = v(4)
  let S = (cx, cy)

  box(width: W, height: H, {
    // 1. Obloučky úhlů (pod hlavními čarami, jemně tónované)
    angle-arc(V2.at(0), V2.at(1), 0.76cm, 180, 234, stroke: 0.85pt + black, fill: luma(228))
    angle-arc(V3.at(0), V3.at(1), 1.52cm, -72, -54, stroke: 0.85pt + black, fill: luma(228))
    angle-arc(S.at(0), S.at(1), 0.68cm, -90, 54, stroke: 0.85pt + black, fill: luma(228))

    // 2. Obrys pravidelného pětiúhelníku
    place(top + left, polygon(fill: none, stroke: 1.05pt + black, V0, V1, V2, V3, V4))

    // 3. Tři úsečky ze středu S
    place(top + left, line(start: S, end: V0, stroke: 0.9pt + black))
    place(top + left, line(start: S, end: V3, stroke: 0.9pt + black))
    place(top + left, line(start: S, end: V2, stroke: 0.9pt + black))

    // 4. Úhlopříčka z levého dolního vrcholu k hornímu vrcholu
    place(top + left, line(start: V3, end: V0, stroke: 0.9pt + black))

    // 5. Střed S
    place(top + left, dx: S.at(0) - 2pt, dy: S.at(1) - 2pt, circle(radius: 2pt, fill: black))
    label-at(S.at(0) - 0.34cm, S.at(1) - 0.08cm, [$S$])

    // 6. Popisky úhlů α, β, γ
    let a-ang = 207deg
    label-at(V2.at(0) + 0.48cm * calc.cos(a-ang), V2.at(1) + 0.48cm * calc.sin(a-ang), [$alpha$])

    let b-ang = -63deg
    label-at(V3.at(0) + 1.18cm * calc.cos(b-ang), V3.at(1) + 1.18cm * calc.sin(b-ang), [$beta$])

    let g-ang = -18deg
    label-at(S.at(0) + 0.40cm * calc.cos(g-ang), S.at(1) + 0.40cm * calc.sin(g-ang), [$gamma$])
  })
}

// ============================================================================
// GRAFIKA 3: ÚLOHA 9 – Řezání kartonu (dva způsoby čtyřmi rovnými řezy)
// ============================================================================
#let fig-uloha-9() = {
  let rw = 5.4cm
  let rh = 2.7cm
  let gap = 1.6cm
  let pad-y = 0.35cm
  let W = 2 * rw + gap
  let H = rh + 2 * pad-y
  let ext = 0.22cm

  box(width: W, height: H, {
    // --- LEVÝ OBDÉLNÍK: 4 svislé řezy => 5 stejných pruhů ---
    let lx = 0cm
    let ty = pad-y
    place(
      top + left,
      dx: lx,
      dy: ty,
      rect(width: rw, height: rh, fill: luma(236), stroke: 1.05pt + black),
    )
    for i in range(1, 5) {
      let x = lx + rw * (i / 5.0)
      place(
        top + left,
        line(
          start: (x, ty - ext),
          end: (x, ty + rh + ext),
          stroke: (paint: black, thickness: 0.9pt, dash: (4pt, 2.5pt)),
        ),
      )
    }

    // --- PRAVÝ OBDÉLNÍK: 3 svislé řezy + 1 vodorovný řez => 4 × 2 = 8 kartiček ---
    let rx = rw + gap
    place(
      top + left,
      dx: rx,
      dy: ty,
      rect(width: rw, height: rh, fill: luma(236), stroke: 1.05pt + black),
    )
    for i in range(1, 4) {
      let x = rx + rw * (i / 4.0)
      place(
        top + left,
        line(
          start: (x, ty - ext),
          end: (x, ty + rh + ext),
          stroke: (paint: black, thickness: 0.9pt, dash: (4pt, 2.5pt)),
        ),
      )
    }
    let my = ty + rh / 2
    place(
      top + left,
      line(
        start: (rx - ext, my),
        end: (rx + rw + ext, my),
        stroke: (paint: black, thickness: 0.9pt, dash: (4pt, 2.5pt)),
      ),
    )
  })
}

// ============================================================================
// GRAFIKA 4: ÚLOHA 10 – Stavba ze dvou krychlí a trojbokého hranolu (3D)
// ============================================================================
#let fig-uloha-10() = {
  let W = 5.8cm
  let H = 6.3cm

  let a = 1.92cm
  let v-h = 0.92cm
  let dx = a * 0.55 * calc.cos(38deg)
  let dy = -a * 0.55 * calc.sin(38deg)

  let ox = 1.30cm
  let oy = 5.55cm

  let p(x, y, z) = (
    ox + x * a + y * dx,
    oy - z * a + y * dy,
  )
  let p-roof(x, y, dz) = (
    ox + x * a + y * dx,
    oy - 2 * a - dz + y * dy,
  )

  box(width: W, height: H, {
    // 1. SPODNÍ KRYCHLE
    place(top + left, polygon(fill: white, stroke: 1.0pt + black, p(0, 0, 0), p(1, 0, 0), p(1, 0, 1), p(0, 0, 1)))
    place(top + left, polygon(fill: luma(215), stroke: 1.0pt + black, p(1, 0, 0), p(1, 1, 0), p(1, 1, 1), p(1, 0, 1)))

    // 2. HORNÍ KRYCHLE
    place(top + left, polygon(fill: white, stroke: 1.0pt + black, p(0, 0, 1), p(1, 0, 1), p(1, 0, 2), p(0, 0, 2)))
    place(top + left, polygon(fill: luma(215), stroke: 1.0pt + black, p(1, 0, 1), p(1, 1, 1), p(1, 1, 2), p(1, 0, 2)))

    // 3. TROJBOKÝ HRANOL ("sedlová střecha")
    let apex-f = p-roof(0.5, 0, v-h)
    let apex-b = p-roof(0.5, 1, v-h)
    let top-fl = p(0, 0, 2)
    let top-fr = p(1, 0, 2)
    let top-br = p(1, 1, 2)

    place(top + left, polygon(fill: luma(232), stroke: 1.0pt + black, top-fr, top-br, apex-b, apex-f))
    place(top + left, polygon(fill: white, stroke: 1.0pt + black, top-fl, top-fr, apex-f))

    // 4. VÝŠKA v NA PŘEDNÍ TROJÚHELNÍKOVÉ PODSTAVĚ (čárkovaně + pravý úhel)
    let foot = p(0.5, 0, 2)
    place(
      top + left,
      line(start: apex-f, end: foot, stroke: (paint: black, thickness: 0.85pt, dash: (3pt, 2pt))),
    )
    let sq = 0.23cm
    place(
      top + left,
      curve(
        stroke: 0.7pt + black,
        curve.move((foot.at(0), foot.at(1) - sq)),
        curve.line((foot.at(0) + sq, foot.at(1) - sq)),
        curve.line((foot.at(0) + sq, foot.at(1))),
      ),
    )
    place(
      top + left,
      dx: foot.at(0) + sq * 0.45 - 0.9pt,
      dy: foot.at(1) - sq * 0.45 - 0.9pt,
      circle(radius: 0.9pt, fill: black),
    )
    label-at(foot.at(0) - 0.21cm, (apex-f.at(1) + foot.at(1)) / 2 - 0.04cm, [$v$])

    // 5. KÓTY HRANY a
    let b-fl = p(0, 0, 0)
    let b-fr = p(1, 0, 0)
    label-at((b-fl.at(0) + b-fr.at(0)) / 2, b-fl.at(1) + 0.30cm, [$a$])

    let b-br = p(1, 1, 0)
    label-at((b-fr.at(0) + b-br.at(0)) / 2 + 0.24cm, (b-fr.at(1) + b-br.at(1)) / 2 + 0.21cm, [$a$])

    let m-fl = p(0, 0, 1)
    label-at(b-fl.at(0) - 0.28cm, (b-fl.at(1) + m-fl.at(1)) / 2, [$a$])
    label-at(m-fl.at(0) - 0.28cm, (m-fl.at(1) + top-fl.at(1)) / 2, [$a$])
  })
}

// ============================================================================
// STRANA 1: HLAVIČKA TESTU + POKYNY + ÚLOHY 1–5
// ============================================================================

#rect(
  width: 100%,
  stroke: 1.2pt + black,
  inset: 0pt,
  radius: 0pt,
  [
    #rect(
      width: 100%,
      fill: black,
      inset: (x: 11pt, y: 5.5pt),
      [
        #grid(
          columns: (1fr, auto),
          align: horizon,
          text(fill: white, size: 12.5pt, weight: "bold", tracking: 0.04em)[DIDAKTICKÝ TEST 1],
          text(fill: white, size: 10pt, weight: "bold", tracking: 0.06em)[MATEMATIKA],
        )
      ],
    )
    #pad(x: 11pt, y: 5.5pt)[
      #grid(
        columns: (1fr, 1fr),
        row-gutter: 5pt,
        column-gutter: 12pt,
        [*Časový limit:* 45 minut],
        [*Maximální počet bodů:* 31],
        [Jméno a příjmení: #box(line(length: 4.9cm, stroke: 0.5pt + black))],
        [Datum: #box(line(length: 3.4cm, stroke: 0.5pt + black))],
      )
    ]
  ],
)

#v(3pt)
#rect(
  width: 100%,
  stroke: 0.6pt + luma(140),
  inset: (x: 9pt, y: 4pt),
  text(size: 8.3pt, fill: luma(35))[
    *Pokyny k testu:* Povolené pomůcky jsou pouze psací a rýsovací potřeby (kalkulačka ani tabulky nejsou povoleny).
    Odpovědi zapisujte do *záznamového archu*. Výpočty si můžete psát do tohoto zadání, ale hodnotí se pouze záznamový arch.
  ],
)

#v(3pt)
#instruction-banner[V úlohách *1, 2, 5 a 6* přepište *do záznamového archu pouze výsledky.*]

// --- ÚLOHA 1 ---
#task-header("Úloha 1", "1 bod")
*Vypočtěte*, o kolik litrů je objem $0","5 thin "m"^3$ větší než objem $50 thin "l"$.

#v(2pt)

// --- ÚLOHA 2 ---
#task-header("Úloha 2", "max. 2 body")
*Vypočtěte:*
#v(2pt)
#math-subtask("2.1", [$display((1","2^2 + 0","6^2) : 9 =)$], gap: 3pt)
#math-subtask("2.2", [$display(sqrt(2 dot 5) / sqrt(5 dot 2^2) dot 1 / sqrt(2) =)$], gap: 2pt)

#v(1pt)
#instruction-banner[*Doporučení:* Úlohy *3 a 4* řešte přímo *v záznamovém archu.*]

// --- ÚLOHA 3 ---
#task-header("Úloha 3", "max. 4 body")
*Vypočtěte a výsledek zapište zlomkem v základním tvaru.*
#v(2pt)
#math-subtask("3.1", [$display(-4/7 + 4/7 dot (0","5 - 1) - (-4/21) =)$], gap: 4pt)
#math-subtask("3.2", [$display((1/3 - 1/4) / (0","75 - 3/8 dot 5/6) =)$], gap: 3pt)
#text(size: 9pt)[*V záznamovém archu* uveďte v obou částech úlohy celý *postup řešení.*]

#v(3pt)

// --- ÚLOHA 4 ---
#task-header("Úloha 4", "2 body")
*Řešte rovnici:*
#v(2pt)
#pad(left: 34pt)[$display(10/7 + (x - 3/10) dot 5 = 2/7 x - 1/14)$]
#v(2pt)
#text(size: 9pt)[*V záznamovém archu* uveďte celý *postup řešení* (zkoušku nezapisujte).]

#v(3pt)

// --- ÚLOHA 5 ---
#task-header("Úloha 5", "max. 3 body")
#source-box("VÝCHOZÍ TEXT K ÚLOZE 5", inset-y: 5.5pt)[
  Adam má ve sbírce o 6 modelů aut více než Petr. Oba chlapci zapůjčili část své sbírky na výstavu.

  Adam zapůjčil tři pětiny své sbírky a Petr jednu třetinu své sbírky.

  Po zapůjčení vybraných modelů aut zůstal doma oběma chlapcům stejný počet modelů.
]

*Určete,*
#v(2pt)
#subtask("5.1", [kolik modelů aut má ve své sbírce Adam,], gap: 2pt)
#subtask("5.2", [kolik modelů aut zapůjčil Petr na výstavu.], gap: 0pt)

// ============================================================================
// STRANA 2: ÚLOHA 6 + ÚLOHA 7
// ============================================================================
#pagebreak()

// --- ÚLOHA 6 ---
#task-header("Úloha 6", "max. 3 body")
#source-box("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 6", inset-y: 7pt)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (top + left, center + horizon),
    [
      Kružnici $k$ o průměru 24 cm je vepsán čtverec $A B C D$.

      Vrchol $F$ kosočtverce $A E C F$ leží na úhlopříčce čtverce $A B C D$ a je od vrcholu $D$ vzdálený 7 cm.
    ],
    fig-uloha-6(),
  )
]

*Vypočtěte*
#v(3pt)
#subtask("6.1", [v cm obvod kosočtverce $A E C F$,], gap: 3pt)
#subtask("6.2", [v $"cm"^2$ obsah šedého obrazce.], gap: 4pt)

#v(12pt)

// --- ÚLOHA 7 ---
#task-header("Úloha 7", "max. 4 body")
#source-box("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 7", inset-y: 7pt)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (top + left, center + horizon),
    [
      V náčrtku *pravidelného* pětiúhelníku se středem $S$ jsou vyznačeny úhly $alpha, beta, gamma$.
    ],
    fig-uloha-7(),
  )
]

*Rozhodněte o každém z následujících tvrzení (7.1–7.3), zda je pravdivé (A), či nikoli (N).* \
#text(size: 8.8pt, fill: luma(60))[Úhly neměřte, náčrtek není přesný.]

#v(8pt)
#grid(
  columns: (28pt, 1fr, 28pt, 28pt),
  align: (left + horizon, left + horizon, center + horizon, center + horizon),
  row-gutter: 8pt,
  [], [], [*A*], [*N*],
  [*7.1*], [$alpha = 54 degree$], check-sq(), check-sq(),
  [*7.2*], [$alpha = 3 beta$], check-sq(), check-sq(),
  [*7.3*], [$gamma = 2 alpha$], check-sq(), check-sq(),
)

// ============================================================================
// STRANA 3: ÚLOHA 8 + ÚLOHA 9
// ============================================================================
#pagebreak()

// --- ÚLOHA 8 ---
#task-header("Úloha 8", "2 body")
#source-box("VÝCHOZÍ TEXT A TABULKA K ÚLOZE 8")[
  V papírnictví byly pro třídu nakoupeny tužky, sešity a výkresy.

  Nakoupených tužek a sešitů bylo dohromady o 15 méně než nakoupených výkresů.

  Počet nakoupených tužek ku počtu nakoupených sešitů je v poměru $2 : 3$,
  počet nakoupených výkresů ku počtu nakoupených sešitů je v poměru $5 : 2$.

  V tabulce je uvedena cena za jeden kus nakoupeného zboží.

  #v(6pt)
  #align(center)[
    #table(
      columns: (3.4cm, 3.6cm, 5.8cm),
      align: (left + horizon, center + horizon, center + horizon),
      stroke: 0.75pt + black,
      inset: (x: 8pt, y: 5.5pt),
      fill: (_, row) => if row == 0 { luma(236) } else { white },
      table.header([*Typ zboží*], [*Cena za kus*], [*Počet kusů nakoupeného zboží*]),
      [Tužka], [12 korun], [],
      [Sešit], [20 korun], [],
      [Výkres], [4 koruny], [],
    )
  ]
]

*Kolik korun stál nákup v papírnictví?*
#v(5pt)
#choices((
  ("A", [456 korun]),
  ("B", [684 korun]),
  ("C", [912 korun]),
  ("D", [1 026 korun]),
  ("E", [jinou částku]),
))

#v(14pt)

// --- ÚLOHA 9 ---
#task-header("Úloha 9", "2 body")
#source-box("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 9")[
  Karton tvaru obdélníku lze rozřezat rovnými řezy na stejně velké kartičky.

  Na obrázku je uveden příklad dvou ze tří způsobů rozřezání kartonu čtyřmi rovnými řezy.
  #v(7pt)
  #align(center)[#fig-uloha-9()]
]

*Jaký je největší možný počet kartiček, které vzniknou rozřezáním kartonu jedenácti rovnými řezy?*
#v(5pt)
#choices((
  ("A", [36]),
  ("B", [40]),
  ("C", [42]),
  ("D", [48]),
  ("E", [větší než 48]),
))

// ============================================================================
// STRANA 4: ÚLOHA 10 + ÚLOHA 11
// ============================================================================
#pagebreak()

// --- ÚLOHA 10 ---
#task-header("Úloha 10", "2 body")
#source-box("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 10")[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (top + left, center + horizon),
    [
      Stavba z kostek na obrázku se skládá ze dvou krychlí a jednoho trojbokého hranolu.

      Obsah podstavy trojbokého hranolu je $1","5 thin "cm"^2$.

      V obrázku jsou označeny některé rozměry těles.
      #v(4pt)
      Platí: #h(4pt) $display(v = 1/3 a)$
    ],
    fig-uloha-10(),
  )
]

*Jaký je objem celé stavby?*
#v(4pt)
#choices((
  ("A", [$31","5 thin "cm"^3$]),
  ("B", [$58","5 thin "cm"^3$]),
  ("C", [$63 thin "cm"^3$]),
  ("D", [$68","5 thin "cm"^3$]),
  ("E", [jiný objem]),
))

#v(10pt)

// --- ÚLOHA 11 ---
#task-header("Úloha 11", "max. 6 bodů")
*Přiřaďte ke každé úloze (11.1–11.3) odpovídající výsledek (A–F).*
#v(6pt)

#subtask("11.1", [
  První den se na stánku prodalo pět osmin celkového množství jahod.
  Druhý den se prodalo zbývajících 60 kg jahod.
  #v(2.5pt)
  *Kolik kg jahod se prodalo za oba dny dohromady?*
], gap: 8pt)

#subtask("11.2", [
  Po prvním dni sklizně zbylo na farmě 45 % nesklizených jahod.
  Druhý den se sklidilo 50 kg a třetí den byla sklizena zbývající jedna pětina jahod.
  #v(2.5pt)
  *Kolik kg jahod se sklidilo celkem?*
], gap: 8pt)

#subtask("11.3", [
  Na každém ze stánků A, B, C měli ráno k prodeji stejnou zásobu jahod.

  V poledne na stánku A zbylo 80 % jeho zásoby, na stánku B zbylo 40 % jeho zásoby a na stánku C zbylo 60 kg jahod z jeho zásoby.

  Po poledni si stánky celkové zbývající množství jahod mezi sebe rovnoměrně rozdělí.
  Na každém stánku tak budou k prodeji tři pětiny jeho původní zásoby jahod.
  #v(2.5pt)
  *Jaká byla zásoba jahod na každém stánku na začátku prodeje?*
], gap: 8pt)

#rect(
  width: 100%,
  stroke: 0.7pt + luma(140),
  fill: luma(250),
  inset: (x: 10pt, y: 6pt),
  choices(
    (
      ("A", [100 kg]),
      ("B", [120 kg]),
      ("C", [140 kg]),
      ("D", [160 kg]),
      ("E", [180 kg]),
      ("F", [jiný počet kg]),
    ),
    cols: 3,
  ),
)

#v(1fr)
#align(center)[
  #rect(
    stroke: 0.8pt + black,
    inset: (x: 14pt, y: 5pt),
    text(size: 8.5pt, weight: "bold", tracking: 0.03em)[
      ZKONTROLUJTE, ZDA JSTE DO ZÁZNAMOVÉHO ARCHU UVEDL/A VŠECHNY ODPOVĚDI.
    ],
  )
]
