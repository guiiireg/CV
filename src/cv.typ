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

#let private = true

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

#show: resume.with(
  author: name,
  margin: (
    x: 1.5cm,
    y: 1.5cm,
  ),
  font: "Calibri",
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

== Projets
#project(
  name: "Code Quest",
  technologies: ("Java", "Spring Boot", "Angular", "TypeScript", "PostgreSQL", "Docker"),
  live-url: "https://code-quest-bv1.pages.dev",
  repo-url: "https://github.com/guiiireg/code-quest",
  details: [
    - Développement d'une plateforme d'apprentissage gamifiée avec éditeur de code intégré.
    - Conception d'une API REST avec authentification JWT et gestion des droits d'accès.
    - Implémentation d'un système de quêtes, de niveaux et de progression persistante.
  ],
)


#project(
  name: "PHP E-Commerce",
  technologies: ("PHP", "MySQL", "PDO", "HTML", "CSS"),
  live-url: "https://guireg.alwaysdata.net",
  repo-url: "https://github.com/guiiireg/php-e-commerce",
  details: [
    - Développement d'une boutique en ligne avec catalogue, recherche et panier persistant.
    - Implémentation de transactions SQL pour gérer les stocks et les paiements simulés.
    - Conception d'un back-office avec gestion des utilisateurs, articles et factures.
  ],
)

== Formation
#edu(
  degree: "Bachelor en Développement Informatique",
  date: "Septembre 2024 - Septembre 2027 (prévu)",
  institution: "Ynov",
  location: "Nantes, FR",
)

== Certifications
#pad(
  top: 0.15em,
  [
    - *Responsive Web Design* - freeCodeCamp
    - *Relational Database* - freeCodeCamp
  ]
)
