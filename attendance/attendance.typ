#set page(
  paper: "a4",
  flipped: true, // Landscape orientation gives more room for date columns
  margin: (x: 1.5cm, top: 2cm, bottom: 1.5cm),
  header: align(right)[
    #text(8pt, fill: luma(120))[Příprava na JPZ z Matematiky 2026/2027]
  ]
)
#set text(font: "Liberation Sans", size: 12pt)

// // --- Class Metadata Header ---
// #grid(
//   columns: (1fr, 1fr),
//   gutter: 1em,
//   [
//     *Course:* Introduction to Computer Science \
//     *Instructor:* Prof. Jane Doe
//   ],
//   [
//     *Semester / Term:* Fall 2024 \
//     *Room / Schedule:* Room 302 (Mon / Wed 10:00)
//   ]
// )

// #v(1em)

// --- Student Data ---
// You can also load this directly from a CSV using: #csv("students.csv")
#let students = csv("students.csv")

// Define dates/sessions across the semester
#let sessions = (
  "10/07", "10/14", "10/21", "11/04", "11/11", "11/18", "11/25", "12/02", "12/09", "12/16",
  // "01/06", "01/13", "01/20", "01/27", "02/03", "02/10", "02/17", "02/24",
  // "03/03", "03/10", "03/17", "03/24", "03/31", "04/07", "04/14", "04/21", "04/28",
)

#let extra-students = 4

// --- Attendance Table ---
#table(
  // #, Student Name, N session columns, and Total
  columns: (2.5em, 13em, ..range(sessions.len()).map(_ => 1fr)),
  inset: (x: 5pt, y: 5.5pt),
  align: (col, row) => (
    if col == 1 { left + horizon }
    else { center + horizon }
  ),
  stroke: (x, y) => if y == 0 { (bottom: 1.2pt) } else { 0.4pt + luma(180) },
  fill: (_, row) => if row == 0 { rgb("f0f3f6") } else if calc.odd(row) { rgb("fafafa") },
  
  // Header automatically repeats if students span multiple pages
  table.header(
    [*\#*],
    [],
    ..sessions.map(d => strong(d))
  ),

  // Student rows
  ..students.enumerate().map(((idx, name)) => (
    str(idx + 1),
    name,
    ..range(sessions.len()).map(_ => []), // empty check-boxes for signing/ticking
    // []
  )).flatten(),

  // Empty rows for students joining later
  ..range(extra-students).map(i => (
    str(students.len() + i + 1),
    [],
    ..range(sessions.len()).map(_ => []),
  )).flatten()
)

// #v(1.5em)
// #text(8pt, fill: luma(100))[
//   *Legend:* $checkmark$ Present $|$ $times$ Absent $|$ $L$ Late $|$ $E$ Excused
// ]