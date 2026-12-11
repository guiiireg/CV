
# CV — Resume as Code

[![CI](https://github.com/guiiireg/CV/actions/workflows/ci.yml/badge.svg)](https://github.com/guiiireg/CV/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/guiiireg/CV)](https://github.com/guiiireg/CV/releases/latest)

My résumé as code, built with YAML, Typst, GNU Make and GitHub Actions.

## Overview

This project automates the generation of targeted, ATS-friendly resumes
from a single YAML data source.

Each variant adapts the headline, profile, technical skills, projects
and certifications to a specific job opportunity.

## Download

Download the latest public PDFs from the
[GitHub Releases](https://github.com/guiiireg/CV/releases/latest).

## Requirements

- Typst
- GNU Make
- Bash
- yq (Mike Farah, v4)
- Poppler
- Carlito font

## Quick Start

```bash
make
make tags
make TAG=backend
make private TAG=java
```

## Available Variants

| Tag | Target |
| --- | --- |
| fullstack | Full-stack development |
| backend | Back-end development |
| frontend | Front-end development |
| java | Java development |
| php | PHP development |
| systems | Systems programming |

## Commands

| Command | Description |
| --- | --- |
| `make` | Build the default public resume |
| `make TAG=java` | Build a specific variant |
| `make all` | Build every public variant |
| `make private` | Include private contact details |
| `make all-private` | Build every private variant |
| `make tags` | List available variants |
| `make check` | Build and validate a public resume |
| `make check-private` | Build and validate a private resume |
| `make check-all` | Validate every public variant |
| `make clean` | Remove generated PDFs |

## Architecture

YAML data → Typst template → Makefile → PDF validation → GitHub Releases

## Privacy

Copy `src/private.example.yaml` to `src/private.yaml`
and configure your phone number locally.

Private data and generated PDFs must not be committed.
Only public resumes are published through GitHub Actions.

## Continuous Integration

GitHub Actions builds and validates all public variants on push and
pull requests, and publishes validated PDFs when a version tag is pushed.

