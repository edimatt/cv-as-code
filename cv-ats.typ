// ATS-oriented, single-column CV.
// Compile with:
//   typst compile --root . cv-ats.typ cv-ats.pdf

#let cv-path = sys.inputs.at("cv-path", default: "cv.toml")
#let cd = toml(cv-path).cv

#let month-names = (
  "Jan", "Feb", "Mar", "Apr", "May", "Jun",
  "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
)

#let format-date(value) = {
  if value == none or value == "" {
    ""
  } else if value == "present" {
    "Present"
  } else {
    let value = str(value)
    let parts = value.split("-")
    if parts.len() == 2 {
      month-names.at(int(parts.at(1)) - 1) + " " + parts.at(0)
    } else {
      value
    }
  }
}

#let date-range(entry) = {
  let start = format-date(entry.at("start_date", default: none))
  let end = format-date(entry.at("end_date", default: none))
  if start != "" and end != "" {
    start + " – " + end
  } else if entry.at("date", default: none) != none {
    format-date(entry.date)
  } else if start != "" {
    start
  } else {
    end
  }
}

#let section(title) = {
  v(8pt)
  block(width: 100%, below: 4pt)[
    #text(size: 11pt, weight: "bold")[#title]
    #v(2pt)
    #line(length: 100%, stroke: 0.6pt)
  ]
}

#let profile-url(profile) = {
  if profile.network == "LinkedIn" {
    "https://linkedin.com/in/" + profile.username
  } else if profile.network == "GitHub" {
    "https://github.com/" + profile.username
  } else {
    profile.username
  }
}

#set page(
  paper: "a4",
  margin: (x: 1.65cm, y: 1.35cm),
)
#set text(font: "IBM Plex Sans", size: 9.25pt, fill: black)
#set par(justify: false, leading: 0.28em)
#set list(indent: 14pt, body-indent: 6pt, spacing: 3pt)
#show link: set text(fill: black)

#align(center)[
  #text(size: 19pt, weight: "bold")[#cd.name]
  #v(2pt)
  #text(size: 11pt, weight: "bold")[
    #cd.at("headline", default: "")
  ]
  #v(3pt)

  #let contact = ()
  #if cd.at("email", default: none) != none {
    contact.push(link("mailto:" + cd.email)[#cd.email])
  }
  #if cd.at("phone", default: none) != none {
    contact.push(cd.phone)
  }
  #if cd.at("address", default: none) != none {
    let address = cd.address
    contact.push(if type(address) == array { address.join(", ") } else { address })
  }
  #contact.join("  |  ")

  #if cd.at("profiles", default: none) != none {
    v(2pt)
    let urls = cd.profiles.map(profile => profile-url(profile))
    for url in urls {
      link(url)[#url]
      if url != urls.last() { [  |  ] }
    }
  }
]

#if cd.at("summary", default: none) != none {
  section("PROFESSIONAL SUMMARY")
  cd.summary
}

#if cd.at("skills", default: none) != none {
  section("TECHNICAL SKILLS")
  for skill in cd.skills {
    block(below: 3pt)[
      #strong(skill.group + ":") #skill.items.join(", ")
    ]
  }
}

#if cd.at("experience", default: none) != none {
  section("PROFESSIONAL EXPERIENCE")
  for experience in cd.experience {
    block(breakable: false)[
      #strong(experience.position)
      \
      #strong(experience.company)
      #if experience.at("location", default: none) != none {
        " — " + experience.location
      }
      #if date-range(experience) != "" {
        " | " + date-range(experience)
      }

      #if experience.at("summary", default: none) != none and experience.summary != "" {
        v(2pt)
        [#experience.summary]
      }
      #if experience.at("highlights", default: none) != none and experience.highlights.len() > 0 {
        v(3pt)
        list(..experience.highlights)
      }
    ]
    v(10pt)
  }
}

#if cd.at("education", default: none) != none {
  section("EDUCATION")
  for education in cd.education {
    block(breakable: false, below: 4pt)[
      #strong(education.summary)
      \
      #education.company
      #if education.at("location", default: none) != none {
        " — " + education.location
      }
      #if date-range(education) != "" {
        " | " + date-range(education)
      }
    ]
  }
}

#if cd.at("courses", default: none) != none {
  section("CERTIFICATIONS")
  for course in cd.courses {
    block(below: 2pt)[
      #strong(course.name)
      #if course.at("company", default: none) != none {
        " — " + course.company
      }
      #if date-range(course) != "" {
        " | " + date-range(course)
      }
    ]
  }
}
