# DartLab — Plateforme Interactive d'Apprentissage de Dart

> Apprendre Dart en pratiquant réellement.

## 🎯 Objectif du Projet

DartLab est une plateforme web interactive permettant d'apprendre le langage Dart à travers :

- Un **cours complet** au format Markdown (3259 lignes)
- Des **exercices pratiques** avec correction automatique
- Des **quiz** interactifs
- Un **éditeur de code** intégré avec exécution simulée
- Un **système de progression** sauvegardé localement

## 📚 Structure du Repository

```
/workspace
├── cours_dart_complet.md    # Source pédagogique principale (3259 lignes)
├── README.md                # Ce fichier
├── main.dart                # Exemple de code Dart
├── application/             # Application web DartLab
│   ├── src/
│   │   ├── components/      # Composants React (Layout)
│   │   ├── pages/           # Pages (Dashboard, Cours, Exercices, Quiz)
│   │   ├── services/        # Services (progression, runner Dart)
│   │   ├── data/            # Données du cours (Markdown parser, exercices, quiz)
│   │   └── types/           # Types TypeScript
│   ├── dist/                # Build de production
│   └── package.json
├── coursDart.md             # Prompt original du cours (référence)
└── siteDart.md              # Prompt original de l'application (référence)
```

## 📖 Cours Dart Complet

Le fichier `cours_dart_complet.md` contient un cours progressif couvrant 28 chapitres :

### NIVEAU 0 — Environnement (Chapitres 1-3)
- Introduction à Dart
- Installation et configuration
- Premier programme

### NIVEAU 1 — Fondamentaux (Chapitres 4-7)
- Variables et types
- Opérateurs
- Conditions
- Boucles

### NIVEAU 2 — Programmation structurée (Chapitres 8-11)
- Fonctions
- Collections (List, Set, Map)
- Strings
- Null Safety

### NIVEAU 3 — POO (Chapitres 12-14)
- Classes et objets
- Héritage et polymorphisme
- Interfaces et mixins

### NIVEAU 4+ — Sujets avancés (Chapitres 15-28)
- Generics, Extensions
- Enums, Records, Patterns
- Async/await, Future, Stream
- Gestion des erreurs
- Fichiers et JSON
- Packages et tests
- Algorithmes et projets

## 🏗️ Architecture

```
cours_dart_complet.md (source)
        ↓
   Parser Markdown (marked.js)
        ↓
   Données structurées (course.ts)
        ↓
┌───────────────────────┐
│     Application       │
│  ┌─────────────────┐  │
│  │   Dashboard     │  │ → Progression, stats, navigation
│  ├─────────────────┤  │
│  │     Cours       │  │ → Navigation par chapitres, rendu Markdown
│  ├─────────────────┤  │
│  │   Exercices     │  │ → Éditeur, exécution, tests, indices
│  ├─────────────────┤  │
│  │      Quiz       │  │ → QCM interactifs avec explications
│  └─────────────────┘  │
└───────────────────────┘
        ↓
   localStorage (progression)
```

## 🛠️ Stack Technique

### Frontend
- **React 18** + **TypeScript** — Interface utilisateur
- **Vite** — Build tool rapide
- **Tailwind CSS** — Styling moderne
- **React Router DOM** — Navigation
- **Lucide React** — Icônes
- **Marked.js** — Parsing Markdown

### Runner Dart
- **Simulation JavaScript** — Pour le MVP (extraction des print())
- **Architecture prévue** : Backend local Node.js/Dart pour exécution réelle

### Stockage
- **localStorage** — Progression utilisateur (local, pas de backend)

## 🚀 Installation et Lancement

### Prérequis
- Node.js 18+
- npm (inclus avec Node.js)
- Dart SDK (optionnel, pour tester le code hors application)

### Installation Rapide

#### Linux/macOS
```bash
# Installer les dépendances et lancer
./setup.sh
```

#### Windows
```batch
REM Installer les dépendances
setup.bat
```

### Installation Manuelle

```bash
cd dartlab
npm install
```

### Lancement

#### Linux/macOS
```bash
# Mode développement
./run.sh

# Ou manuellement
cd dartlab && npm run dev
```

#### Windows
```batch
REM Mode développement
run.bat

REM Ou manuellement
cd dartlab && npm run dev
```

L'application sera disponible sur `http://localhost:5173`

### Build Production

```bash
npm run build
npm preview
```

## 📝 Méthode Pédagogique

Chaque chapitre suit la structure :

