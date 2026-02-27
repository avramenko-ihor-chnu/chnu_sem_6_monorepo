#let template(
  course: "",
  author: "",
  addressee: "",
  date: "",
  task: "",
  topic: "",
  group: "",
  title: "",
  body
  ) = {
  let (y,m,d) = date.split("-").map(int)
  let date = datetime(year: y, month: m, day: d)

  set text(font: "Ubuntu Sans", lang: "uk", size: 14pt)
  set document(author: author, date: date, title: title)

  show raw: set text(font: "Ubuntu Sans Mono", size: 14pt)
  show heading: set text(font: "Ubuntu Sans")
  show math.equation: set text(font: "IBM Plex Math")

  page(numbering: none, margin: (top: 4cm, bottom: 4cm, right: 2cm, left: 2cm))[
    #set text(size: 14pt, lang: "uk", font: "Ubuntu Sans")

    #align(center)[
      Чернівецький національний університет імені Юрія~Федьковича \
      Факультет математики та інформатики \
      Кафедра математичного моделювання
    ]
    #v(1fr)

    #align(center)[
      #text(weight: "bold")[#task] \
      #v(0.5em)
      з навчальної дисципліни: "#course" \
      #v(0.5em)
      на тему: #topic
    ]
    #v(1fr)

    #grid(
      columns: (1fr, auto, auto),
      gutter: 10pt,
      row-gutter: 15pt,


      [], [#align(right)[Виконав:]], [
        студент 3 курсу \
        #group групи \
        спеціальності \
        #h(1em)"Комп'ютерні науки" \
        #author
      ],

      [], [#align(right)[Перевірив:]], [
        #addressee
      ]
    )
    #v(1fr)

    #align(center)[
      #text(weight: "bold")[Чернівці - #date.year()]
    ]
  ]

  outline()

  set page(numbering: "1", margin: 2.5cm)
  counter(page).update(1)

  body
}
