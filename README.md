# DartLab — Plateforme Interactive d'Apprentissage de Dart

> Apprendre Dart en pratiquant réellement.

## 🎯 Objectif du Projet

DartLab est une plateforme web interactive permettant d'apprendre le langage Dart à travers :

- Un **cours complet** au format Markdown (3259 lignes, 28 chapitres)
- Des **exercices pratiques** avec éditeur de code intégré
- Un **système de progression** sauvegardé localement
- Une **interface moderne** et responsive

## 📚 Structure du Repository

```
/workspace
├── cours_dart_complet.md    # Source pédagogique principale (3259 lignes)
├── README.md                # Ce fichier
├── setup_dartlab.sh         # Script d'installation automatique
├── main.dart                # Exemple de code Dart
├── dartlab/                 # Application web DartLab
│   ├── src/
│   │   ├── components/      # Composants React (Exercise editor)
│   │   ├── pages/           # Pages (Dashboard, Cours, Exercices)
│   │   ├── utils/           # Services (progression, runner Dart)
│   │   └── data/            # Parser Markdown et données
│   ├── public/              # Fichiers statiques (cours Markdown)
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
- Conditions (if, else, switch-case)
- Boucles (for, while, do-while)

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
│  │   Exercices     │  │ → Éditeur Monaco, exécution, indices
│  └─────────────────┘  │
└───────────────────────┘
        ↓
   localStorage (progression)
```

## 🛠️ Stack Technique

### Frontend
- **React 19** + **TypeScript** — Interface utilisateur
- **Vite** — Build tool rapide
- **Tailwind CSS 4** — Styling moderne
- **React Router DOM** — Navigation
- **Marked.js** — Parsing Markdown
- **Monaco Editor** — Éditeur de code professionnel

### Runner Dart
- **Simulation JavaScript** — Pour le MVP (extraction des print())
- **Architecture prévue** : Backend local Node.js/Dart pour exécution réelle

### Stockage
- **localStorage** — Progression utilisateur (local, pas de backend)

## 🚀 Installation et Lancement

### Prérequis
- **Node.js 18+** (obligatoire)
- **npm** (inclus avec Node.js)
- **Git** (pour cloner le repository)
- **Dart SDK** (optionnel, pour tester le code hors application)

### Installation Rapide (Linux/macOS)

```bash
# Cloner le repository (si ce n'est pas déjà fait)
git clone <URL_DU_REPOSITORY> dartlab-project
cd dartlab-project

# Lancer le script d'installation
chmod +x setup_dartlab.sh
./setup_dartlab.sh
```

### Installation Manuelle

```bash
# Aller dans le dossier de l'application
cd dartlab

# Installer les dépendances
npm install

# Copier le cours dans les dossiers public/dist
cp ../cours_dart_complet.md public/
cp ../cours_dart_complet.md dist/

# Build de production (optionnel)
npm run build
```

### Lancement

#### Mode Développement

```bash
cd dartlab
npm run dev
```

L'application sera disponible sur `http://localhost:5173`

#### Mode Production

```bash
cd dartlab
npm run build
npm run preview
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
- Progression globale (% de progression)
- Statistiques (chapitres complétés, exercices réussis)
- Dernière activité
- Liens rapides vers les sections
- Suggestions de prochains chapitres

### Cours ✅
- Navigation par chapitres (28 chapitres)
- Rendu Markdown avec marked.js
- Marquage automatique comme "lu"
- Structure hiérarchique (Niveaux → Chapitres → Sections)
- Navigation précédent/suivant

### Exercices ✅
- Liste des exercices filtrable par chapitre
- Éditeur de code Monaco (coloration syntaxique Dart)
- Bouton Exécuter avec simulation
- Feedback visuel (succès/erreur)
- Indices dépliables
- Solution affichable
- Sauvegarde dans localStorage

### Progression ✅
- Suivi des chapitres complétés
- Suivi des exercices réussis
- Persistance via localStorage
- Reset possible

## 🔒 Sécurité & Exécution du Code

### État actuel (MVP)
Le runner Dart est **simulé** en JavaScript :
- Extraction des appels `print()`
- Évaluation basique des expressions arithmétiques
- Vérification de la présence de `void main()`
- Détection des erreurs de syntaxe basiques

### Limitations
- Ne compile pas vraiment du Dart
- Ne gère pas les structures complexes
- Pas de vérification de type réelle

### Architecture future pour exécution réelle
```
Navigateur
    ↓ (HTTP POST /api/run)
Serveur Local (Node.js ou Dart)
    ↓ (spawn process isolé)
Dart SDK (sandbox avec timeout)
    ↓
Résultat JSON (stdout/stderr)
    ↓ (HTTP Response)
Navigateur → Affichage
```

## 📈 Progression Utilisateur

La progression est sauvegardée dans `localStorage` :

```typescript
interface UserProgress {
  completedChapters: number[];     // IDs des chapitres lus
  completedExercises: string[];    // IDs des exercices réussis
  currentChapter: number;          // Chapitre en cours
  lastActivity: Date;              // Dernière activité
}
```

## 🧪 Tests

Tests implémentés :
- ✅ Build TypeScript sans erreur
- ✅ Navigation entre pages
- ✅ Chargement du Markdown
- ✅ Simulation d'exécution de code
- ✅ Sauvegarde locale de la progression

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
- [x] Page Exercices avec éditeur Monaco
- [x] Système de progression localStorage
- [x] Build production fonctionnel

### Phase 4 — À venir
- [ ] Runner Dart réel (backend local)
- [ ] Labs avancés (debugging, API, fichiers)
- [ ] Plus d'exercices (50+)
- [ ] Système d'indices progressifs
- [ ] Export de la progression
- [ ] Thèmes personnalisables
- [ ] Mode sombre/clair amélioré

## 🐛 Limitations Connues

1. **Runner simulé** : Le code Dart n'est pas vraiment compilé/exécuté
2. **Exercices limités** : Seulement 5 exercices pour le MVP
3. **Pas de backend** : Impossible d'exécuter du vrai code Dart sans serveur
4. **Progression locale** : Perdue si on change de navigateur/appareil
5. **Pas de quiz interactifs** : Quiz uniquement dans le Markdown pour l'instant

## 🤝 Contribution

Ce projet est avant tout personnel mais peut être ouvert plus tard.

## 📄 Licence

À définir.

---

**DartLab v1.0** — Apprendre Dart en pratiquant réellement.

**Stack** : React 19 + TypeScript + Vite + Tailwind CSS 4  
**Cours** : 3259 lignes, 28 chapitres, 5 exercices  
**Statut** : MVP fonctionnel ✅

**Dernière mise à jour** : $(date +%Y-%m-%d)
