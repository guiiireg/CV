#import "@preview/acorn-resume:0.1.0": *

#let data = yaml("cv.yaml")

#let variant = sys.inputs.at("variant", default: "fullstack")

#let headline = data.headline.default + data.headline.variants.at(
  variant,
  default: (:),
)

#let name = data.header.name
#let email = data.header.email
#let github = data.header.github
#let linkedin = data.header.linkedin
#let personal-site = data.header.website

#let job-title = headline.title
#let profile = headline.summary

#let private = sys.inputs.at("private", default: "false") == "true"

#let private-data = if private {
  yaml("private.yaml")
} else {
  (:)
}

#let phone = private-data.at("phone", default: none)

#let format-date(value) = {
  if value == none {
    return "En cours"
  }

  let months = (
    "Janvier", "Février", "Mars", "Avril",
    "Mai", "Juin", "Juillet", "Août",
    "Septembre", "Octobre", "Novembre", "Décembre",
  )

  let parts = value.split("-")
  let year = parts.at(0)
  let month = int(parts.at(1))

  months.at(month - 1) + " " + year
}

#let date-range(start, end) = {
  format-date(start) + " - " + format-date(end)
}

#let keep(entry) = {
  let tags = entry.at("tags", default: ())
  "core" in tags or variant in tags
}

#let matching-projects = data.projects.filter(
  entry => entry.visibility == "public" and keep(entry)
)

#let selected-projects = matching-projects.slice(
  0,
  calc.min(2, matching-projects.len()),
)

#let selected-certifications = data.certifications.filter(keep)

#show: resume.with(
  author: name,
  margin: (
    x: 1.5cm,
    y: 1.5cm,
  ),
  font: "Carlito",
  font-size: 11pt,
  link-style: (
    underline: true,
    color: black,
  )
)

#let public-contacts = (
  ("mailto:" + email, email),
  (github, "github.com/guiiireg"),
  (linkedin, "linkedin.com/in/guireg-nael"),
  (personal-site, "guireg.fr"),
)

#let contacts = if phone != none {
  (("tel:" + phone.replace(" ", ""), phone),) + public-contacts
} else {
  public-contacts
}

#header(
  name: name,
  contacts: contacts,
)
#align(center)[
  #text(size: 14pt, weight: "bold")[#job-title]
]

== Profil
#pad(
  top: 0.15em,
  [#profile]
)

== Expériences professionnelles

#for entry in data.experience {
  exp(
    role: entry.role,
    date: date-range(entry.start, entry.end),
    organization: entry.organization,
    location: entry.location,
    details: list(
      ..entry.bullets.map(bullet => [#bullet])
    ),
  )
}

== Compétences
#pad(
  top: 0.15em,
  [
    #for group in data.skills {
      let selected = group.items.filter(keep)
      let names = selected.map(item => item.name)

      if names.len() > 0 {
        [
          #strong(group.category + ":") #names.join(", ")
          #linebreak()
        ]
      }
    }
    #strong("Langues:") #data.languages.map(
      lang => lang.name + " " + lower(lang.level)
    ).join(", ")
  ]
)

#if selected-projects.len() > 0 [
  == Projets

  #for entry in selected-projects {
    project(
      name: entry.name,
      technologies: entry.technologies,
      live-url: entry.at("demo", default: none),
      repo-url: entry.repo,
      details: [
        #text(size: 9pt)[#date-range(entry.start, entry.end)]
        #list(..entry.bullets.map(bullet => [#bullet]))
      ],
    )
  }
]

== Formation

#for entry in data.education {
  let period = date-range(entry.start, entry.end)
  let suffix = if entry.at("expected", default: false) {
    " (prévu)"
  } else {
    ""
  }

  edu(
    degree: entry.degree,
    date: period + suffix,
    institution: entry.institution,
    location: entry.location,
  )
}

#if selected-certifications.len() > 0 [
  == Certifications
  #pad(
    top: 0.15em,
    list(
      ..selected-certifications.map(cert => [
        #strong(cert.name) - #cert.organization
      ])
    ),
  )
]
