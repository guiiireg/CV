#import "@preview/acorn-resume:0.1.0": *

#let data = yaml("cv.yaml")

#let name = data.header.name
#let email = data.header.email
#let github = data.header.github
#let linkedin = data.header.linkedin
#let personal-site = data.header.website

#let job-title = "Développeur full-stack orienté back-end"

#let private = true

#let private-data = if private {
  yaml("private.yaml")
} else {
  (:)
}

#let phone = private-data.at("phone", default: none)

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
  [
    Étudiant en troisième année de Bachelor Informatique à Ynov Nantes,
    spécialisé en développement full-stack avec un intérêt particulier
    pour le back-end et l'architecture logicielle. Disponible immédiatement
    pour un stage de 3 mois minimum.
  ]
)

== Expériences Professionnelles
#exp(
  role: "Créateur de contenu",
  date: "Février 2026 - En cours",
  organization: "YouTube",
  location: "Nantes, FR",
  details: [
    - Développement d'applications en direct auprès d'une *communauté de 120 abonnés*.
    - Création de contenus techniques et analyse de l'actualité informatique.
  ],
)

#exp(
  role: "Stagiaire Automatisation n8n",
  date: "Novembre 2025 - Février 2026",
  organization: "Florent Tatin (Freelance)",
  location: "Nantes, FR",
  details: [
    - Développement de *3 workflows* d'automatisation répondant à des besoins métiers.
    - Livraison de solutions auprès de *2 clients* et adaptation à leurs besoins.
  ],
)

== Compétences
#pad(
  top: 0.15em,
  [
    *Langages:* JavaScript, Typescript, Java, C, PHP, Python, HTML, CSS, SQL \
    *Frameworks:* Angular, Spring Boot, React, Next.js, Tailwind CSS \
    *Bases de données:* PostgreSQL, MySQL, SQLite \
    *Outils:* Git, GitHub Actions, Docker, Linux, Figma \
    *Méthodologies:* Agile, Scrum, POO, API REST, Clean Code, tests \
    *Langues:* Français natif, Anglais technique \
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
