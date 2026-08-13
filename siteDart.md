# MISSION

Tu es un ingénieur logiciel senior spécialisé dans les plateformes éducatives interactives, les applications web modernes, les systèmes d'exercices de programmation et les interfaces pédagogiques.

Je veux transformer mon cours complet de Dart, présent dans le fichier :

cours_dart_complet.md

en une véritable plateforme web interactive d'apprentissage et de pratique du langage Dart.

Le fichier Markdown est la SOURCE PÉDAGOGIQUE PRINCIPALE du projet.

Tu dois d'abord analyser profondément son contenu, sa structure, ses chapitres, ses concepts, ses exercices et sa progression avant de concevoir l'application.

NE SUPPOSE PAS le contenu du cours.
LIS réellement le fichier Markdown présent dans le projet.

==================================================
1. VISION DU PRODUIT
==================================================

Je veux une plateforme personnelle permettant d'apprendre Dart de manière active.

L'utilisateur ne doit pas seulement lire un cours.

Il doit pouvoir :

- apprendre une notion ;
- voir des exemples ;
- tester du code ;
- résoudre des exercices ;
- recevoir une correction immédiate ;
- obtenir des indices ;
- recommencer ;
- corriger ses erreurs ;
- progresser dans un parcours ;
- débloquer progressivement de nouveaux challenges ;
- suivre ses performances ;
- pratiquer dans des environnements ressemblant à de vrais labs informatiques.

L'objectif principal est :

APPRENDRE → PRATIQUER → SE TROMPER → COMPRENDRE → CORRIGER → MAÎTRISER.

L'application doit donc être conçue comme une plateforme d'entraînement, pas comme un simple site documentaire.

==================================================
2. SOURCE DE VÉRITÉ
==================================================

Le fichier :

cours_dart_complet.md

est la source pédagogique principale.

Analyse-le et transforme sa structure en données exploitables par l'application.

Par exemple :

Chapitre
    ↓
Section
    ↓
Concept
    ↓
Explication
    ↓
Exemples
    ↓
Exercices
    ↓
Quiz
    ↓
Lab
    ↓
Évaluation

Ne duplique pas inutilement le contenu du Markdown dans plusieurs endroits.

Si possible, conçois le système de manière à pouvoir modifier le cours Markdown plus tard et mettre à jour le contenu de l'application.

==================================================
3. TYPE D'APPLICATION
==================================================

Construis une véritable application web interactive.

Elle doit fonctionner correctement sur :

- ordinateur ;
- tablette ;
- mobile.

Priorité :

DESKTOP + MOBILE.

L'interface doit être responsive.

==================================================
4. EXPÉRIENCE UTILISATEUR
==================================================

L'expérience doit s'inspirer des meilleures plateformes modernes d'apprentissage interactif et des environnements de pratique technique.

Inspiration fonctionnelle :

- plateformes d'apprentissage du code ;
- coding challenges ;
- CTF/labs ;
- plateformes de quiz ;
- environnements de documentation interactive ;
- plateformes de formation technique.

Mais NE COPIE PAS visuellement une plateforme existante.

Crée une identité visuelle originale.

L'application doit être :

- moderne ;
- professionnelle ;
- claire ;
- rapide ;
- immersive ;
- orientée développeur ;
- agréable à utiliser pendant plusieurs heures.

Évite les interfaces enfantines.

Je veux une esthétique proche d'un environnement de développement moderne.

==================================================
5. STRUCTURE PRINCIPALE
==================================================

Créer au minimum les pages/modules suivants :

### Dashboard

Afficher :

- progression globale ;
- niveau actuel ;
- chapitres terminés ;
- exercices réussis ;
- exercices échoués ;
- séries de réussite ;
- temps de pratique ;
- compétences maîtrisées ;
- prochain objectif ;
- activité récente.

### Cours

Afficher le contenu du Markdown sous une forme structurée.

Navigation :

Cours
  ↓
Chapitre
  ↓
Section
  ↓
Concept

Possibilité de :

- marquer comme lu ;
- revenir à la dernière position ;
- rechercher dans le cours ;
- naviguer entre les chapitres ;
- voir les exercices liés à la notion.

### Exercices

Créer une interface dédiée aux exercices.

Chaque exercice doit avoir :

- titre ;
- difficulté ;
- concept testé ;
- objectif ;
- énoncé ;
- exemples ;
- contraintes ;
- éditeur de code ;
- bouton Exécuter ;
- bouton Soumettre ;
- résultats ;
- erreurs ;
- tests ;
- indices ;
- solution après plusieurs tentatives si configuré.

### Labs

Créer une section spécifique "Labs".

Les labs doivent être plus complexes que les exercices classiques.

Ils doivent simuler des problèmes réels de programmation.

Exemples :

- corriger un programme cassé ;
- analyser une erreur ;
- compléter une fonctionnalité ;
- manipuler des fichiers ;
- travailler avec JSON ;
- utiliser une API ;
- résoudre un problème algorithmique ;
- améliorer du code existant ;
- refactoriser un programme.

### Quiz

Créer des quiz interactifs.

Types :

- QCM ;
- vrai/faux ;
- prédiction de sortie ;
- trouver l'erreur ;
- compléter du code ;
- choisir la bonne approche.

Correction immédiate avec explication.

### Challenges

Créer une section permettant de pratiquer librement.

Filtres :

- difficulté ;
- chapitre ;
- concept ;
- type ;
- temps estimé ;
- statut ;
- réussi/non réussi.

==================================================
6. TYPES D'EXERCICES
==================================================

Ne crée surtout pas uniquement des QCM.

La plateforme doit proposer plusieurs catégories.

### Type 1 : QCM

Exemple :

Quel est le résultat de ce code ?

### Type 2 : Prédiction de sortie

Afficher du code Dart.

L'utilisateur doit prédire le résultat.

### Type 3 : Code à compléter

Afficher :

```dart
int addition(int a, int b) {
    // TODO
}