1. **Comprendre** — Explication du problème et du concept
2. **Voir** — Exemples commentés ligne par ligne
3. **Reproduire** — Exercices guidés
4. **Modifier** — Variantes et adaptations
5. **Résoudre** — Exercices sans aide
6. **Créer** — Mini-projets

### Sections "SOUS LE CAPOT"

Pour les concepts importants, une section explique ce qui se passe réellement :
- Mémoire (stack/heap)
- Compilation
- Garbage collection
- Event loop

## ✅ Fonctionnalités Implémentées

### Dashboard ✅
- Progression globale (% d'exercices complétés)
- Statistiques (chapitres, exercices, quiz)
- Barre de progression visuelle
- Dernière activité
- Liens rapides vers les sections

### Cours ✅
- Navigation par chapitres (sidebar)
- Rendu Markdown avec marked.js
- Marquage automatique comme "lu"
- Structure hiérarchique (Niveaux → Chapitres → Sections)

### Exercices ✅
- Liste des exercices avec difficulté (débutant/intermédiaire/avancé)
- Éditeur de code (textarea avec syntaxe basique)
- Bouton Exécuter avec simulation
- Tests automatiques avec feedback visuel (✓/✗)
- Indices dépliables
- Marquage comme "complété" après succès
- Sauvegarde dans localStorage

### Quiz ✅
- QCM avec 4 options
- Feedback immédiat (vert/rouge)
- Explications après validation
- Score en temps réel
- Écran de résultats final
- Sauvegarde du meilleur score

## 🔒 Sécurité & Exécution du Code

### État actuel (MVP)
Le runner Dart est **simulé** en JavaScript :
- Extraction des appels `print()`
- Évaluation basique des expressions arithmétiques
- Vérification de la présence de `void main()`

### Limitations
- Ne compile pas vraiment du Dart
- Ne gère pas les structures complexes
- Pas de vérification de type réelle

### Architecture future pour exécution réelle
```
Navigateur
    ↓ (HTTP POST)
Serveur Local (Node.js/Dart)
    ↓ (spawn process)
Dart SDK (sandbox)
    ↓
Résultat JSON
    ↓ (HTTP Response)
Navigateur → Affichage
```

## 📈 Progression Utilisateur

La progression est sauvegardée dans `localStorage` :

```typescript
interface UserProgress {
  completedChapters: number[];     // IDs des chapitres lus
  completedExercises: string[];    // IDs des exercices réussis
  quizScores: Record<string, number>; // Meilleurs scores aux quiz
  lastActivity: Date;              // Dernière activité
}
```

## 🧪 Tests

Tests implémentés :
- Build TypeScript sans erreur
- Navigation entre pages
- Chargement du Markdown
- Validation des exercices
- Sauvegarde locale

## 📅 Roadmap

### Phase 1 ✅ TERMINÉE
- [x] Création de `cours_dart_complet.md` (3259 lignes, 28 chapitres)
- [x] Exercices intégrés avec solutions
- [x] Quiz avec explications

### Phase 2 ✅ TERMINÉE
- [x] Initialisation React + TypeScript + Vite
- [x] Configuration Tailwind CSS
- [x] Structure de dossiers
- [x] Types TypeScript
- [x] Services (progression, runner)
- [x] Données du cours (parser Markdown)

### Phase 3 ✅ TERMINÉE
- [x] Dashboard avec statistiques
- [x] Page Cours avec navigation
- [x] Page Exercices avec éditeur
- [x] Page Quiz interactive
- [x] Système de progression localStorage
- [x] Build production fonctionnel

### Phase 4 — À venir
- [ ] Monaco Editor (meilleur éditeur de code)
- [ ] Runner Dart réel (backend local)
- [ ] Labs avancés (debugging, API, fichiers)
- [ ] Plus d'exercices (10+)
- [ ] Système d'indices progressifs
- [ ] Export de la progression

## 🐛 Limitations Connues

1. **Runner simulé** : Le code Dart n'est pas vraiment compilé/exécuté
2. **Éditeur basique** : textarea simple, pas de coloration syntaxique avancée
3. **Exercices limités** : Seulement 3 exercices pour le MVP
4. **Pas de backend** : Impossible d'exécuter du vrai code Dart sans serveur
5. **Progression locale** : Perdue si on change de navigateur/appareil

## 🤝 Contribution

Ce projet est avant tout personnel mais peut être ouvert plus tard.

## 📄 Licence

À définir.

---

**DartLab v1.0** — Apprendre Dart en pratiquant réellement.

**Stack** : React + TypeScript + Vite + Tailwind CSS  
**Cours** : 3259 lignes, 28 chapitres, 3 exercices, 4 quiz  
**Statut** : MVP fonctionnel ✅
