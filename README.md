# Apprendre Dart (DartLab) : Cours complet et plateforme interactive en francais

[![CI : ApprendreDart](https://github.com/samymichel-bit/ApprendreDart/actions/workflows/ci.yml/badge.svg)](https://github.com/samymichel-bit/ApprendreDart/actions/workflows/ci.yml)
[![Deployer DartLab sur GitHub Pages](https://github.com/samymichel-bit/ApprendreDart/actions/workflows/pages.yml/badge.svg)](https://github.com/samymichel-bit/ApprendreDart/actions/workflows/pages.yml)
![Stack : Dart 3 + React + TypeScript](https://img.shields.io/badge/Stack-Dart%203%20%7C%20React%20%7C%20TS-0F5132)
![Langue : Francais](https://img.shields.io/badge/Langue-Francais-C98A1A)
![Licence : MIT](https://img.shields.io/badge/Licence-MIT-475569)

- **Plateforme en ligne (GitHub Pages)** : [samymichel-bit.github.io/ApprendreDart/](https://samymichel-bit.github.io/ApprendreDart/)

Ressource pedagogique francophone pour apprendre **Dart 3** de zero jusqu'aux concepts avances (programmation orientee objet, null safety, generiques, records, patterns, `Future`, `Stream` et tests), reunissant :

1. **DartLab (`dartlab/`)** : une application web interactive (React, TypeScript, Vite, Tailwind CSS, editeur Monaco) avec lecture par chapitre, exercices pratiques et suivi de progression dans `localStorage`.
2. **Le manuel complet (`MonLivreDart/`)** : le cours redige en Markdown (`cours_dart_complet.md`, 28 chapitres), ses scripts de compilation Pandoc/LaTeX et les exports prets a lire (`Apprendre-Dart.pdf` et `Apprendre-Dart.docx`).

---

## Programme des 28 chapitres

- **Fondamentaux (Chapitres 1 a 11)** : environnement Dart, variables et types, operateurs, controle de flux, fonctions, collections, chaines, null safety.
- **Programmation Orientee Objet et Dart moderne (Chapitres 12 a 17)** : classes, heritage, interfaces et mixins, types generiques, extensions, `enum`, `record` et pattern matching.
- **Asynchrone, systeme et qualite (Chapitres 18 a 28)** : `Future` et `async/await`, `Stream`, exceptions, fichiers, JSON, packages, tests unitaires, debogage et algorithmes.

---

## Demarrer l'application interactive (`dartlab/`)

Pre-requis : **Node.js 20+** et **npm**.

```bash
git clone https://github.com/samymichel-bit/ApprendreDart.git
cd ApprendreDart/dartlab
npm ci
npm run dev
```

Build de production :

```bash
cd dartlab
npm run build
```

---

## Structure du depot

```
ApprendreDart/
├── dartlab/                       # Plateforme interactive React + TypeScript + Vite
│   ├── public/cours_dart_complet.md
│   └── src/                       # Pages Cours, Chapitres, Exercices et Tableau de bord
├── MonLivreDart/                  # Manuel complet et chaine d'edition Pandoc / LaTeX
│   ├── Apprendre-Dart.pdf         # Manuel PDF compile
│   ├── Apprendre-Dart.docx        # Version Word compilee
│   ├── cours_dart_complet.md      # Texte integral du cours
│   └── generer_pdf.sh / generer_docx.sh
├── LICENSE
└── .github/workflows/ci.yml
```

## Licence

Ce projet est distribue sous licence [MIT](LICENSE).
