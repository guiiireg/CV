#import "@preview/acorn-resume:0.1.0": *

#let name = "Guireg NAEL"
#let email = "guiregnael@ik.me"
#let github = "https://github.com/guiiireg"
#let linkedin = "https://www.linkedin.com/in/guireg-nael"
#let personal-site = "https://guireg.fr"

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

#header(
  name: name,
  contacts: (
   ("mailto:" + email, email),
   (github, "github.com/guiiireg"),
   (linkedin, "linkedin.com/in/guireg-nael"),
   (personal-site, "guireg.me"),
  )
)

== Expériences Professionnelles
#exp(
  role: "Créateur de contenu",
  date: "Février 2026 - En cours",
  organization: "YouTube",
  location: "Nantes, FR",
  details: [
    - Création d'applications devant une *communauté de 120* développeurs.
    - *Analyse* et création de contenu à portée internatonale.
  ]
)

#exp(
  role: "Stagiaire Automatisation n8n",
  date: "Novembre 2025 - Février 2026",
  organization: "Florent Tatin (Freelance)",
  location: "Nantes, FR",
  details: [
    - Développement de workflows d'automatisation n8n pour des clients.
    - Collaboration avec des clients pour répondre à des besoins concrets.
  ],
)

== Compétences
#pad(
  top: 0.15em,
  [
    *Languages:* JavaScript, Typescript, HTML, CSS, Java, C++, Python \
    *Frameworks/Libraries:* React, Node.js, Tailwind, Next.js \
    *Tools/Databases/Platforms:* Git & GitHub, Docker, Linux, Figma, SQLite, MySQL, PostgreSQL \
    *Soft Skills:* Autonomie, Rigoureux, Collaboration, Esprit d'équipe \
  ]
)

== Projects
#project(
  name: "CodeCollab",
  technologies: ("React", "Node.js", "WebSocket", "MongoDB"),
  live-url: "https://codecollab-demo.com",
  repo-url: "https://github.com/wallflower24/codecollab",
  details: [
    - Real-time collaborative code editor with syntax highlighting and live cursor tracking
    - Supports 10+ programming languages with integrated code execution sandbox
    - Handles 1000+ concurrent users with optimized WebSocket architecture
  ],
)

#project(
  name: "ML Pipeline Optimizer",
  technologies: ("Python", "TensorFlow", "Docker", "Kubernetes"),
  repo-url: "https://github.com/wallflower24/ml-optimizer",
  details: [
    - Automated hyperparameter tuning framework reducing model training time by 45%
    - Containerized deployment pipeline supporting distributed training across GPU clusters
    - Open-sourced with 500+ stars and adopted by 3 research labs
  ],
)

== Education
#edu(
  degree: "Master of Science in Computer Science",
  date: "Sep 2023 - May 2025",
  institution: "Stanford University",
  gpa: "3.85",
  location: "Stanford, CA",
)

#edu(
  degree: "Bachelor of Science in Computer Science",
  date: "Aug 2019 - May 2023",
  institution: "University of California, Berkeley",
  gpa: "3.72",
  location: "Berkeley, CA",
)

