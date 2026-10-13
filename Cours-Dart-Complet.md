---
title: "Apprendre Dart de Zéro à un Niveau Solide"
subtitle: "Manuel complet et progressif — édition Dart 3.13 (2026)"
author: "HackSam"
lang: fr
toc: true
toc-depth: 3
geometry: margin=2.5cm
fontsize: 11pt
colorlinks: true
---

\newpage

# Apprendre Dart de Zéro à un Niveau Solide

**Manuel complet et progressif — édition Dart 3.13 (2026)**

> Ce document est écrit pour être exporté en PDF (par exemple avec Pandoc : `pandoc Cours-Dart-Complet.md -o Cours-Dart.pdf --toc --pdf-engine=xelatex`). Chaque chapitre commence sur une nouvelle page (`\newpage`) et la page de garde ci-dessus génère un titre au format livre. Si ton export ne supporte pas `\newpage` (LaTeX), tu peux le remplacer par `---` sans perdre le contenu.

## Comment ce manuel est construit

Pour chaque notion : le problème qu'elle résout → l'idée expliquée simplement → la syntaxe → un exemple minimal commenté → un exemple réaliste → les erreurs fréquentes → les mauvaises pratiques → une section **SOUS LE CAPOT** quand c'est pertinent (mémoire, stack/heap, event loop, dispatch...) → des exercices dans **« À toi de jouer »** → une **« Correction »** séparée → un résumé.

Chaque niveau se termine par un **quiz noté sur 20**, réponses en fin de section.

## Table des matières

**NIVEAU 0 — Environnement et fonctionnement**
- Chapitre 1 : Introduction à Dart
- Chapitre 2 : Installation et configuration
- Chapitre 3 : Premier programme

**NIVEAU 1 : Fondamentaux**
- Chapitre 4 : Variables et types
- Chapitre 5 : Opérateurs
- Chapitre 6 : Conditions
- Chapitre 7 : Boucles

**NIVEAU 2 : Programmation structurée**
- Chapitre 8 : Fonctions
- Chapitre 9 : Collections
- Chapitre 10 : Strings
- Chapitre 11 : Null Safety (approfondi)

**NIVEAU 3 : Programmation orientée objet**
- Chapitre 12 : Classes et objets
- Chapitre 13 : Héritage et polymorphisme
- Chapitre 14 : Interfaces, mixins et class modifiers

**NIVEAU 4 : Fonctionnalités modernes**
- Chapitre 15 : Generics
- Chapitre 16 : Extensions
- Chapitre 17 : Enums, Records et Patterns

**NIVEAU 5 : Programmation asynchrone**
- Chapitre 18 : Future et async/await
- Chapitre 19 : Stream

**NIVEAU 6 : Gestion des erreurs**
- Chapitre 20 : Exceptions

**NIVEAU 7 : Fichiers et système**
- Chapitre 21 : Fichiers et arguments
- Chapitre 22 : JSON

**NIVEAU 8 : Packages et dépendances**
- Chapitre 23 : pub et pubspec.yaml

**NIVEAU 9 : Tests**
- Chapitre 24 : Tests unitaires

**NIVEAU 10 : Architecture et bonnes pratiques**
- Chapitre 25 : Architecture et principes
- Chapitre 26 : Débogage

**NIVEAU 11 : Algorithmes et structures de données**
- Chapitre 27 : Complexité, structures et tri

**NIVEAU 12 : Projets pratiques**
- Chapitre 28 : Trois projets complets et la suite

\newpage
# CHAPITRE 1 : INTRODUCTION À DART

> Base : Dart 3.13 (dernière version stable au moment de la rédaction).

## 1.1 Qu'est-ce que Dart ?

### Le problème que Dart cherche à résoudre

Google faisait tourner des applications web complexes (Gmail, Google Ads) en JavaScript. À grande échelle, cela posait des problèmes concrets :

- **Typage faible** : une erreur de type n'est découverte qu'à l'exécution, parfois en production.
- **Outillage limité** : autocomplétion et refactorisation peu fiables sur de très gros projets.
- **Incohérences entre moteurs JS** : un même code pouvait se comporter différemment selon le navigateur.
- **Maintenabilité** : difficile de faire évoluer une base de code de plusieurs millions de lignes sans filet de sécurité.

### La solution Dart

Dart (annoncé par Google en 2011) est un langage **orienté objet, à typage statique fort avec inférence**. « Statique » veut dire que le type d'une variable est fixé et vérifié **avant** l'exécution — c'est justement ce qui manquait à l'équipe qui a créé le langage.

### À quoi sert Dart aujourd'hui ?

- **Flutter** — son usage le plus connu : applications mobile, web, desktop depuis une seule base de code.
- **Scripts et outils en ligne de commande (CLI)** — c'est ce qu'on va pratiquer dans tout ce cours.
- **Backends et serveurs** (frameworks comme Shelf, Dart Frog).
- **Automatisation et traitement de données**, comme n'importe quel langage généraliste.

### Différence entre Dart et Flutter

| | Dart | Flutter |
|---|---|---|
| Nature | Un **langage de programmation** | Un **framework** (bibliothèque + outils) |
| Rôle | Définit la syntaxe, les types, la façon dont le code s'exécute | Fournit des widgets pour construire des interfaces graphiques |
| Dépendance | Existe indépendamment de Flutter | Écrit en Dart, a besoin du Dart SDK |
| Analogie | Le français, la langue | Un roman écrit en français : une œuvre qui utilise la langue |

Tu peux écrire du Dart pur toute ta vie sans jamais toucher Flutter — c'est exactement ce qu'on fait du Niveau 0 au Niveau 11 : tout tourne dans un terminal. Le Niveau 12 fera le pont vers Flutter.

## 1.2 Pourquoi apprendre Dart ?

1. **Pour Flutter**, si l'objectif est le multiplateforme mobile/desktop/web.
2. **Pour le web**, Dart peut être compilé en JavaScript optimisé ou en WebAssembly.
3. **Pour le backend**, avec des frameworks comme Shelf.
4. **Pour les scripts**, Dart est solide pour automatiser des tâches.
5. **Pour la pédagogie** : la syntaxe est claire, proche de Java/C#/TypeScript, ce qui en fait un bon langage pour construire de vraies bases en programmation structurée et orientée objet — utile aussi pour la data science et la cybersécurité, où comprendre le typage statique et la gestion mémoire aide à raisonner sur n'importe quel autre langage ensuite.

## 1.3 Le Dart SDK — la boîte à outils complète

**Le problème.** Pour écrire, vérifier, formater, tester et exécuter du code, il faut plusieurs outils distincts. Les avoir séparés serait pénible à installer et à maintenir en cohérence les uns avec les autres.

**La solution.** Le **SDK (Software Development Kit)** regroupe en une seule installation :
- le compilateur (JIT **et** AOT — détaillé en 1.7) ;
- l'analyseur statique (`dart analyze`) ;
- le formateur (`dart format`) ;
- le gestionnaire de paquets (`pub`) ;
- le lanceur de tests (`dart test`) ;
- les bibliothèques standard (`dart:core`, `dart:io`, `dart:async`, `dart:convert`...).

## 1.4 SOUS LE CAPOT — Compilateur, interpréteur et runtime

Ces trois mots sont souvent confondus. Cette confusion empêche de comprendre ce qui se passe réellement quand on lance un programme — clarifions-les une fois pour toutes.

- **Compilateur** : un programme qui **traduit** ton code source vers une autre forme, *avant* l'exécution. Il ne fait que traduire, il n'exécute rien lui-même.
- **Interpréteur** : un programme qui **lit et exécute** le code source directement, sans produire de fichier séparé au préalable.
- **Runtime** : l'environnement qui **prend en charge l'exécution réelle** : gestion de la mémoire, garbage collector, bibliothèques de base chargées. Même un programme déjà compilé a besoin d'un runtime minimal pour tourner.

**Particularité de Dart : il possède un compilateur JIT *et* un compilateur AOT**, plus un runtime (la VM Dart) qui prend en charge l'exécution dans les deux cas. Ce n'est ni un langage "purement interprété", ni "purement compilé".

## 1.5 JIT et AOT — comment Dart combine les deux

**Le problème que ça résout.** En développement, tu veux modifier ton code et voir le résultat immédiatement, sans attendre une longue compilation à chaque fois. En production, tu veux au contraire un programme qui démarre et s'exécute le plus vite possible. Un seul mode de compilation ne satisfait pas ces deux besoins en même temps.

- **JIT (Just-In-Time)** : le code est compilé **au moment de l'exécution**, morceau par morceau, et la VM peut même ré-optimiser à chaud les portions les plus utilisées.
  - ✅ démarrage du cycle de développement rapide, hot reload possible
  - ❌ légère latence de "chauffe" au tout premier lancement
- **AOT (Ahead-Of-Time)** : le code est compilé **une fois pour toutes, avant** l'exécution, directement en code machine natif pour l'architecture cible.
  - ✅ démarrage instantané, performance prévisible, pas besoin du SDK pour exécuter le résultat
  - ❌ chaque modification du code source oblige à recompiler entièrement

**Concrètement dans Dart :**
- `dart run main.dart` → compilateur **JIT** via la VM Dart. Pour le développement.
- `dart compile exe main.dart` → compilateur **AOT**, exécutable natif autonome. Pour la livraison.

## 1.6 SOUS LE CAPOT — que se passe-t-il avec `dart run main.dart` ?

1. Le SDK localise `main.dart` et vérifie qu'une fonction `main()` existe.
2. La **VM Dart** (runtime écrit en C++) démarre.
3. Le code source est **parsé** (analysé syntaxiquement) puis transformé en une représentation intermédiaire interne.
4. La VM compile **en JIT**, au fur et à mesure, directement en mémoire — **aucun fichier binaire n'est écrit sur le disque**.
5. Le **garbage collector** de la VM est actif dès le départ : il gère automatiquement la mémoire de tes objets.
6. `main()` s'exécute, le résultat s'affiche dans le terminal.
7. La VM s'arrête à la fin de `main()`.

## 1.7 SOUS LE CAPOT — que se passe-t-il avec `dart compile exe main.dart` ?

1. Le compilateur AOT lit tout ton programme **et ses dépendances**.
2. Il effectue une **analyse statique complète** (types, appels réellement utilisés).
3. Il traduit tout cela en **code machine natif**, spécifique au CPU et à l'OS de compilation (ex. x64 Linux).
4. Il **embarque un petit runtime minimal** (notamment pour le garbage collector) directement dans le fichier produit.
5. Résultat : un **exécutable unique et autonome**, qui n'a plus besoin du Dart SDK pour tourner sur une machine de même architecture/OS.

**Différence essentielle avec `dart run` :** ici, un vrai fichier binaire est produit sur le disque *avant* toute exécution ; toute modification du code oblige à relancer la compilation en entier.

## 1.8 Code source, code machine, exécutable

| Niveau | Définition | Exemple |
|---|---|---|
| **Code source** | Texte lisible par un humain | `main.dart` |
| **Représentation intermédiaire** | Forme interne utilisée par le compilateur pour analyser/optimiser | interne à la VM |
| **Code machine** | Instructions binaires exécutées directement par un CPU précis | produit par `dart compile exe` |
| **Exécutable** | Fichier contenant du code machine, prêt à être lancé par l'OS | le fichier généré par `dart compile exe main.dart` |

Contrairement à Java (bytecode standardisé exécuté par la JVM sur n'importe quelle plateforme), Dart en AOT saute directement au code machine natif : l'exécutable produit est donc spécifique à l'OS et à l'architecture de compilation.

## 1.9 Programme, système d'exploitation, CPU — la chaîne complète

1. Tu tapes une commande dans le **terminal**, qui dialogue avec le **shell**.
2. L'**OS** (Linux) reçoit la demande, localise le fichier exécutable, vérifie les droits.
3. L'OS demande au **CPU** de commencer à exécuter les instructions, et alloue de la **mémoire (RAM)** au processus.
4. Le runtime Dart embarqué (garbage collector, isolates) prend le relais pendant l'exécution.
5. À la fin de `main()`, le processus se ferme et l'OS récupère la mémoire.

Ce circuit est le même pour tout programme natif (C, Rust, Go...). En AOT, Dart rejoint cette catégorie. En JIT, c'est la **VM Dart elle-même** qui est le "programme" lancé par l'OS ; c'est elle qui interprète/compile ton fichier `.dart` à la volée.

---

## Exercices — Chapitre 1

### À toi de jouer

**Facile.** En tes propres mots (deux ou trois phrases), explique la différence entre Dart et Flutter à quelqu'un qui ne connaît ni l'un ni l'autre.

**Facile.** Cite deux usages de Dart qui n'ont *rien à voir* avec Flutter.

**Intermédiaire.** Explique pourquoi Dart a besoin de *deux* compilateurs (JIT et AOT) plutôt qu'un seul. Quel problème concret cela résout-il ?

**Difficile.** Un exécutable produit par `dart compile exe` sur ta machine Linux x64 — peux-tu le donner à un ami qui a un Mac Apple Silicon (ARM64) et qu'il l'exécute directement ? Justifie avec ce que tu as appris en 1.7 et 1.8.

**Réflexion.** Si `dart run` ne produit aucun fichier sur le disque, où « vit » le code compilé pendant que le programme tourne ?

### Correction

**Facile 1.** Exemple de bonne réponse : *Dart est un langage de programmation — comme le français est une langue. Flutter est un framework écrit en Dart qui sert à construire des interfaces graphiques — comme un roman est une œuvre écrite en français. On peut écrire du Dart sans jamais utiliser Flutter.*

**Facile 2.** Par exemple : scripts/outils en ligne de commande, et backends serveur (avec Shelf ou Dart Frog).

**Intermédiaire.** Le JIT sert le développement (itération rapide, hot reload) ; l'AOT sert la production (démarrage instantané, performance prévisible). Un seul mode ne peut pas satisfaire les deux besoins à la fois : soit tu sacrifies la vitesse d'itération, soit tu sacrifies la performance en production.

**Difficile.** Non. En AOT, Dart produit du **code machine natif**, spécifique à l'OS et à l'architecture de compilation (ici x64 Linux). Un exécutable compilé pour x64 Linux ne peut pas s'exécuter tel quel sur ARM64 macOS — il faudrait recompiler depuis le code source sur une machine Mac ARM64 (ou utiliser une compilation croisée si l'outil le permet).

**Réflexion.** En mémoire (RAM), à l'intérieur du processus de la VM Dart — rien n'est jamais écrit sur le disque durant un `dart run`.

---

# CHAPITRE 2 — INSTALLATION ET CONFIGURATION

## 2.1 Installer le Dart SDK sur Linux

```bash
# 1. Mettre à jour l'index des paquets et installer le support HTTPS
sudo apt-get update
sudo apt-get install apt-transport-https

# 2. Récupérer et ajouter la clé GPG de Google
wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub \
  | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg

# 3. Ajouter le dépôt Dart
echo 'deb [signed-by=/usr/share/keyrings/dart.gpg arch=amd64] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main' \
  | sudo tee /etc/apt/sources.list.d/dart_stable.list

# 4. Installer
sudo apt-get update
sudo apt-get install dart
```

Remplace `arch=amd64` par `armhf`, `arm64` ou `riscv64` selon ton processeur. Pour mettre à jour plus tard, relance simplement `sudo apt-get update && sudo apt-get install dart`.

### Vérifier l'installation

```bash
dart --version
```

## 2.2 Les commandes essentielles du SDK

Pour chaque commande : ce qu'elle fait, pourquoi elle existe, quand l'utiliser, un exemple, le résultat attendu, une erreur fréquente.

### `dart --version`
- **Fait** : affiche la version du SDK installé.
- **Pourquoi** : vérifier que Dart est installé, et connaître sa version — certaines fonctionnalités du langage (records, patterns, class modifiers...) dépendent de la version du SDK.
- **Quand** : en tout premier, et chaque fois qu'un comportement semble incohérent avec ce que tu lis dans la documentation.
- **Exemple** : `dart --version`
- **Résultat** : `Dart SDK version: 3.13.x (stable) ...`
- **Erreur fréquente** : `command not found: dart` → le SDK n'est pas installé, ou son dossier `bin/` n'est pas dans le `PATH`.

### `dart --help`
- **Fait** : liste toutes les commandes disponibles avec une courte description.
- **Pourquoi** : point d'entrée pour découvrir l'outil sans quitter le terminal.
- **Quand** : dès que tu ne te souviens plus d'une commande ou de ses options.
- **Exemple** : `dart --help` puis `dart help run` pour l'aide ciblée d'une sous-commande.
- **Résultat** : une liste de sous-commandes (`run`, `create`, `analyze`, `test`, `compile`, `pub`...).
- **Erreur fréquente** : chercher l'aide d'une sous-commande avec `dart run --help` en pensant que c'est différent de `dart help run` — les deux fonctionnent, autant retenir la syntaxe la plus intuitive pour toi.

### `dart create`
- **Fait** : génère la structure d'un nouveau projet (dossiers, `pubspec.yaml`, fichier d'exemple).
- **Pourquoi** : éviter de créer manuellement tous les fichiers de configuration nécessaires.
- **Quand** : au tout début d'un nouveau projet.
- **Exemple** : `dart create mon_projet`
- **Résultat** : un dossier `mon_projet/` avec `pubspec.yaml`, `bin/mon_projet.dart`, `lib/`, `test/`, `analysis_options.yaml`.
- **Erreur fréquente** : nommer le projet avec des majuscules ou des espaces — les conventions Dart imposent le `snake_case` (ex. `mon_projet`, pas `MonProjet` ni `mon projet`).

### `dart run`
- **Fait** : compile en JIT et exécute un programme Dart.
- **Pourquoi** : c'est la commande utilisée 95 % du temps pendant le développement.
- **Quand** : pour tester ton code à chaque modification.
- **Exemple** : `dart run bin/mon_projet.dart` (ou `dart run` seul, si la structure du projet est standard).
- **Résultat** : la sortie de ton programme s'affiche dans le terminal.
- **Erreur fréquente** : oublier la fonction `main()`, ou lui donner un autre nom → `Error: No 'main' method found`.

### `dart analyze`
- **Fait** : analyse statiquement le code (sans l'exécuter) pour détecter erreurs de type, variables inutilisées, style non conforme.
- **Pourquoi** : détecter des bugs *avant* l'exécution, gratuitement, sans écrire le moindre test.
- **Quand** : régulièrement pendant le développement, systématiquement avant un commit.
- **Exemple** : `dart analyze`
- **Résultat** : `No issues found!`, ou une liste d'avertissements/erreurs avec fichier et numéro de ligne.
- **Erreur fréquente** : ignorer les *warnings* en pensant qu'ils ne comptent pas — beaucoup révèlent de vrais bugs (variable jamais utilisée, cas `null` non géré...).

### `dart format`
- **Fait** : reformate automatiquement le code selon le style officiel Dart.
- **Pourquoi** : uniformiser le style dans toute la communauté Dart/Flutter, sans débat de style entre développeurs.
- **Quand** : avant chaque commit ; beaucoup configurent VS Code pour le faire automatiquement à la sauvegarde (voir 2.3).
- **Exemple** : `dart format .` (le point cible le dossier courant).
- **Résultat** : la liste des fichiers reformatés (rien si déjà conforme).
- **Erreur fréquente** : croire que `dart format` corrige des erreurs de logique — non, il ne touche qu'à la mise en forme (indentation, espaces, retours à la ligne).

### `dart test`
- **Fait** : exécute les tests automatisés du projet, situés dans le dossier `test/`.
- **Pourquoi** : vérifier que le code se comporte comme prévu, de façon reproductible et automatisable — approfondi au Niveau 9.
- **Quand** : après chaque fonctionnalité ajoutée.
- **Exemple** : `dart test`
- **Résultat** : `All tests passed!`, ou le détail des tests échoués avec la ligne concernée.
- **Erreur fréquente** : lancer `dart test` sans avoir ajouté `package:test` en dépendance de développement → erreur de résolution de paquet.

### `dart compile`
- **Fait** : compile en AOT vers différentes cibles (`exe`, `js`, `wasm`, `aot-snapshot`...).
- **Pourquoi** : produire un artefact prêt pour la production.
- **Quand** : quand ton programme est prêt à être livré ou distribué.
- **Exemple** : `dart compile exe bin/mon_projet.dart -o mon_programme`
- **Résultat** : un fichier exécutable `mon_programme` dans le dossier courant.
- **Erreur fréquente** : oublier `-o nom_de_sortie`, ou essayer d'exécuter le binaire produit sur un OS/architecture différent de celui de la compilation (voir 1.7-1.8).

### `dart pub`
- **Fait** : commande « parapluie » pour tout ce qui touche aux paquets (dépendances externes).
- **Pourquoi** : gérer proprement les bibliothèques tierces sans tout installer/versionner à la main.
- **Quand** : dès qu'un projet a des dépendances.
- **Exemple** : `dart pub get`
- **Résultat** : dépend de la sous-commande utilisée (voir ci-dessous).
- **Erreur fréquente** : taper `dart pub` seul en pensant que ça installe quelque chose → ça n'affiche que l'aide, il faut une sous-commande.

### `dart pub get`
- **Fait** : télécharge et installe les dépendances listées dans `pubspec.yaml`, génère `pubspec.lock`.
- **Pourquoi** : synchroniser l'environnement local avec ce que le projet déclare avoir besoin.
- **Quand** : juste après avoir cloné un projet, ou après avoir modifié `pubspec.yaml` à la main.
- **Exemple** : `dart pub get`
- **Résultat** : `Got dependencies!`, dossier `.dart_tool/` mis à jour.
- **Erreur fréquente** : modifier `pubspec.yaml` puis oublier de relancer `dart pub get` → le SDK continue d'utiliser les anciennes versions verrouillées.

### `dart pub add`
- **Fait** : ajoute une dépendance à `pubspec.yaml` et l'installe en une seule commande.
- **Pourquoi** : éviter de chercher manuellement le nom exact et la version compatible dans le fichier YAML.
- **Quand** : dès que tu veux utiliser un nouveau paquet (ex. `http`).
- **Exemple** : `dart pub add http`
- **Résultat** : la ligne `http: ^x.y.z` apparaît automatiquement dans `pubspec.yaml`.
- **Erreur fréquente** : faute de frappe dans le nom du paquet → `Package not found`.

### `dart pub remove`
- **Fait** : retire une dépendance de `pubspec.yaml` et la désinstalle.
- **Pourquoi** : garder le projet propre, sans dépendances inutilisées.
- **Quand** : quand un paquet n'est plus utilisé dans le code.
- **Exemple** : `dart pub remove http`
- **Résultat** : la ligne disparaît de `pubspec.yaml`, `pubspec.lock` est régénéré.
- **Erreur fréquente** : retirer un paquet encore importé quelque part → `dart analyze` signalera des imports introuvables.

### `dart pub outdated`
- **Fait** : compare les versions installées avec les versions les plus récentes disponibles.
- **Pourquoi** : garder un projet à jour, anticiper les migrations.
- **Quand** : périodiquement, ou avant une mise à jour de dépendances.
- **Exemple** : `dart pub outdated`
- **Résultat** : un tableau comparant version actuelle, version compatible la plus récente, et dernière version publiée.
- **Erreur fréquente** : mettre à jour aveuglément vers la dernière version sans lire le changelog → risque de « breaking changes ».

## 2.3 Configurer VS Code

### Extensions recommandées

1. **Dart** (par Dart Code) — obligatoire.
2. **Flutter** — optionnel, seulement à partir du Niveau 12.

### Configuration utile (`settings.json`)

```json
{
  "dart.lineLength": 80,
  "editor.formatOnSave": true,
  "dart.checkForSdkUpdates": true
}
```

`editor.formatOnSave` applique automatiquement `dart format` à chaque sauvegarde — évite d'y penser manuellement et garde un diff Git propre (pas de bruit de mise en forme mélangé aux vrais changements).

### Le débogueur intégré

VS Code détecte automatiquement `main()` dans un fichier Dart : un lien **Run** apparaît juste au-dessus. **F5** lance avec le débogueur attaché (points d'arrêt, inspection de variables) — approfondi au Niveau 10 (Debugging).

---

## Exercices — Chapitre 2

### À toi de jouer

**Facile.** Installe le SDK, puis affiche sa version.

**Facile.** Crée un projet nommé `terminal_lab` avec `dart create`, puis liste son contenu (`ls`).

**Intermédiaire.** Dans `terminal_lab`, ajoute la dépendance `http`, puis regarde comment `pubspec.yaml` a changé. Retire ensuite cette dépendance et vérifie à nouveau le fichier.

**Intermédiaire.** Ajoute volontairement une variable jamais utilisée dans le `main()` de `terminal_lab` (tu verras la syntaxe précise des variables au Niveau 1 — essaie juste `var x = 5;`) puis lance `dart analyze`. Que remarques-tu ?

**Réflexion.** Pourquoi `dart pub get` régénère-t-il `pubspec.lock`, alors que toi tu n'as modifié que `pubspec.yaml` ?

### Correction

**Facile 1.** `dart --version` → par exemple `Dart SDK version: 3.13.x (stable) ...` (la version exacte dépend de ce qui est installé chez toi).

**Facile 2.**
```bash
dart create terminal_lab
cd terminal_lab
ls
```
Tu dois voir `pubspec.yaml`, `bin/`, `lib/`, `test/`, `analysis_options.yaml`.

**Intermédiaire 1.**
```bash
dart pub add http
```
Une ligne `http: ^x.y.z` apparaît sous `dependencies:` dans `pubspec.yaml`.
```bash
dart pub remove http
```
La ligne disparaît, et `pubspec.lock` est régénéré sans cette dépendance.

**Intermédiaire 2.** `dart analyze` doit signaler un avertissement du type *"The value of the local variable 'x' isn't used"* — c'est exactement le rôle de l'analyse statique : repérer ce genre de problème sans jamais exécuter le programme.

**Réflexion.** `pubspec.yaml` déclare des *contraintes* de version (ex. `^1.1.0`, « n'importe quelle version 1.x compatible »). `pubspec.lock` fige les versions **exactes** réellement installées, pour que toi et tes collègues (ou toi dans six mois) obteniez toujours le même résultat. Toute modification des contraintes doit donc se répercuter dans le fichier verrouillé.

---

# CHAPITRE 3 — PREMIER PROGRAMME

## 3.1 Structure d'un programme Dart

```dart
// bin/hello_dart.dart

void main() {
  print('Bonjour Dart !');
}
```

### Explication ligne par ligne

- `void main()` : `main` est le **point d'entrée obligatoire** de tout programme Dart exécutable — la toute première fonction appelée. `void` signifie qu'elle ne retourne aucune valeur.
- `{` ouvre le bloc de code de la fonction.
- `print('Bonjour Dart !');` : `print` est une fonction de `dart:core` (importée automatiquement, voir 3.4) qui écrit du texte suivi d'un retour à la ligne dans la sortie standard. Le `;` termine l'instruction — Dart, comme C ou Java, exige un point-virgule à la fin de chaque instruction.
- `}` ferme le bloc.

## 3.2 Exécuter ton programme

### Depuis le terminal

```bash
dart run bin/hello_dart.dart
```

### Depuis VS Code

Ouvre `bin/hello_dart.dart`, clique sur **Run** au-dessus de `void main()`, ou utilise **F5** pour lancer avec le débogueur (voir 2.3).

## 3.3 Compiler en exécutable

```bash
dart compile exe bin/hello_dart.dart -o hello_dart
./hello_dart
```

**Différence avec `dart run`** (détaillée en 1.5-1.7) :

| | `dart run` | `dart compile exe` |
|---|---|---|
| Compilation | JIT | AOT |
| Fichier produit sur le disque | Aucun | Un exécutable natif |
| Vitesse de démarrage | Un peu plus lente (compile à la volée) | Quasi instantanée |
| Besoin du SDK pour exécuter | Oui | Non |
| Idéal pour | Développement, itération rapide | Livraison, production |
| Portabilité du résultat | N/A (passe par la VM) | Spécifique à l'OS/architecture de compilation |

## 3.4 Les imports

```dart
import 'dart:math';                        // bibliothèque standard du langage
import 'package:http/http.dart' as http;   // paquet externe (après dart pub add http)
import 'utils.dart';                       // fichier local du même projet
```

**Pourquoi ça existe.** Par défaut, seul `dart:core` est disponible automatiquement — c'est là que vivent `print`, `String`, `int`, `List`... Toute autre fonctionnalité doit être explicitement importée. Cela évite de charger inutilement du code, et rend visible, dès le haut du fichier, de quoi ton programme dépend réellement.

## 3.5 Les commentaires

```dart
// Commentaire sur une ligne

/*
  Commentaire
  sur plusieurs lignes
*/

/// Documentation pour une fonction
/// (apparaît dans la documentation générée par `dart doc`)
void maFonction() {}
```

Les `//` et `/* */` sont ignorés par le compilateur — ils documentent le code pour les humains. Le `///` est une forme spéciale de commentaire utilisée pour générer une documentation officielle du projet ; on y reviendra au Niveau 10.

---

## Exercices — Chapitre 3

### À toi de jouer

**Facile.** Crée un fichier `hello.dart` qui affiche « Hello, [ton prénom] ! ». Exécute-le.

**Facile.** Affiche trois lignes distinctes avec trois appels à `print`.

**Facile.** Dessine un carré en ASCII avec plusieurs `print` :
```
****
*  *
*  *
****
```

**Intermédiaire.** Compile `hello.dart` en exécutable nommé `hello`. Exécute-le avec `./hello`. Note ce que tu observes sur la vitesse de démarrage par rapport à `dart run hello.dart`.

**Réflexion.** Le fichier compilé `hello` peut-il s'exécuter directement si tu l'envoies par mail à quelqu'un qui n'a jamais installé Dart sur sa machine (même OS/architecture que toi) ? Pourquoi ?

### Correction

**Facile 1.**
```dart
void main() {
  print('Hello, [ton prénom] !');
}
```
```bash
dart run hello.dart
```

**Facile 2.**
```dart
void main() {
  print('Ligne 1');
  print('Ligne 2');
  print('Ligne 3');
}
```

**Facile 3.**
```dart
void main() {
  print('****');
  print('*  *');
  print('*  *');
  print('****');
}
```

**Intermédiaire.**
```bash
dart compile exe hello.dart -o hello
./hello
```
`./hello` démarre plus vite : c'est un exécutable natif AOT, déjà entièrement compilé en code machine, il n'a besoin ni de la VM Dart ni d'une phase de compilation JIT au lancement.

**Réflexion.** Oui — c'est justement l'intérêt de l'AOT : l'exécutable est **autonome**, il embarque le runtime minimal nécessaire (garbage collector inclus). Le destinataire n'a besoin d'installer ni le Dart SDK ni quoi que ce soit d'autre, à condition d'avoir le même OS et la même architecture CPU que la machine où tu as compilé.

---

## Quiz — Niveau 0 (Chapitres 1 à 3) — 20 questions

1. Dart est-il un langage purement compilé, purement interprété, ou les deux selon le contexte ?
2. Quelle est la différence de nature entre Dart et Flutter ?
3. Que produit exactement `dart compile exe` ?
4. Quelle commande télécharge les dépendances listées dans `pubspec.yaml` ?
5. Quelle est la fonction obligatoire dans tout programme Dart exécutable ?
6. JIT signifie quoi, et à quel moment la compilation a-t-elle lieu ?
7. AOT signifie quoi, et à quel moment la compilation a-t-elle lieu ?
8. Que fait `dart analyze`, et intervient-il avant ou après l'exécution ?
9. Quelle commande reformate automatiquement le style du code ?
10. Quelle est la différence entre `dart pub add http` et modifier `pubspec.yaml` à la main puis lancer `dart pub get` ?
11. Un exécutable produit par `dart compile exe` sur Linux peut-il tourner tel quel sur Windows ? Pourquoi ?
12. Quand tu lances `dart run main.dart`, un fichier binaire est-il écrit sur le disque ?
13. Quel rôle joue le garbage collector ?
14. Où sont définies `print`, `String`, `int` par défaut, sans import explicite ?
15. Quelle commande liste toutes les commandes disponibles du SDK ?
16. Pourquoi la commande `dart pub outdated` est-elle utile ?
17. Quelle commande faut-il lancer après avoir cloné un projet Dart existant, avant de pouvoir l'exécuter ?
18. Dans quel dossier se trouve, par convention, le point d'entrée d'un projet créé avec `dart create` ?
19. Cite une situation où `dart run` est préférable à `dart compile exe`.
20. Cite une situation où `dart compile exe` est préférable à `dart run`.

### Réponses au quiz

1. Les deux : JIT pendant le développement (`dart run`), AOT pour la production (`dart compile exe`).
2. Dart est un langage de programmation ; Flutter est un framework écrit en Dart pour construire des interfaces graphiques.
3. Un fichier exécutable natif et autonome, contenant du code machine pour l'OS/l'architecture de compilation.
4. `dart pub get`.
5. `main()`.
6. Just-In-Time : la compilation a lieu **pendant** l'exécution, à la volée.
7. Ahead-Of-Time : la compilation a lieu **avant** l'exécution, en une fois.
8. Il analyse statiquement le code (types, style, erreurs potentielles) **sans l'exécuter**, donc avant tout lancement.
9. `dart format`.
10. Aucune différence fonctionnelle au final, mais `dart pub add` automatise la recherche de la bonne syntaxe/version et lance `pub get` pour toi, en une seule commande.
11. Non — l'exécutable AOT est natif et spécifique à l'OS/l'architecture sur lesquels il a été compilé.
12. Non, rien n'est écrit sur le disque : la VM compile en mémoire, à la volée.
13. Il gère automatiquement l'allocation et la libération de la mémoire utilisée par les objets du programme, sans intervention manuelle du développeur.
14. Dans `dart:core`, importé automatiquement dans tout fichier Dart.
15. `dart --help`.
16. Elle permet de savoir si des dépendances plus récentes existent, pour planifier des mises à jour et éviter de prendre du retard technique.
17. `dart pub get`.
18. `bin/`.
19. Pendant le développement, pour itérer rapidement à chaque modification du code.
20. Pour livrer/distribuer un programme final, avec un démarrage rapide et sans exiger le SDK sur la machine cible.

---

## Résumé du Niveau 0

- Dart est un langage généraliste (pas seulement pour Flutter), créé par Google, à typage statique fort avec inférence.
- Le **SDK** regroupe tous les outils : compilateur, analyseur, formateur, gestionnaire de paquets, testeur.
- Dart combine **JIT** (développement, `dart run`) et **AOT** (production, `dart compile exe`).
- `dart run` ne produit rien sur le disque ; `dart compile exe` produit un exécutable natif et autonome.
- Toute exécution passe par la chaîne **programme → OS → CPU**, avec un runtime qui gère la mémoire pendant que le programme tourne.
- Un projet créé avec `dart create` a une structure standard, avec `bin/<nom>.dart` comme point d'entrée contenant `main()`.

\newpage

# CHAPITRE 4 — VARIABLES ET TYPES

## 4.1 Le problème que les variables résolvent

Un programme a besoin de stocker des données pour les manipuler : le nom d'un utilisateur, un prix, un résultat de calcul. Une **variable** est un nom qui pointe vers une valeur en mémoire, pour pouvoir la retrouver et la modifier plus tard.

## 4.2 Déclarer une variable

### `var` — inférence de type

```dart
var age = 25;      // Dart déduit : int
var nom = 'Alice';  // Dart déduit : String
```

**Comment ça marche.** À la compilation, Dart regarde la valeur affectée et **fige** un type pour la variable — `age` est un `int` pour toujours, tu ne pourras plus lui affecter une `String` ensuite. `var` n'est donc pas l'équivalent de `dynamic` (voir 4.4) : c'est juste un raccourci d'écriture, le typage reste statique et strict.

### Annotation de type explicite

```dart
int age = 25;
String nom = 'Alice';
double prix = 19.99;
bool estActif = true;
```

**Quand l'utiliser plutôt que `var` :** quand le type n'est pas évident à la lecture (ex. retour d'une fonction externe), pour documenter une API publique, ou par préférence d'équipe — Dart n'impose rien, les deux styles sont strictement équivalents une fois compilés.

## 4.3 `final` et `const` — sous le capot

```dart
final now = DateTime.now();  // valeur connue seulement à l'exécution
const pi = 3.14159;          // valeur connue dès la compilation
```

**L'idée.** Les deux empêchent une **réaffectation** après la première valeur. La différence est le *moment* où la valeur doit être connue :
- `final` : la valeur peut dépendre de quelque chose calculé **à l'exécution** (l'heure actuelle, une entrée utilisateur, un appel réseau).
- `const` : la valeur doit être calculable **entièrement à la compilation** — aucune fonction non-const, aucun `DateTime.now()`, rien qui dépende de l'exécution.

```dart
const deuxPi = 2 * pi;      // OK : calcul entièrement compile-time
final maintenant = DateTime.now();  // OK
// const erreur = DateTime.now();   // ERREUR : pas calculable à la compilation
```

**SOUS LE CAPOT.** Une valeur `const` est littéralement inscrite dans le binaire compilé (ou dans le snapshot JIT) — c'est une donnée figée, partagée par toutes les instances identiques (deux listes `const [1, 2]` créées séparément pointent en réalité vers **le même objet** en mémoire, une optimisation appelée *canonicalisation*). Une valeur `final` est un espace mémoire alloué normalement, juste protégé en écriture après la première affectation.

## 4.4 `dynamic` — à utiliser avec prudence

```dart
dynamic variable = 10;
variable = 'maintenant une string';  // Autorisé
```

Avec `dynamic`, le vérificateur de types **abandonne toute vérification à la compilation** sur cette variable — les erreurs de type ne seront découvertes qu'à l'exécution, exactement le problème que Dart cherche à éviter (voir 1.1). Réserve `dynamic` aux cas où le type n'est réellement connaissable qu'à l'exécution (JSON brut avant modélisation, par exemple — Niveau 7).

## 4.5 Les types fondamentaux

| Type | Rôle | Exemple |
|---|---|---|
| `int` | Nombre entier | `int age = 25;` |
| `double` | Nombre décimal (virgule flottante) | `double prix = 19.99;` |
| `num` | Superclasse de `int` et `double` | `num a = 10; num b = 3.14;` |
| `String` | Chaîne de caractères | `String nom = 'Alice';` |
| `bool` | Booléen | `bool actif = true;` |
| `Object` | Superclasse de **tout** en Dart, y compris `int`, `String`... | `Object x = 42;` |
| `dynamic` | Désactive la vérification statique | voir 4.4 |
| `Null` | Le type de la valeur `null` elle-même | rarement utilisé directement |

**Pourquoi `Object` et pas `dynamic` par défaut ?** `Object` reste **typé statiquement** : tu ne peux appeler dessus que les méthodes universelles (`toString()`, `hashCode`...), pas les méthodes spécifiques d'un type sans un cast explicite. `dynamic` te laisse appeler n'importe quoi, au risque d'un crash à l'exécution si la méthode n'existe pas.

## 4.6 Introduction à null safety (approfondi au Chapitre 11)

```dart
int age = 25;
// age = null;  // ERREUR de compilation : int est non-nullable par défaut

int? ageNullable = 25;
ageNullable = null;  // OK, le ? autorise explicitement null
```

Retiens pour l'instant : un type est **non-nullable par défaut** en Dart moderne ; ajouter `?` après le type l'autorise à contenir `null`. Le Chapitre 11 explique en profondeur pourquoi ce choix de conception existe et comment travailler avec.

## 4.7 Conversions de types

```dart
// String → int
int nombre = int.parse('42');           // 42
int? safe = int.tryParse('abc');        // null (pas d'exception)

// String → double
double pi = double.parse('3.14');

// int → String
String texte = (42).toString();          // '42'

// int → double
double d = (5).toDouble();               // 5.0

// double → int
int tronque = (3.7).toInt();             // 3 (tronque, n'arrondit PAS)
int arrondi = (3.7).round();             // 4 (arrondit)
```

**Erreur fréquente.** `int.parse('abc')` **lève une exception** (`FormatException`) plutôt que de retourner une valeur par défaut — c'est voulu : mieux vaut planter bruyamment que continuer avec une donnée invalide silencieuse. Utilise `tryParse` (qui retourne `null` en cas d'échec) dès que l'entrée n'est pas garantie valide.

## 4.8 SOUS LE CAPOT — mémoire, stack et heap

Quand tu écris :
```dart
int age = 25;
String nom = 'Alice';
```

- `age` est un type **valeur** : `25` est stocké directement là où vit la variable (conceptuellement sur la *stack* pour une variable locale — les détails exacts dépendent des optimisations de la VM).
- `nom` est une **référence** : l'objet `String` `'Alice'` est créé sur le **heap** (mémoire dynamique gérée par le garbage collector), et la variable `nom` contient l'adresse de cet objet, pas le texte lui-même.

**Conséquence concrète :** si tu affectes une variable objet à une autre (`var nom2 = nom;`), les deux variables pointent vers **le même objet** en mémoire — ce n'est pas une copie. Modifier l'objet via l'une des deux affecte l'autre. Les types comme `int`, `double`, `bool` se comportent, eux, comme s'ils étaient toujours copiés par valeur (même si en Dart *tout* est en réalité un objet — la VM optimise ce cas courant).

---

## Exercices — Chapitre 4

### À toi de jouer

**Facile.** Déclare une variable `age` (30), une `taille` (1.75), une `nom` ("Bob"), une `estEtudiant` (false) — une fois avec `var`, une fois avec le type explicite.

**Facile.** Que se passe-t-il si tu écris `final x = 5;` puis `x = 6;` juste après ? Teste-le et explique le message d'erreur.

**Intermédiaire.** Calcule l'aire d'un rectangle de largeur 5 et hauteur 3 (utilise `double`), puis affiche le résultat avec interpolation de chaîne (`'$aire'`).

**Intermédiaire.** Parse la chaîne `'123'` en `int`, ajoute 7, reconvertis en `String`, affiche.

**Difficile.** Explique avec tes propres mots pourquoi `const deuxPi = 2 * pi;` fonctionne mais `const maintenant = DateTime.now();` ne compile pas.

**Réflexion.** Deux variables `String` contiennent le même texte `'Alice'`. Si tu modifies le contenu de l'une, l'autre change-t-elle ? Pourquoi (indice : les `String` en Dart sont immuables — aucune méthode ne modifie une `String` existante, elles en créent toujours une nouvelle) ?

### Correction

**Facile 1.**
```dart
var age = 30;
var taille = 1.75;
var nom = 'Bob';
var estEtudiant = false;

int age2 = 30;
double taille2 = 1.75;
String nom2 = 'Bob';
bool estEtudiant2 = false;
```

**Facile 2.** Erreur du type *"The final variable 'x' can only be set once"* — `final` interdit toute réaffectation après la première valeur, contrairement à `var`.

**Intermédiaire 1.**
```dart
void main() {
  double largeur = 5;
  double hauteur = 3;
  double aire = largeur * hauteur;
  print('Aire : $aire');
}
```

**Intermédiaire 2.**
```dart
void main() {
  int nombre = int.parse('123') + 7;
  String resultat = nombre.toString();
  print(resultat);  // 130
}
```

**Difficile.** `pi` est elle-même une constante `const`, donc `2 * pi` peut être entièrement résolu par le compilateur avant l'exécution — c'est une simple opération arithmétique sur des valeurs déjà connues. `DateTime.now()` en revanche **doit** s'exécuter pour connaître l'heure actuelle : sa valeur n'existe pas avant que le programme tourne, donc elle ne peut jamais être `const`, seulement `final`.

**Réflexion.** Non, l'autre ne change pas — mais pas pour la raison qu'on pourrait croire à première vue : ce n'est pas parce que « chaque variable a sa copie », c'est parce que les `String` en Dart sont **immuables**. Aucune opération n'altère une `String` existante ; toute méthode qui semble « modifier » une chaîne (comme `toUpperCase()`) en retourne en réalité une **nouvelle**. Donc même si deux variables référençaient le même objet `String`, il n'y aurait de toute façon aucun moyen de le modifier en place.

---

# CHAPITRE 5 — OPÉRATEURS

## 5.1 Opérateurs arithmétiques

```dart
int a = 10;
int b = 3;

print(a + b);   // 13
print(a - b);   // 7
print(a * b);   // 30
print(a / b);   // 3.3333333333333335 — TOUJOURS un double
print(a ~/ b);  // 3  — division entière
print(a % b);   // 1  — modulo (reste)
print(-a);      // -10
```

**Erreur fréquente.** `a / b` retourne un `double` **même si `a` et `b` sont des `int`** — c'est une source classique de bugs de type quand on s'attend à un `int`. Utilise `~/` si tu veux explicitement une division entière.

## 5.2 Comparaison et égalité

```dart
print(5 == 5);   // true
print(5 != 3);   // true
print(5 > 3);    // true
print(5 < 3);    // false
print(5 >= 5);   // true
print(5 <= 3);   // false
```

**SOUS LE CAPOT.** `==` compare par défaut l'**égalité de référence** pour les objets (est-ce le même objet en mémoire ?), sauf si la classe redéfinit `==` — c'est le cas de `String`, `int`, `double`, qui comparent leur **valeur**. Tu redéfiniras `==` toi-même pour tes propres classes au Chapitre 12.

## 5.3 Opérateurs logiques et évaluation court-circuit

```dart
bool a = true;
bool b = false;

print(a && b);  // false
print(a || b);  // true
print(!a);      // false
```

**SOUS LE CAPOT — court-circuit.** Avec `&&`, si le premier opérande est `false`, Dart **n'évalue jamais** le second : le résultat est déjà déterminé. Idem pour `||` si le premier est `true`.

```dart
bool verifierEtLoguer() {
  print('appelé !');
  return true;
}

false && verifierEtLoguer();  // 'appelé !' n'est JAMAIS affiché
```

C'est une technique volontairement exploitée dans beaucoup de code Dart (ex. `objet?.methode()`, ou `condition && effectuerAction()`), mais ça peut aussi cacher un bug si tu t'attends à ce que la fonction soit toujours appelée.

## 5.4 Opérateurs d'affectation combinés

```dart
int x = 10;
x += 5;  // 15
x -= 3;  // 12
x *= 2;  // 24
x ~/= 2; // 12
x %= 5;  // 2
```

## 5.5 Incrémentation et décrémentation — pré vs post

```dart
int a = 5;
int b = a++;  // b = 5 (valeur AVANT incrémentation), puis a devient 6
int c = 5;
int d = ++c;  // c devient 6 D'ABORD, puis d = 6
```

**L'idée.** `a++` (post-incrément) retourne la valeur **actuelle**, puis incrémente. `++a` (pré-incrément) incrémente **d'abord**, puis retourne la nouvelle valeur. La confusion entre les deux est une source classique de bugs off-by-one.

## 5.6 Opérateur ternaire

```dart
int age = 20;
String statut = age >= 18 ? 'Majeur' : 'Mineur';
```

Équivalent condensé d'un `if`/`else` qui ne fait qu'affecter une valeur — à réserver aux cas simples ; au-delà de deux branches ou d'une logique complexe, un `if`/`else` classique reste plus lisible.

## 5.7 Opérateurs null-safe — le cœur de ce chapitre

```dart
int? age;

// ?? : valeur par défaut si null
int resultat = age ?? 0;         // 0

// ??= : affecte SEULEMENT si la variable est actuellement null
age ??= 10;                       // age devient 10
age ??= 20;                       // ne change rien, age reste 10

// ?. : accès conditionnel — évite un crash si l'objet est null
String? nom;
int? longueur = nom?.length;      // null, pas d'exception

// ! : affirmation non-null — DANGEREUX si tu te trompes
String texte = 'Hello';
int len = texte.length;           // pas besoin de ! ici, texte est non-nullable

String? peutEtreNull;
// int erreur = peutEtreNull.length;  // ERREUR DE COMPILATION (protection)
int risque = peutEtreNull!.length;    // compile, mais PLANTE À L'EXÉCUTION si null
```

**Mauvaise pratique à éviter.** Utiliser `!` « pour faire taire » une erreur de compilation sans être réellement certain que la valeur ne sera jamais `null` — tu déplaces juste le crash de la compilation vers l'exécution, au pire moment possible (en production, chez un utilisateur). N'utilise `!` que quand tu peux justifier *pourquoi* la valeur est garantie non-null à cet endroit précis.

## 5.8 Cascade notation `..`

```dart
var buffer = StringBuffer()
  ..write('Hello')
  ..write(' ')
  ..write('World');

print(buffer.toString());  // Hello World
```

**L'idée.** `..` appelle une méthode et **retourne l'objet lui-même** (pas le résultat de la méthode), pour enchaîner plusieurs appels sur le même objet sans le répéter à chaque ligne. Pratique pour construire un objet en plusieurs étapes de configuration.

---

## Exercices — Chapitre 5

### À toi de jouer

**Facile.** Calcule le reste de la division de 100 par 7, puis le quotient entier.

**Facile.** Que vaut `5 + 3 > 2 * 4` ?

**Intermédiaire.** Explique la différence de résultat entre :
```dart
int a = 5;
int b = a++;
```
et
```dart
int c = 5;
int d = ++c;
```

**Intermédiaire.** Écris une expression utilisant `??` qui donne `10` si une variable `int? x` vaut `null`, sinon la valeur de `x`.

**Difficile.** Pourquoi ce code ne compile-t-il pas, et comment le corriger sans utiliser `!` ?
```dart
String? nom;
print(nom.length);
```

### Correction

**Facile 1.** `100 % 7` = `2`. `100 ~/ 7` = `14`.

**Facile 2.** `false` — `8 > 8` est faux (priorité des opérateurs : `*` avant `>`).

**Intermédiaire 1.** `b` vaut `5` (la valeur *avant* incrémentation), et `a` vaut `6` après. `d` vaut `6` (la valeur *après* incrémentation), et `c` vaut aussi `6`. Le post-incrément retourne l'ancienne valeur ; le pré-incrément retourne la nouvelle.

**Intermédiaire 2.**
```dart
int? x;
int resultat = x ?? 10;
```

**Difficile.** Le compilateur refuse d'accéder à `.length` sur un type nullable sans garantie préalable — c'est exactement la protection de null safety qui empêche une exception à l'exécution. Solution sans `!` :
```dart
String? nom;
if (nom != null) {
  print(nom.length);  // Dart "promeut" nom en String non-nullable dans ce bloc
} else {
  print('nom est vide');
}
```
ou plus court avec `?.` et une valeur par défaut : `print(nom?.length ?? 0);`

---

# CHAPITRE 6 — CONDITIONS

## 6.1 if / else if / else

```dart
int age = 20;

if (age < 13) {
  print('Enfant');
} else if (age < 18) {
  print('Adolescent');
} else {
  print('Adulte');
}
```

Dart évalue les conditions **dans l'ordre** et s'arrête à la première qui est vraie — les branches suivantes ne sont jamais évaluées.

```dart
bool estConnecte = true;
if (estConnecte) {  // pas besoin d'écrire "if (estConnecte == true)"
  print('Connecté');
}
```

## 6.2 switch classique

```dart
String jour = 'Lundi';

switch (jour) {
  case 'Lundi':
    print('Début de semaine');
    break;
  case 'Samedi':
  case 'Dimanche':
    print('Week-end !');
    break;
  default:
    print('Jour de travail');
}
```

**Erreur fréquente.** Oublier le `break` : en Dart, contrairement à `if`, un `case` sans `break` **ne tombe pas silencieusement** dans le cas suivant — le compilateur exige explicitement soit un `break`, soit un `return`, soit `continue`, sauf si le `case` est vide (comme `'Samedi':` ci-dessus, qui « tombe » volontairement vers `'Dimanche':`).

## 6.3 Switch moderne (expressions, Dart 3+)

```dart
int nombre = 2;

String description = switch (nombre) {
  0 => 'Zéro',
  1 => 'Un',
  2 || 3 || 4 => 'Petit nombre',
  >= 5 && < 10 => 'Nombre moyen',
  _ => 'Grand nombre',
};
```

**L'idée.** Le `switch` moderne est une **expression** (il produit une valeur directement, pas besoin de variable intermédiaire ni de `break`), et accepte des **patterns** — comparaisons (`>= 5`), combinaisons (`||`), et bien plus, approfondi au Chapitre 17.

## 6.4 Quand utiliser quoi

| Situation | Choix recommandé |
|---|---|
| Une seule valeur à affecter selon une condition simple | Ternaire `? :` |
| Logique à 2-3 branches, avec effets de bord (`print`, appel de fonction) | `if` / `else if` |
| Beaucoup de cas sur une même valeur discrète (String, enum, int) | `switch` |
| Produire une valeur à partir de plusieurs cas | `switch` expression (moderne) |

---

## Exercices — Chapitre 6

### À toi de jouer

**Facile.** Écris un programme qui affiche si un nombre est pair ou impair.

**Facile.** Trouve le maximum de deux nombres avec l'opérateur ternaire.

**Intermédiaire.** Réécris cet `if`/`else if` avec un `switch` moderne (expression) :
```dart
String note;
if (score >= 90) { note = 'A'; }
else if (score >= 80) { note = 'B'; }
else if (score >= 70) { note = 'C'; }
else { note = 'F'; }
```

**Réflexion.** Pourquoi Dart exige-t-il un `break` explicite dans un `switch` classique, alors que d'autres langages (comme Python) n'ont même pas cette notion ?

### Correction

**Facile 1.**
```dart
void main() {
  int nombre = 7;
  print(nombre % 2 == 0 ? 'Pair' : 'Impair');
}
```

**Facile 2.**
```dart
int a = 10, b = 20;
int max = a > b ? a : b;
```

**Intermédiaire.**
```dart
String note = switch (score) {
  >= 90 => 'A',
  >= 80 => 'B',
  >= 70 => 'C',
  _ => 'F',
};
```

**Réflexion.** C'est un choix de conception hérité de la famille C/Java : le "fall-through" implicite (continuer automatiquement vers le cas suivant sans `break`) a causé d'innombrables bugs historiques dans ces langages, souvent par oubli. Dart choisit d'exiger le `break` explicitement pour éviter ce piège précis — un compromis entre garder le fall-through volontaire (utile, comme `'Samedi':`/`'Dimanche':` ci-dessus) et éviter le fall-through accidentel.

---

# CHAPITRE 7 — BOUCLES

## 7.1 for classique

```dart
for (int i = 0; i < 5; i++) {
  print('Itération $i');
}
```

**L'idée.** Trois parties séparées par `;` : l'initialisation (une fois, au départ), la condition (vérifiée avant *chaque* itération), l'incrément (exécuté *après* chaque itération). Idéal quand tu connais à l'avance le nombre d'itérations ou que tu as besoin de l'index.

## 7.2 for-in — pour les collections

```dart
var fruits = ['Pomme', 'Banane', 'Orange'];
for (var fruit in fruits) {
  print(fruit);
}
```

**SOUS LE CAPOT — le protocole Iterable/Iterator.** `for-in` ne fonctionne pas par magie sur n'importe quel objet : il exige que l'objet implémente `Iterable`, c'est-à-dire qu'il sache fournir un `Iterator` (un objet avec `moveNext()` et `current`). Dart appelle en coulisses l'équivalent de :
```dart
var it = fruits.iterator;
while (it.moveNext()) {
  var fruit = it.current;
  print(fruit);
}
```
C'est pour cela que `List`, `Set`, et les clés/valeurs d'une `Map` fonctionnent toutes avec `for-in` : elles implémentent toutes `Iterable`.

## 7.3 while

```dart
int compteur = 0;
while (compteur < 5) {
  print(compteur);
  compteur++;
}
```

La condition est vérifiée **avant** chaque itération — si elle est fausse dès le départ, le corps ne s'exécute jamais.

## 7.4 do-while

```dart
int i = 0;
do {
  print(i);
  i++;
} while (i < 5);
```

**Différence clé avec `while` :** le corps s'exécute **au moins une fois**, car la condition n'est vérifiée qu'**après** la première itération. Utile quand une action doit se produire au moins une fois avant de pouvoir décider si on continue (ex. demander une saisie utilisateur, puis revalider tant qu'elle est invalide).

## 7.5 break et continue

```dart
for (int i = 0; i < 10; i++) {
  if (i == 5) break;      // sort immédiatement de la boucle
  if (i == 2) continue;   // saute cette itération, passe à la suivante
  print(i);               // affiche 0, 1, 3, 4
}
```

## 7.6 Boucles imbriquées

```dart
for (int i = 1; i <= 3; i++) {
  for (int j = 1; j <= 3; j++) {
    print('($i, $j)');
  }
}
```

`break` et `continue` n'affectent, par défaut, que la boucle la plus proche (interne). Pour sortir d'une boucle externe depuis une boucle interne, on utilise généralement une variable booléenne de contrôle ou on restructure la logique en fonction.

## 7.7 Quel type de boucle choisir ?

| Situation | Boucle recommandée |
|---|---|
| Nombre d'itérations connu à l'avance, besoin de l'index | `for` classique |
| Parcourir tous les éléments d'une collection | `for-in` |
| Répéter tant qu'une condition est vraie, nombre d'itérations inconnu | `while` |
| Le corps doit s'exécuter au moins une fois avant de tester | `do-while` |

---

## Exercices — Chapitre 7

### À toi de jouer

**Facile.** Calcule la somme des nombres de 1 à 10 avec une boucle `for`.

**Intermédiaire.** Affiche la table de multiplication de 1 à 5 avec des boucles imbriquées.

**Intermédiaire.** FizzBuzz : pour les nombres de 1 à 20, affiche "Fizz" si divisible par 3, "Buzz" si divisible par 5, "FizzBuzz" si divisible par les deux, sinon le nombre.

**Difficile.** Combien de fois ce code affiche-t-il quelque chose, et pourquoi ?
```dart
for (int i = 0; i < 10; i += 2) {
  if (i == 6) continue;
  print(i);
}
```

**Réflexion.** Pourquoi `for-in` ne permet-il pas nativement de connaître l'index de l'élément courant, contrairement à un `for` classique ? Comment contournerais-tu ça (indice : cherche la méthode `.asMap()` ou `Iterable.indexed` sur une `List`) ?

### Correction

**Facile.**
```dart
void main() {
  int somme = 0;
  for (int i = 1; i <= 10; i++) {
    somme += i;
  }
  print(somme);  // 55
}
```

**Intermédiaire 1.**
```dart
for (int i = 1; i <= 5; i++) {
  for (int j = 1; j <= 5; j++) {
    print('$i x $j = ${i * j}');
  }
}
```

**Intermédiaire 2.**
```dart
for (int i = 1; i <= 20; i++) {
  if (i % 15 == 0) {
    print('FizzBuzz');
  } else if (i % 3 == 0) {
    print('Fizz');
  } else if (i % 5 == 0) {
    print('Buzz');
  } else {
    print(i);
  }
}
```

**Difficile.** 4 affichages : `i` prend les valeurs 0, 2, 4, 6, 8. Pour `i == 6`, `continue` saute l'affichage — donc on voit `0, 2, 4, 8` (4 lignes), pas 5.

**Réflexion.** `for-in` travaille sur l'*abstraction* `Iterable`, qui ne garantit pas que les éléments soient ordonnés par un index numérique (c'est vrai pour `List`, mais pas pour `Set` ou les clés d'une `Map`) — le protocole n'expose donc que `current`, pas de position. Pour obtenir l'index avec une `List`, on peut écrire `for (var (i, fruit) in fruits.indexed) { ... }` (Dart 3+, grâce aux records — voir Chapitre 17), ou l'ancienne forme `fruits.asMap().forEach((i, fruit) => ...)`.

---

## Quiz — Niveau 1 (Chapitres 4 à 7) — 20 questions

1. Quelle est la différence entre `var` et `dynamic` ?
2. Quel mot-clé pour une constante connue seulement à l'exécution ?
3. Quel mot-clé pour une constante connue dès la compilation ?
4. Que retourne toujours l'opérateur `/` entre deux `int` ?
5. Quel opérateur donne le reste d'une division entière ?
6. Que fait l'opérateur `??` ?
7. Que fait l'opérateur `??=` si la variable n'est PAS null ?
8. Quelle est la différence entre `a++` et `++a` ?
9. Pourquoi l'utilisation de `!` est-elle risquée ?
10. Quelle est la différence entre `?.` et `!` ?
11. Vrai ou faux : dans un `switch` classique, le `break` est optionnel si tu ne veux pas de fall-through.
12. Qu'apporte le `switch` moderne (Dart 3+) par rapport au `switch` classique ?
13. Quelle boucle garantit que le corps s'exécute au moins une fois ?
14. Quel protocole permet à `for-in` de fonctionner sur une `List`, un `Set` ou une `Map` ?
15. Où est stockée la valeur d'un `int` local, conceptuellement ? Et celle d'un objet `String` ?
16. Deux variables `List` pointant vers le même objet : modifier l'une affecte-t-elle l'autre ?
17. Quelle méthode convertit une `String` en `int` en levant une exception si le format est invalide ?
18. Quelle méthode fait la même chose sans lever d'exception ?
19. Que fait l'évaluation "court-circuit" avec `&&` si le premier opérande est `false` ?
20. À quoi sert la notation cascade `..` ?

### Réponses au quiz

1. `var` infère un type fixe et statique dès la première affectation ; `dynamic` désactive toute vérification de type et peut changer de type à l'exécution.
2. `final`.
3. `const`.
4. Un `double`, même si le résultat est un nombre entier.
5. `%` (modulo).
6. Retourne la valeur de gauche si elle n'est pas `null`, sinon la valeur de droite.
7. Rien : `??=` n'affecte que si la variable est actuellement `null`.
8. `a++` (post-incrément) retourne la valeur *avant* incrémentation ; `++a` (pré-incrément) incrémente d'abord puis retourne la nouvelle valeur.
9. Parce qu'elle transforme une erreur de compilation (sûre) en exception potentielle à l'exécution (dangereuse, souvent découverte trop tard).
10. `?.` accède à une propriété/méthode seulement si l'objet n'est pas `null` (retourne `null` sinon, sans planter) ; `!` affirme que l'objet n'est pas `null` et plante si c'est faux.
11. Faux — le `break` (ou `return`/`continue`) est obligatoire pour chaque `case` non vide en Dart.
12. C'est une expression (produit une valeur directement), et il supporte les patterns (combinaisons, comparaisons, gardes).
13. `do-while`.
14. Le protocole `Iterable`/`Iterator` (`moveNext()`, `current`).
15. L'`int` est stocké directement à l'endroit de la variable (conceptuellement la stack pour une variable locale) ; la `String` vit sur le heap, et la variable contient une référence vers elle.
16. Oui, les deux variables pointent vers le même objet — la modification est visible des deux côtés.
17. `int.parse()`.
18. `int.tryParse()`.
19. Le second opérande n'est jamais évalué, puisque le résultat global est déjà déterminé (`false`).
20. Enchaîner plusieurs appels de méthode sur le même objet sans le répéter à chaque ligne — chaque `..` retourne l'objet lui-même, pas le résultat de la méthode appelée.

## Résumé du Niveau 1

- Le typage de Dart est statique même avec `var` : le type est figé dès la première affectation.
- `final` = valeur connue à l'exécution ; `const` = valeur connue à la compilation (et canonicalisée en mémoire).
- La division `/` retourne toujours un `double` ; `~/` pour une division entière.
- Les opérateurs `??`, `??=`, `?.`, `!` sont au cœur de la null safety — `!` doit rester l'exception, pas l'habitude.
- `switch` classique exige un `break` explicite ; le `switch` moderne est une expression qui accepte des patterns.
- `for-in` repose sur le protocole `Iterable`/`Iterator`, partagé par toutes les collections.

\newpage

# CHAPITRE 8 — FONCTIONS

## 8.1 Pourquoi les fonctions ?

**Le problème.** Sans fonctions, le code répétitif devient vite ingérable — chaque changement doit être répété partout où la logique apparaît.

**La solution.** Une fonction regroupe une séquence d'instructions **réutilisable**, nommée, qu'on peut appeler autant de fois que nécessaire.

```dart
void saluer(String nom) {
  print('Bonjour $nom');
}

void main() {
  saluer('Alice');
  saluer('Bob');
}
```

## 8.2 Syntaxe de base

```dart
int additionner(int a, int b) {
  return a + b;
}

void main() {
  print(additionner(5, 3));  // 8
}
```

`TypeRetour nom(paramètres) { corps }`. `void` signifie « ne retourne rien ».

## 8.3 Paramètres positionnels

```dart
String presenter(String nom, int age, String ville) {
  return '$nom, $age ans, habite à $ville';
}

presenter('Alice', 25, 'Paris');  // l'ordre compte
```

## 8.4 Paramètres optionnels et nommés

### Optionnels positionnels (entre `[ ]`)

```dart
String creerMessage(String texte, [String? signature]) {
  return signature != null ? '$texte - $signature' : texte;
}

creerMessage('Bonjour');            // 'Bonjour'
creerMessage('Bonjour', 'Alice');   // 'Bonjour - Alice'
```

### Nommés (entre `{ }`) — recommandés dès que la fonction a plus de 2 paramètres

```dart
String creerProfil({required String nom, int age = 18, String ville = 'Inconnue'}) {
  return '$nom, $age ans, $ville';
}

creerProfil(nom: 'Alice');
creerProfil(nom: 'Bob', age: 30);
creerProfil(nom: 'Charlie', ville: 'Lyon', age: 25);  // ordre libre
```

**Pourquoi préférer les paramètres nommés :**
- lisibles à l'appel, sans avoir à retenir l'ordre exact ;
- l'ordre d'appel est libre ;
- `required` rend un paramètre nommé obligatoire, avec une erreur de compilation claire si oublié.

## 8.5 Fonction arrow (`=>`)

```dart
int carre(int x) => x * x;
```

Équivalent condensé de `{ return x * x; }`, réservé aux fonctions à une seule expression.

## 8.6 Fonctions comme objets, fonctions d'ordre supérieur

```dart
void appliquer(List<int> nombres, int Function(int) operation) {
  for (var n in nombres) {
    print(operation(n));
  }
}

int doubler(int x) => x * 2;

void main() {
  appliquer([1, 2, 3], doubler);  // 2, 4, 6
}
```

**L'idée.** En Dart, une fonction est une valeur comme une autre : elle peut être stockée dans une variable, passée en paramètre, retournée par une autre fonction. `int Function(int)` est le **type** d'une fonction qui prend un `int` et retourne un `int`.

## 8.7 Fonctions anonymes (lambdas)

```dart
var nombres = [1, 2, 3, 4, 5];
var doubles = nombres.map((n) => n * 2).toList();  // [2, 4, 6, 8, 10]
```

Une fonction sans nom, définie directement là où elle est utilisée — très courante avec les méthodes de collections (Chapitre 9).

## 8.8 Closures — capturer l'environnement

```dart
Function() creerCompteur() {
  int compteur = 0;
  return () {
    compteur++;
    return compteur;
  };
}

void main() {
  var monCompteur = creerCompteur();
  print(monCompteur());  // 1
  print(monCompteur());  // 2
  print(monCompteur());  // 3
}
```

**L'idée.** La fonction retournée « se souvient » de la variable `compteur` de son environnement d'origine, même après que `creerCompteur()` a fini de s'exécuter. C'est ça, une **closure** (fermeture) : une fonction qui capture les variables de la portée où elle a été créée.

**SOUS LE CAPOT.** Normalement, une variable locale disparaît quand la fonction se termine (sa frame est retirée de la pile d'exécution). Mais si une fonction interne référence cette variable et qu'elle est retournée, le compilateur **place la variable sur le heap** plutôt que sur la stack, pour qu'elle survive à la fonction englobante. C'est totalement transparent pour toi — Dart s'en occupe automatiquement.

## 8.9 Portée (scope)

```dart
void exempleScope() {
  var externe = 'visible partout dans la fonction';
  if (true) {
    var interne = 'visible seulement dans ce bloc';
    print(externe);  // OK
  }
  // print(interne);  // ERREUR : hors de portée ici
}
```

## 8.10 SOUS LE CAPOT — appels de fonctions et passage de paramètres

Quand tu appelles une fonction : (1) une nouvelle *frame* est empilée sur la pile d'exécution ; (2) les paramètres primitifs (`int`, `double`, `bool`) sont **copiés** ; les paramètres objets (`List`, classes...) voient leur **référence** copiée — l'objet lui-même n'est pas dupliqué ; (3) le corps s'exécute ; (4) la valeur de retour est renvoyée, la frame est dépilée.

```dart
void modifier(int x) { x = 100; }
void main() {
  int a = 5;
  modifier(a);
  print(a);  // 5 — la copie locale de x a changé, pas a
}

void ajouter(List<int> liste) { liste.add(100); }
void main() {
  var maListe = [1, 2, 3];
  ajouter(maListe);
  print(maListe);  // [1, 2, 3, 100] — même objet référencé, donc modifié
}
```

---

## Exercices — Chapitre 8

### À toi de jouer

**Facile.** Crée une fonction `multiplier(int a, int b)` qui retourne leur produit, en syntaxe arrow.

**Intermédiaire.** Crée une fonction `calculerAire` avec un paramètre nommé `largeur` obligatoire et un paramètre nommé `hauteur` optionnel — si `hauteur` n'est pas fourni, utilise `largeur` (carré).

**Intermédiaire.** Crée une fonction `repeter(void Function() action, int n)` qui exécute `action` `n` fois.

**Difficile.** Crée `creerMultiplicateur(int facteur)` qui retourne une fonction prenant un `int` et le multipliant par `facteur`. Utilise-la pour créer un `doubler` et un `tripler`.

**Réflexion.** Pourquoi, dans l'exemple `ajouter(maListe)` ci-dessus, la modification est-elle visible après l'appel, contrairement à `modifier(a)` avec un `int` ?

### Correction

**Facile.**
```dart
int multiplier(int a, int b) => a * b;
```

**Intermédiaire 1.**
```dart
int calculerAire({required int largeur, int? hauteur}) {
  hauteur ??= largeur;
  return largeur * hauteur;
}
```

**Intermédiaire 2.**
```dart
void repeter(void Function() action, int n) {
  for (int i = 0; i < n; i++) {
    action();
  }
}
```

**Difficile.**
```dart
Function(int) creerMultiplicateur(int facteur) {
  return (int x) => x * facteur;
}

void main() {
  var doubler = creerMultiplicateur(2);
  var tripler = creerMultiplicateur(3);
  print(doubler(5));  // 10
  print(tripler(5));  // 15
}
```

**Réflexion.** `int` est un type valeur copié à l'appel — la fonction ne manipule qu'une copie locale. `List` est un objet : seule la *référence* est copiée, donc la fonction et l'appelant pointent vers **le même objet** en mémoire ; toute modification de son contenu (pas une réaffectation de la variable elle-même) est donc visible partout.

---

# CHAPITRE 9 — COLLECTIONS

## 9.1 List

```dart
List<int> nombres = [1, 2, 3, 4, 5];
var zeros = List.filled(5, 0);        // [0, 0, 0, 0, 0], taille fixe
var vide = <String>[];                // liste vide, croissante

nombres[0] = 10;
nombres.add(6);
nombres.remove(3);       // supprime la VALEUR 3
nombres.removeAt(0);     // supprime l'élément à l'INDEX 0
print(nombres.length);
print(nombres.contains(2));
```

## 9.2 Set — unicité garantie

```dart
var couleurs = {'Rouge', 'Vert', 'Bleu'};
couleurs.add('Rouge');   // ignoré, existe déjà
couleurs.add('Jaune');
print(couleurs.length);  // 4
```

**SOUS LE CAPOT.** Un `Set` est implémenté avec une table de hachage : `add` et `contains` calculent le `hashCode` de l'élément pour savoir immédiatement dans quel « compartiment » chercher, sans parcourir toute la collection — c'est pour cela que ces opérations sont en moyenne bien plus rapides sur un `Set` que sur une `List` de taille équivalente.

## 9.3 Map

```dart
Map<String, int> ages = {'Alice': 25, 'Bob': 30};
ages['Alice'] = 26;         // modification
ages['David'] = 40;         // ajout
print(ages.containsKey('Bob'));
ages.forEach((nom, age) => print('$nom a $age ans'));
```

## 9.4 Méthodes fonctionnelles

```dart
var nombres = [1, 2, 3, 4, 5];

nombres.map((n) => n * 2);              // [2, 4, 6, 8, 10] (Iterable, pas List !)
nombres.where((n) => n % 2 == 0);       // [2, 4]
nombres.reduce((a, b) => a + b);        // 15 (combine tous les éléments)
nombres.fold(100, (acc, n) => acc + n); // 115 (comme reduce, avec valeur initiale)
nombres.any((n) => n > 3);              // true
nombres.every((n) => n > 0);            // true
nombres.firstWhere((n) => n > 2);       // 3
nombres.expand((n) => [n, n]);          // [1,1,2,2,3,3,4,4,5,5] (aplatit)
```

**Erreur fréquente.** `map()` et `where()` retournent un `Iterable` **paresseux** (lazy), pas une `List` — l'appel `.toList()` est souvent nécessaire pour obtenir une vraie liste utilisable (indexable, imprimable proprement). Tant que tu ne consommes pas l'`Iterable` (avec `.toList()`, `for-in`, etc.), aucune transformation n'a réellement lieu.

**`reduce` vs `fold`.** `reduce` utilise le premier élément comme valeur initiale (plante sur une liste vide). `fold` prend une valeur initiale explicite — plus sûr et plus flexible (types de retour différents possibles).

## 9.5 Mutabilité

```dart
var mutable = [1, 2, 3];
mutable.add(4);  // OK

const immuable = [1, 2, 3];
// immuable.add(4);  // ERREUR : liste const, non modifiable

var protegee = List.unmodifiable([1, 2, 3]);
// protegee.add(4);  // ERREUR à l'exécution : UnsupportedError
```

**Différence entre `const` et `List.unmodifiable` :** `const` est vérifié à la **compilation** (toute tentative de modification ne compile même pas) ; `List.unmodifiable` enveloppe une liste normale et lève une **exception à l'exécution** si on tente de la modifier — utile quand la liste n'est connue qu'à l'exécution mais doit rester protégée après coup.

## 9.6 SOUS LE CAPOT — tableau dynamique

`List` en Dart est en réalité soutenue par un **tableau dynamique** (comme `ArrayList` en Java ou `Vec` en Rust) : un bloc de mémoire contigu, avec une capacité généralement plus grande que la taille utilisée. Quand tu appelles `add()` et que la capacité est atteinte, Dart alloue un nouveau tableau plus grand (souvent le double), copie tous les éléments existants, puis ajoute le nouveau. C'est pour cela qu'ajouter un élément est en moyenne très rapide (temps constant amorti), même si occasionnellement une réallocation coûte plus cher.

---

## Exercices — Chapitre 9

### À toi de jouer

**Facile.** À partir de `[1..10]`, garde les nombres pairs, multiplie chacun par 2, calcule la somme totale (en une chaîne de méthodes).

**Intermédiaire.** Compte le nombre d'occurrences de chaque lettre dans `['a', 'b', 'a', 'c', 'b', 'a']` avec une `Map`.

**Intermédiaire.** Élimine les doublons de `[1, 2, 2, 3, 3, 3, 4]` en une ligne.

**Difficile.** Utilise `fold` pour trouver le maximum d'une liste de nombres, sans utiliser `reduce` ni une méthode toute faite comme `.max`.

**Réflexion.** Pourquoi `nombres.map((n) => n * 2)` n'affiche-t-il pas directement `[2, 4, 6, 8, 10]` si tu le passes tel quel à `print()`, sans `.toList()` ?

### Correction

**Facile.**
```dart
var resultat = List.generate(10, (i) => i + 1)
    .where((n) => n % 2 == 0)
    .map((n) => n * 2)
    .reduce((a, b) => a + b);
print(resultat);  // 60
```

**Intermédiaire 1.**
```dart
var lettres = ['a', 'b', 'a', 'c', 'b', 'a'];
Map<String, int> compteur = {};
for (var l in lettres) {
  compteur[l] = (compteur[l] ?? 0) + 1;
}
print(compteur);  // {a: 3, b: 2, c: 1}
```

**Intermédiaire 2.**
```dart
var sansDoublons = [1, 2, 2, 3, 3, 3, 4].toSet().toList();
```

**Difficile.**
```dart
var nombres = [3, 7, 2, 9, 4];
int max = nombres.fold(nombres.first, (acc, n) => n > acc ? n : acc);
print(max);  // 9
```

**Réflexion.** Parce que `map()` retourne un `Iterable` **paresseux** : `print()` affiche alors une représentation du type `(2, 4, 6, 8, 10)` sans forcément avoir exécuté la transformation sur chaque élément avant l'affichage — l'`Iterable` n'est évalué que lorsqu'on le parcourt réellement. `.toList()` force cette évaluation et produit une vraie `List` utilisable.

---

# CHAPITRE 10 — STRINGS

## 10.1 Création et interpolation

```dart
String simple = 'Hello';
String multiligne = '''
Ligne 1
Ligne 2
''';
String chemin = r'C:\Users\Nom';  // raw string, ignore les échappements

String nom = 'Alice';
int age = 25;
print('Je m\'appelle $nom');                    // interpolation simple
print('Dans 10 ans, j\'aurai ${age + 10} ans');  // interpolation d'expression
```

## 10.2 Méthodes courantes

```dart
String texte = '  Hello World  ';

texte.trim();               // 'Hello World'
texte.toUpperCase();
texte.toLowerCase();
texte.contains('World');    // true
texte.startsWith('  H');    // true
texte.split(' ');           // découpe en List<String>
texte.replaceAll('o', '0');
texte.substring(2, 7);      // 'Hello'
```

**Rappel important.** Une `String` est **immuable** : aucune de ces méthodes ne modifie `texte` en place, elles retournent toutes une **nouvelle** chaîne. `texte.trim();` seul (sans réaffectation) ne fait donc rigoureusement rien d'observable.

## 10.3 Recherche

```dart
'Hello World'.indexOf('World');   // 6
'Hello World'.endsWith('ld');     // true
```

## 10.4 Expressions régulières

```dart
var motif = RegExp(r'\d+');  // une ou plusieurs chiffres
print(motif.hasMatch('J\'ai 25 ans'));  // true
print(motif.stringMatch('J\'ai 25 ans'));  // '25'
```

Utile pour valider des formats (email, téléphone) — à réserver aux cas où de simples méthodes comme `contains`/`split` ne suffisent pas, une regex mal écrite est vite plus difficile à maintenir qu'à comprendre.

## 10.5 Parsing (rappel du Chapitre 4)

```dart
int.parse('42');           // lève une exception si invalide
int.tryParse('abc');       // retourne null si invalide
```

---

## Exercices — Chapitre 10

### À toi de jouer

**Facile.** Vérifie si une chaîne est vide ou ne contient que des espaces.

**Intermédiaire.** Vérifie si une chaîne est un palindrome (se lit pareil dans les deux sens), en ignorant la casse.

**Intermédiaire.** Compte le nombre de voyelles dans une phrase.

**Difficile.** Extrais tous les nombres présents dans une chaîne comme `'J\'ai 3 chats et 12 poissons'` sous forme de `List<int>`.

### Correction

**Facile.**
```dart
bool estVideOuEspaces(String s) => s.trim().isEmpty;
```

**Intermédiaire 1.**
```dart
bool estPalindrome(String texte) {
  var normalise = texte.toLowerCase().replaceAll(RegExp(r'\W'), '');
  return normalise == normalise.split('').reversed.join('');
}
```

**Intermédiaire 2.**
```dart
int compterVoyelles(String phrase) {
  var voyelles = RegExp(r'[aeiouyAEIOUY]');
  return voyelles.allMatches(phrase).length;
}
```

**Difficile.**
```dart
List<int> extraireNombres(String texte) {
  return RegExp(r'\d+')
      .allMatches(texte)
      .map((m) => int.parse(m.group(0)!))
      .toList();
}
// extraireNombres('J\'ai 3 chats et 12 poissons') → [3, 12]
```

---

# CHAPITRE 11 — NULL SAFETY (APPROFONDI)

## 11.1 Pourquoi null existe, et pourquoi il pose problème

`null` a été introduit en 1965 par Tony Hoare dans le langage ALGOL W, pour représenter « l'absence de valeur ». Hoare lui-même l'a plus tard qualifié de son « erreur à mille milliards de dollars » : dans la plupart des langages historiques (Java, C#, JavaScript avant leurs propres évolutions), **n'importe quelle variable objet pouvait être `null`**, sans que le compilateur ne t'y prépare — le crash n'apparaissait qu'à l'exécution, potentiellement bien après l'endroit où la vraie erreur a été commise.

## 11.2 La réponse de Dart : sound null safety

Depuis Dart 2.12, la null safety est **saine** (*sound*) : le compilateur **garantit** qu'une variable de type non-nullable ne contiendra jamais `null`, à n'importe quel moment de l'exécution — ce n'est pas une simple convention ou un avertissement, c'est une propriété vérifiée mathématiquement par le système de types.

```dart
String nom = 'Alice';  // ne pourra JAMAIS être null, garanti par le compilateur
String? prenom;        // peut être null — explicite, visible, tracé
```

## 11.3 `late` — initialisation différée

```dart
class Configuration {
  late String cheminFichier;  // sera initialisé plus tard, mais AVANT utilisation

  void charger(String chemin) {
    cheminFichier = chemin;
  }
}
```

**Le problème que `late` résout.** Parfois, une propriété non-nullable ne peut pas être initialisée dans le constructeur (elle dépend d'une étape ultérieure), mais tu sais qu'elle **sera** initialisée avant sa première utilisation. `late` dit au compilateur : « fais-moi confiance, ne l'exige pas dès le départ, mais vérifie à l'exécution que je ne l'utilise pas avant de l'avoir initialisée ».

**Mauvaise pratique.** Utiliser `late` pour « faire taire » une erreur de compilation sans être sûr que l'initialisation aura vraiment lieu à temps — le programme plante alors avec `LateInitializationError`, un crash tout aussi brutal qu'un `null` mal géré, juste déplacé.

## 11.4 `required` — paramètres nommés obligatoires

```dart
void creerUtilisateur({required String nom, int age = 18}) { ... }

creerUtilisateur();  // ERREUR de compilation : 'nom' manquant
```

`required` permet à un paramètre nommé (donc normalement optionnel) de redevenir obligatoire, avec un message d'erreur clair dès la compilation plutôt qu'un `null` silencieux à l'exécution.

## 11.5 Erreurs classiques des débutants

```dart
// 1. Abuser de ! sans certitude réelle
String? entree = recupererEntreeUtilisateur();
print(entree!.length);  // plante si recupererEntreeUtilisateur() a retourné null

// 2. Oublier qu'un late non initialisé plante à l'usage, pas à la déclaration
late String config;
print(config);  // LateInitializationError si charger() n'a jamais été appelé

// 3. Confondre valeur par défaut et null
int? age;
int ageAffiche = age ?? 0;  // correct
// int ageAffiche = age;    // ERREUR de compilation, pas une simple confusion silencieuse
```

## 11.6 SOUS LE CAPOT — type promotion

```dart
String? nom;

if (nom != null) {
  print(nom.length);  // OK : pas d'erreur, pas besoin de !
}
```

**Comment c'est possible.** Le compilateur effectue une **analyse de flux** (flow analysis) : à l'intérieur du bloc `if (nom != null)`, il sait, à la compilation, que `nom` ne peut pas être `null` à cet endroit précis du code — il « promeut » temporairement le type de `nom` de `String?` à `String`. Cette promotion se perd cependant si `nom` est un champ modifiable d'une classe accédé via un getter (un autre code pourrait le modifier entre-temps) — dans ce cas, il faut le stocker dans une variable locale d'abord pour que la promotion s'applique.

---

## Exercices — Chapitre 11

### À toi de jouer

**Facile.** Explique la différence entre `String nom` et `String? nom`.

**Intermédiaire.** Corrige ce code sans utiliser `!` :
```dart
String? recupererNom() => null;
void main() {
  var nom = recupererNom();
  print(nom!.toUpperCase());
}
```

**Difficile.** Pourquoi ce code ne compile-t-il pas, alors qu'il semble correct à première vue ?
```dart
class Compte {
  int? solde;
  void afficherSiPositif() {
    if (solde != null) {
      print(solde.toDouble());  // Erreur : solde est encore int? ici selon le contexte
    }
  }
}
```
(Indice : cherche « type promotion failure » et pourquoi elle peut échouer avec certains champs.)

### Correction

**Facile.** `String nom` ne pourra jamais contenir `null` — garanti par le compilateur, à tout moment de l'exécution. `String? nom` peut contenir `null`, et toute utilisation qui suppose une valeur réelle (comme `.length`) doit d'abord être protégée (`?.`, `!`, ou une vérification `!= null`).

**Intermédiaire.**
```dart
void main() {
  var nom = recupererNom();
  if (nom != null) {
    print(nom.toUpperCase());
  } else {
    print('Aucun nom disponible');
  }
}
```

**Difficile.** Ce cas précis compile en réalité correctement dans la plupart des versions récentes de Dart pour un champ simple sans getter personnalisé — mais la règle générale à retenir est : la promotion de type peut échouer si le champ est accédé via un **getter personnalisé**, s'il est modifiable par un **autre isolate**, ou plus généralement si le compilateur ne peut pas garantir qu'aucun code entre la vérification et l'utilisation n'a pu remettre le champ à `null`. La solution robuste, dans le doute : copier le champ dans une variable locale avant de tester.
```dart
int? soldeLocal = solde;
if (soldeLocal != null) {
  print(soldeLocal.toDouble());  // toujours sûr, la variable locale ne peut être modifiée ailleurs
}
```

---

## Quiz — Niveau 2 (Chapitres 8 à 11) — 20 questions

1. Quelle est la différence entre un paramètre optionnel positionnel (`[ ]`) et nommé (`{ }`) ?
2. Que signifie `required` pour un paramètre nommé ?
3. Qu'est-ce qu'une closure ?
4. Pourquoi une closure « survit »-elle à la fonction qui l'a créée ?
5. En Dart, un paramètre `int` passé à une fonction est-il copié ou référencé ?
6. Un paramètre `List` passé à une fonction est-il copié ou référencé ?
7. Que garantit un `Set` par rapport à une `List` ?
8. Que retourne `map()` sur une `List` : une nouvelle `List`, ou autre chose ?
9. Quelle méthode force l'évaluation d'un `Iterable` paresseux en une vraie `List` ?
10. Quelle est la différence entre `reduce` et `fold` ?
11. Quelle est la différence entre `const [1,2,3]` et `List.unmodifiable([1,2,3])` ?
12. Comment Dart gère-t-il, en interne, l'agrandissement d'une `List` croissante ?
13. Une méthode comme `toUpperCase()` modifie-t-elle la `String` d'origine ?
14. À quoi sert `RegExp` ?
15. Quelle méthode de conversion `String` → `int` lève une exception en cas d'échec ?
16. Pourquoi `null` est-il historiquement qualifié d' « erreur à mille milliards de dollars » ?
17. Que garantit la *sound null safety* de Dart ?
18. À quoi sert `late`, et quel risque comporte-t-il ?
19. Qu'est-ce que la « type promotion », illustrée avec `if (nom != null) { ... }` ?
20. Pourquoi la type promotion peut-elle échouer sur certains champs de classe ?

### Réponses au quiz

1. Le positionnel entre `[ ]` reste identifié par sa position dans l'appel ; le nommé entre `{ }` s'appelle par son nom (`nom: valeur`), dans un ordre libre.
2. Le paramètre nommé, normalement optionnel, devient obligatoire — erreur de compilation s'il est omis.
3. Une fonction qui capture (« se souvient de ») les variables de la portée où elle a été créée, même après que cette portée a techniquement disparu.
4. Le compilateur place la variable capturée sur le heap plutôt que sur la pile d'exécution, pour qu'elle survive à la fonction englobante.
5. Copié (type valeur) — modifier le paramètre à l'intérieur de la fonction n'affecte pas la variable d'origine.
6. Référencé — seule l'adresse de l'objet est copiée ; modifier le contenu de l'objet est visible depuis l'appelant.
7. L'unicité des éléments : un `Set` ne peut jamais contenir deux fois la même valeur.
8. Un `Iterable` paresseux (lazy), pas directement une `List`.
9. `.toList()`.
10. `reduce` utilise le premier élément comme valeur initiale (plante sur liste vide) ; `fold` prend une valeur initiale explicite et fonctionne même sur une liste vide.
11. `const` est vérifié à la compilation (ne compile même pas si modifié) ; `List.unmodifiable` enveloppe une liste à l'exécution et lève une exception (`UnsupportedError`) en cas de tentative de modification.
12. Il alloue un nouveau tableau plus grand (souvent le double de la capacité), copie les éléments existants, puis ajoute le nouvel élément.
13. Non — les `String` sont immuables ; la méthode retourne toujours une nouvelle chaîne.
14. Rechercher, valider ou extraire des motifs dans du texte (expressions régulières).
15. `int.parse()`.
16. Parce que dans la plupart des langages historiques, toute variable objet pouvait être `null` sans que le compilateur ne le signale, causant des crashs à l'exécution difficiles à anticiper — un coût cumulé énorme à l'échelle de l'industrie du logiciel.
17. Qu'une variable de type non-nullable ne pourra **jamais** contenir `null`, à aucun moment de l'exécution — une garantie vérifiée par le système de types, pas une simple convention.
18. `late` permet d'initialiser une variable non-nullable après sa déclaration, tant que c'est fait avant sa première utilisation ; le risque est un `LateInitializationError` à l'exécution si elle est utilisée avant d'avoir été initialisée.
19. Le compilateur « promeut » temporairement le type d'une variable de `T?` à `T` à l'intérieur d'un bloc où il peut garantir statiquement qu'elle n'est pas `null`.
20. Parce que le compilateur ne peut pas toujours garantir qu'aucun autre code n'a pu remettre le champ à `null` entre la vérification et l'utilisation (getter personnalisé, accès concurrent...) — la solution sûre est de copier le champ dans une variable locale avant de tester.

## Résumé du Niveau 2

- Les paramètres nommés (`{ }`) sont à privilégier dès que la fonction a plusieurs paramètres, pour la lisibilité à l'appel.
- Une closure capture son environnement ; Dart place alors les variables capturées sur le heap pour qu'elles survivent à la fonction englobante.
- Les types valeur (`int`, `double`, `bool`) sont copiés au passage en paramètre ; les objets (`List`, `Map`, classes) voient leur référence copiée.
- `map()`/`where()` sont paresseux : `.toList()` force l'évaluation.
- Les `String` sont immuables : aucune méthode ne les modifie en place.
- La *sound null safety* de Dart garantit, à la compilation, qu'un type non-nullable ne contiendra jamais `null` à l'exécution — `late` et `!` sont des échappatoires à utiliser avec discipline, pas par réflexe.

\newpage

# NIVEAU 3 — PROGRAMMATION ORIENTÉE OBJET

# CHAPITRE 12 — CLASSES ET OBJETS

## 12.1 Le problème que la POO résout

Jusqu'ici, les données (variables, `Map`, `List`) et les comportements (fonctions) vivaient séparément. Dès qu'un programme grandit, on retrouve sans cesse les mêmes données voyageant ensemble (le nom, l'âge et l'email d'un utilisateur, par exemple), et les mêmes fonctions qui les manipulent toujours ensemble. Rien n'empêche un autre bout de code de construire un utilisateur incohérent (un âge négatif, un email vide) parce que la donnée n'est protégée par aucune règle.

**La solution.** La programmation orientée objet (POO) regroupe des données et les comportements qui les manipulent dans une seule unité : la **classe**. Un **objet** est une instance concrète de cette classe, avec ses propres valeurs.

## 12.2 Déclarer une classe, créer un objet

```dart
class Utilisateur {
  String nom;
  int age;

  Utilisateur(this.nom, this.age);

  void seSaluer() {
    print('Bonjour, je suis $nom, $age ans');
  }
}

void main() {
  var alice = Utilisateur('Alice', 25);
  alice.seSaluer();  // Bonjour, je suis Alice, 25 ans
  print(alice.nom);  // Alice
}
```

- `nom` et `age` sont des **champs** (ou propriétés) : les données de l'objet.
- `Utilisateur(this.nom, this.age)` est un **constructeur** : la fonction spéciale appelée à la création de l'objet.
- `seSaluer()` est une **méthode** : une fonction qui appartient à la classe et agit sur ses champs.
- `alice` est une **instance** de `Utilisateur` — un objet concret, distinct de tout autre `Utilisateur` créé séparément.

## 12.3 Constructeurs

### Constructeur avec initialisation raccourcie (`this.x`)

```dart
class Point {
  double x;
  double y;

  Point(this.x, this.y);  // équivalent à écrire x = x; y = y; dans un corps
}
```

`this.x` est un raccourci : il affecte directement le paramètre reçu au champ `x` du même nom, sans avoir à écrire `Point(double x, double y) { this.x = x; this.y = y; }` en entier.

### Constructeurs nommés

```dart
class Point {
  double x;
  double y;

  Point(this.x, this.y);
  Point.origine() : x = 0, y = 0;                 // constructeur nommé
  Point.depuisListe(List<double> coords)
      : x = coords[0], y = coords[1];              // liste d'initialisation
}

void main() {
  var p1 = Point(3, 4);
  var p2 = Point.origine();
  var p3 = Point.depuisListe([1, 2]);
}
```

**Pourquoi ça existe.** Une classe ne peut avoir qu'un seul constructeur "par défaut" (sans nom), mais souvent plusieurs façons logiques de construire un objet ont du sens (`Point.origine()`, `DateTime.now()`, `List.filled()`...). Les constructeurs nommés donnent un nom explicite à chaque façon de construire, plus lisible qu'un unique constructeur bourré de paramètres optionnels ambigus.

### Constructeurs de redirection

```dart
class Point {
  double x;
  double y;

  Point(this.x, this.y);
  Point.origine() : this(0, 0);  // redirige vers le constructeur principal
}
```

## 12.4 Getters et setters

```dart
class Rectangle {
  double largeur;
  double hauteur;

  Rectangle(this.largeur, this.hauteur);

  double get aire => largeur * hauteur;         // getter : se lit comme un champ
  set surfaceCarree(double cote) {               // setter : s'écrit comme un champ
    largeur = cote;
    hauteur = cote;
  }
}

void main() {
  var r = Rectangle(5, 3);
  print(r.aire);          // 15.0 — pas d'appel de méthode avec (), comme un champ
  r.surfaceCarree = 4;    // appelle le setter
  print(r.aire);          // 16.0
}
```

**L'idée.** Un getter expose une valeur **calculée** avec la syntaxe d'un champ (sans parenthèses à l'appel) — utile pour dériver une donnée (ici `aire`) sans la stocker et risquer qu'elle devienne incohérente avec `largeur`/`hauteur`. Un setter permet d'intercepter une affectation pour y ajouter une logique (validation, effets de bord).

## 12.5 Constructeurs `const`

```dart
class Coordonnee {
  final double lat;
  final double lng;

  const Coordonnee(this.lat, this.lng);
}

void main() {
  const yaounde = Coordonnee(3.848, 11.502);  // objet créé à la compilation
}
```

**Condition.** Un constructeur `const` exige que **tous** les champs soient `final` (ou déjà `const`) : un objet `const` est entièrement figé, sa création peut donc être faite une fois pour toutes à la compilation et canonicalisée (comme les `const List` du Chapitre 4).

## 12.6 Constructeurs `factory`

```dart
class Logger {
  static final Logger _instance = Logger._interne();

  factory Logger() {
    return _instance;
  }

  Logger._interne();  // constructeur privé (le _ le rend inaccessible hors du fichier)

  void log(String message) => print('[LOG] $message');
}

void main() {
  var l1 = Logger();
  var l2 = Logger();
  print(identical(l1, l2));  // true — c'est le MÊME objet
}
```

**Le problème que `factory` résout.** Un constructeur normal **doit** créer une nouvelle instance à chaque appel. Un `factory` peut décider de retourner un objet **existant** (comme ici, le patron *singleton*), ou même retourner une instance d'une **sous-classe** différente selon les paramètres reçus — un constructeur classique ne peut faire ni l'un ni l'autre.

## 12.7 SOUS LE CAPOT — objets en mémoire

Quand tu écris `var alice = Utilisateur('Alice', 25);` :

1. Le runtime **alloue de la mémoire sur le heap** pour stocker les champs de l'objet (`nom`, `age`).
2. Le constructeur s'exécute : il initialise ces champs avec les valeurs reçues.
3. `alice` (la variable) reçoit une **référence** (une adresse) vers cet objet — exactement comme pour une `String` ou une `List` (Chapitre 4.8) : les objets sont *toujours* des références en Dart.
4. Chaque appel de méthode (`alice.seSaluer()`) reçoit implicitement une référence vers l'objet courant, accessible via le mot-clé **`this`** à l'intérieur de la méthode.
5. Quand plus aucune variable ne référence l'objet, le **garbage collector** libère cette mémoire — tu n'as jamais à le faire toi-même, contrairement à des langages comme C.

## 12.8 `static` — champs et méthodes de classe

```dart
class Compteur {
  static int total = 0;   // partagé par TOUTES les instances

  Compteur() {
    total++;
  }

  static void afficherTotal() {
    print('Total créé : $total');
  }
}

void main() {
  Compteur();
  Compteur();
  Compteur();
  Compteur.afficherTotal();  // Total créé : 3
}
```

**L'idée.** Un membre `static` appartient à la **classe elle-même**, pas à une instance particulière — il n'y a qu'**une seule copie** en mémoire, partagée. On y accède via le nom de la classe (`Compteur.afficherTotal()`), jamais via une instance (`alice.total` ne fonctionnerait pas pour un champ static). Une méthode `static` ne peut pas utiliser `this`, puisqu'elle n'est liée à aucun objet précis.

**Mauvaise pratique.** Abuser de `static` pour simuler des « variables globales » partout dans un projet rend le code difficile à tester (l'état est partagé et persiste entre les tests) et à raisonner (n'importe quel code peut le modifier depuis n'importe où). Réserve `static` aux cas où le concept est réellement lié à la classe entière (compteurs, constantes, factories comme 12.6).

---

## Exercices — Chapitre 12

### À toi de jouer

**Facile.** Crée une classe `Livre` avec `titre`, `auteur`, `annee`, et une méthode `resume()` qui affiche ces trois informations sur une ligne.

**Intermédiaire.** Ajoute à `Livre` un getter `age` qui calcule `anneeActuelle - annee` (utilise une constante `anneeActuelle = 2026`).

**Intermédiaire.** Crée une classe `CompteBancaire` avec un champ privé `_solde` (le `_` le rend privé au fichier), une méthode `deposer(double montant)`, une méthode `retirer(double montant)` qui refuse si le solde est insuffisant, et un getter `solde`.

**Difficile.** Crée une classe `IdGenerator` en singleton (via `factory`) avec une méthode `genererId()` qui retourne un entier incrémenté à chaque appel, partagé par toute l'application.

**Réflexion.** Pourquoi un constructeur `const` exige-t-il que tous les champs soient `final` ?

### Correction

**Facile.**
```dart
class Livre {
  String titre;
  String auteur;
  int annee;

  Livre(this.titre, this.auteur, this.annee);

  void resume() {
    print('$titre par $auteur ($annee)');
  }
}
```

**Intermédiaire 1.**
```dart
class Livre {
  String titre;
  String auteur;
  int annee;

  Livre(this.titre, this.auteur, this.annee);

  int get age => 2026 - annee;
}
```

**Intermédiaire 2.**
```dart
class CompteBancaire {
  double _solde = 0;

  double get solde => _solde;

  void deposer(double montant) {
    _solde += montant;
  }

  void retirer(double montant) {
    if (montant > _solde) {
      print('Solde insuffisant');
      return;
    }
    _solde -= montant;
  }
}
```

**Difficile.**
```dart
class IdGenerator {
  static final IdGenerator _instance = IdGenerator._interne();
  int _dernierId = 0;

  factory IdGenerator() => _instance;
  IdGenerator._interne();

  int genererId() => ++_dernierId;
}

void main() {
  var gen = IdGenerator();
  print(gen.genererId());  // 1
  print(gen.genererId());  // 2
  print(IdGenerator().genererId());  // 3 — même instance, même compteur
}
```

**Réflexion.** Parce qu'un objet `const` est **canonicalisé** : deux objets `const` identiques créés séparément pointent vers **le même emplacement mémoire**, figé dès la compilation. Si un champ pouvait changer après coup, cette identité partagée deviendrait incohérente — modifier l'objet via une référence changerait "toutes" les instances `const` identiques, ce qui viole toute la logique de l'immuabilité que `const` promet.

---

# CHAPITRE 13 — HÉRITAGE ET POLYMORPHISME

## 13.1 Le problème que l'héritage résout

Imagine `Chien` et `Chat`, deux classes qui partagent `nom`, `age`, et une méthode `manger()`, mais diffèrent sur `faireDuBruit()`. Sans héritage, il faudrait dupliquer `nom`, `age` et `manger()` dans chaque classe — toute correction devrait être répétée partout.

**La solution.** L'héritage permet à une classe (la **sous-classe**) de réutiliser les champs et méthodes d'une autre (la **superclasse**), en n'ajoutant ou ne redéfinissant que ce qui diffère.

## 13.2 `extends` et `super`

```dart
class Animal {
  String nom;
  Animal(this.nom);

  void manger() => print('$nom mange');
}

class Chien extends Animal {
  Chien(super.nom);  // transmet le paramètre au constructeur parent

  void aboyer() => print('$nom aboie');
}

void main() {
  var rex = Chien('Rex');
  rex.manger();   // hérité de Animal : Rex mange
  rex.aboyer();   // propre à Chien : Rex aboie
}
```

`super.nom` (Dart 2.17+) transmet directement le paramètre au constructeur de la superclasse, équivalent à l'ancienne syntaxe `Chien(String nom) : super(nom);`.

## 13.3 `@override` — redéfinir un comportement

```dart
class Animal {
  String nom;
  Animal(this.nom);

  void faireDuBruit() => print('$nom fait un bruit');
}

class Chat extends Animal {
  Chat(super.nom);

  @override
  void faireDuBruit() => print('$nom miaule');
}
```

`@override` est une **annotation** : elle n'est pas strictement obligatoire pour que le code fonctionne, mais elle demande au compilateur de vérifier que tu redéfinis bien une méthode qui existe réellement dans la superclasse — sans elle, une faute de frappe dans le nom créerait silencieusement une nouvelle méthode au lieu de redéfinir l'existante.

## 13.4 Polymorphisme

```dart
void fairesDuBruitPourTous(List<Animal> animaux) {
  for (var animal in animaux) {
    animal.faireDuBruit();  // appelle la BONNE version selon le type réel
  }
}

void main() {
  var animaux = [Chien('Rex'), Chat('Félix'), Animal('Créature')];
  fairesDuBruitPourTous(animaux);
  // Rex fait un bruit (pas redéfini dans Chien)
  // Félix miaule
  // Créature fait un bruit
}
```

**L'idée.** Le **polymorphisme** permet de traiter des objets de sous-classes différentes de façon uniforme (ici, tous comme des `Animal`), tout en laissant chaque objet exécuter **sa propre version** de la méthode. La fonction `fairesDuBruitPourTous` ne connaît que `Animal` — elle n'a même pas besoin de savoir qu'il existe des `Chien` ou des `Chat`.

## 13.5 Classes abstraites

```dart
abstract class Forme {
  double aire();  // pas de corps : chaque sous-classe DOIT l'implémenter
  void afficher() => print('Aire : ${aire()}');  // corps normal, hérité tel quel
}

class Cercle extends Forme {
  double rayon;
  Cercle(this.rayon);

  @override
  double aire() => 3.14159 * rayon * rayon;
}

void main() {
  // var f = Forme();  // ERREUR : une classe abstraite ne peut pas être instanciée directement
  var c = Cercle(5);
  c.afficher();  // Aire : 78.53975
}
```

**Le problème que ça résout.** `Forme` toute seule n'a pas de sens concret — quelle serait « l'aire » d'une forme sans préciser laquelle ? `abstract` interdit d'instancier `Forme` directement, tout en fournissant un plan commun que toutes les sous-classes concrètes doivent suivre (`aire()` obligatoire), et du comportement partagé prêt à l'emploi (`afficher()`).

## 13.6 SOUS LE CAPOT — dispatch dynamique (vtable)

Comment `animal.faireDuBruit()` sait-il, à l'exécution, quelle version appeler (celle de `Chien`, `Chat`, ou `Animal`) alors que la variable est typée `Animal` ?

Chaque classe possède une **table de méthodes virtuelles** (souvent appelée *vtable*), une structure interne qui associe chaque nom de méthode à l'implémentation réellement utilisée pour cette classe précise. Quand un objet est créé, il porte une référence vers la vtable de **sa classe réelle** (`Chien`, pas `Animal`, même si la variable qui le référence est typée `Animal`). À l'appel, le runtime consulte cette vtable — pas le type déclaré de la variable — pour trouver la bonne méthode. C'est ce mécanisme, appelé **dispatch dynamique**, qui rend le polymorphisme possible : la décision de "quelle méthode exécuter" est prise à l'exécution, en fonction du type **réel** de l'objet.

## 13.7 Constructeurs et héritage

```dart
class Vehicule {
  String marque;
  Vehicule(this.marque) {
    print('Vehicule construit : $marque');
  }
}

class Voiture extends Vehicule {
  int nbPortes;
  Voiture(super.marque, this.nbPortes) {
    print('Voiture construite : $nbPortes portes');
  }
}

void main() {
  Voiture('Toyota', 4);
  // Vehicule construit : Toyota   <- le constructeur PARENT s'exécute D'ABORD
  // Voiture construite : 4 portes
}
```

**Règle importante.** Le constructeur de la superclasse s'exécute **toujours avant** le corps du constructeur de la sous-classe — on ne peut pas construire correctement la partie "spécifique" d'un objet avant que sa partie "générale" n'existe déjà.

---

## Exercices — Chapitre 13

### À toi de jouer

**Facile.** Crée une classe `Employe` (`nom`, `salaireBase`) avec une méthode `calculerSalaire()` qui retourne `salaireBase`. Crée une sous-classe `Manager` qui redéfinit `calculerSalaire()` pour ajouter une prime de 20%.

**Intermédiaire.** Crée une classe abstraite `Instrument` avec une méthode abstraite `jouer()`. Crée `Guitare` et `Piano` qui l'implémentent chacune différemment. Écris une fonction qui prend une `List<Instrument>` et appelle `jouer()` sur chacun.

**Difficile.** Explique, avec l'exemple `fairesDuBruitPourTous` de 13.4, pourquoi cette fonction n'a jamais besoin d'être modifiée même si tu ajoutes une nouvelle sous-classe `Oiseau extends Animal` plus tard.

**Réflexion.** Pourquoi Dart empêche-t-il d'instancier directement une classe `abstract` ?

### Correction

**Facile.**
```dart
class Employe {
  String nom;
  double salaireBase;
  Employe(this.nom, this.salaireBase);

  double calculerSalaire() => salaireBase;
}

class Manager extends Employe {
  Manager(super.nom, super.salaireBase);

  @override
  double calculerSalaire() => salaireBase * 1.2;
}
```

**Intermédiaire.**
```dart
abstract class Instrument {
  void jouer();
}

class Guitare extends Instrument {
  @override
  void jouer() => print('Gratte les cordes');
}

class Piano extends Instrument {
  @override
  void jouer() => print('Appuie sur les touches');
}

void jouerTous(List<Instrument> instruments) {
  for (var i in instruments) {
    i.jouer();
  }
}
```

**Difficile.** Parce que `fairesDuBruitPourTous` ne dépend que de l'**interface commune** `Animal` (le fait que `faireDuBruit()` existe), pas des classes concrètes. Grâce au dispatch dynamique (13.6), chaque objet — y compris un futur `Oiseau` jamais vu par cette fonction au moment où elle a été écrite — appellera automatiquement sa propre version de la méthode. C'est le principe **ouvert/fermé** : le code est ouvert à l'extension (nouvelles sous-classes) sans devoir être modifié (fermé aux changements).

**Réflexion.** Parce qu'une classe abstraite représente un concept **incomplet** par construction — elle peut contenir des méthodes sans corps (comme `aire()` dans `Forme`), qui n'ont tout simplement rien à exécuter tant qu'une sous-classe ne les a pas implémentées. Autoriser son instanciation directe créerait des objets dont certaines méthodes n'auraient aucune implémentation à appeler, un état incohérent que le compilateur préfère interdire dès la compilation.

---

# CHAPITRE 14 — INTERFACES, MIXINS ET CLASS MODIFIERS

## 14.1 Dart n'a pas de mot-clé `interface` séparé

Contrairement à Java ou C#, Dart n'a pas de mot-clé dédié `interface`. **Toute classe définit implicitement une interface** — l'ensemble de ses méthodes et champs publics — que n'importe quelle autre classe peut choisir d'implémenter avec `implements`.

```dart
class Volant {
  void voler() => print('Je vole');
}

class Nageur {
  void nager() => print('Je nage');
}

class Canard implements Volant, Nageur {
  @override
  void voler() => print('Le canard vole');

  @override
  void nager() => print('Le canard nage');
}
```

**Différence essentielle avec `extends` :** `implements` n'hérite d'**aucune implémentation** — seulement de la signature (les méthodes à fournir). Chaque méthode listée dans l'interface **doit** être réécrite entièrement dans la classe qui implémente, même si `Volant.voler()` avait un corps. C'est pourquoi une classe peut `implements` **plusieurs** interfaces à la fois (`Volant, Nageur` ci-dessus), alors qu'elle ne peut `extends` qu'**une seule** superclasse : il n'y a pas d'ambiguïté possible sur "quel corps hériter" puisqu'aucun corps n'est hérité.

## 14.2 `with` — les mixins

**Le problème.** `extends` limite à une seule superclasse. Mais parfois, on veut réutiliser un comportement (avec son implémentation, pas juste sa signature) dans plusieurs familles de classes sans lien de parenté entre elles.

```dart
mixin Journalisable {
  void log(String message) => print('[LOG] $message');
}

mixin Horodatable {
  DateTime get creeLe => DateTime.now();
}

class Commande with Journalisable, Horodatable {
  String produit;
  Commande(this.produit);
}

void main() {
  var c = Commande('Ordinateur');
  c.log('Commande créée pour ${c.produit}');  // [LOG] Commande créée pour Ordinateur
}
```

**L'idée.** Un `mixin` fournit une implémentation **prête à l'emploi** qu'on "mélange" dans une classe avec `with`, sans passer par une relation d'héritage classique. Une classe peut utiliser **plusieurs** mixins à la fois — c'est la façon dont Dart contourne l'absence d'héritage multiple tout en évitant ses pièges classiques (l'ambiguïté du "problème du diamant").

## 14.3 Ordre de résolution avec plusieurs mixins

```dart
class Base {
  void saluer() => print('Base');
}

mixin A {
  void saluer() => print('A');
}

mixin B {
  void saluer() => print('B');
}

class Combinee extends Base with A, B {}

void main() {
  Combinee().saluer();  // 'B' — le DERNIER mixin de la liste "gagne"
}
```

**SOUS LE CAPOT.** Dart linéarise la chaîne comme `Base → A → B → Combinee`, chaque élément à droite pouvant "voir" et redéfinir ce qui vient avant lui. Le mixin le plus à droite dans la liste `with A, B` est donc le plus proche de la classe finale, et sa version l'emporte en cas de méthode partagée entre plusieurs mixins.

## 14.4 class modifiers (Dart 3+)

Dart 3 a introduit des modificateurs de classe pour mieux contrôler comment une classe peut être utilisée en dehors de sa propre bibliothèque :

| Modificateur | Effet |
|---|---|
| `base` | Interdit `implements` en dehors du fichier ; force à hériter par `extends` |
| `interface` | Interdit `extends` en dehors du fichier ; force à passer par `implements` |
| `final` | Interdit toute sous-classe (`extends`, `implements`, `with`) en dehors du fichier |
| `sealed` | Comme `final`, mais permet un `switch` exhaustif vérifié à la compilation (voir Chapitre 17) |
| `mixin class` | Une classe utilisable à la fois comme classe normale et comme mixin |

```dart
sealed class Resultat {}
class Succes extends Resultat {
  final String donnees;
  Succes(this.donnees);
}
class Echec extends Resultat {
  final String erreur;
  Echec(this.erreur);
}

String traiter(Resultat r) => switch (r) {
  Succes(donnees: var d) => 'OK : $d',
  Echec(erreur: var e) => 'Erreur : $e',
  // pas besoin de "default" : le compilateur SAIT que ce sont les deux seuls cas possibles
};
```

**Pourquoi ça existe.** Avant Dart 3, n'importe quelle classe pouvait être étendue ou implémentée par n'importe qui, même quand l'auteur original n'avait pas prévu ce cas d'usage — source de bugs subtils quand une bibliothèque évolue. Les *class modifiers* rendent explicite, dès la déclaration, la façon dont une classe est censée être utilisée.

## 14.5 Quand utiliser quoi

| Besoin | Choix |
|---|---|
| Réutiliser une implémentation, relation "est un" claire, une seule superclasse suffit | `extends` |
| Garantir qu'une classe respecte un contrat (méthodes), sans réutiliser de code | `implements` |
| Réutiliser un comportement dans plusieurs familles de classes indépendantes | `mixin` + `with` |
| Empêcher toute extension externe d'une classe fermée | `final class` |
| Modéliser un nombre fixe et connu de variantes, avec vérification exhaustive | `sealed class` |

---

## Exercices — Chapitre 14

### À toi de jouer

**Facile.** Crée un mixin `Comparable2` avec une méthode `comparerA(dynamic autre)`. Applique-le à une classe `Produit` avec un champ `prix`, en comparant les prix.

**Intermédiaire.** Crée deux interfaces implicites `Stockable` (`void stocker()`) et `Perissable` (`bool estPerime()`). Crée une classe `Fruit implements Stockable, Perissable` qui implémente les deux.

**Difficile.** Modélise `FormePaiement` en `sealed class` avec trois sous-classes : `CarteBancaire`, `Especes`, `MobileMoney` (pense à `HackSam` : très pertinent au Cameroun !). Écris une fonction `fraisTraitement(FormePaiement f)` avec un `switch` exhaustif.

**Réflexion.** Pourquoi une classe peut-elle `implements` plusieurs interfaces mais `extends` une seule superclasse ?

### Correction

**Facile.**
```dart
mixin Comparable2 {
  int comparerA(dynamic autre);
}

class Produit with Comparable2 {
  double prix;
  Produit(this.prix);

  @override
  int comparerA(dynamic autre) {
    if (autre is! Produit) return 0;
    return prix.compareTo(autre.prix);
  }
}
```

**Intermédiaire.**
```dart
class Stockable {
  void stocker() {}
}

class Perissable {
  bool estPerime() => false;
}

class Fruit implements Stockable, Perissable {
  DateTime dateExpiration;
  Fruit(this.dateExpiration);

  @override
  void stocker() => print('Fruit stocké au frais');

  @override
  bool estPerime() => DateTime.now().isAfter(dateExpiration);
}
```

**Difficile.**
```dart
sealed class FormePaiement {}

class CarteBancaire extends FormePaiement {}
class Especes extends FormePaiement {}
class MobileMoney extends FormePaiement {
  String operateur;
  MobileMoney(this.operateur);
}

double fraisTraitement(FormePaiement f) => switch (f) {
  CarteBancaire() => 150,
  Especes() => 0,
  MobileMoney(operateur: 'Orange Money') => 50,
  MobileMoney() => 75,
};
```

**Réflexion.** `implements` n'hérite d'aucune implémentation, donc plusieurs interfaces peuvent être combinées sans ambiguïté : chaque méthode doit de toute façon être réécrite entièrement. `extends` hérite d'un vrai comportement concret ; autoriser plusieurs superclasses créerait le "problème du diamant" (si deux superclasses définissent différemment la même méthode héritée, laquelle utiliser ?) — Dart évite ce problème en limitant `extends` à une seule classe, et en réglant la réutilisation multiple de comportement via les mixins, dont l'ordre de résolution est explicite et prévisible (14.3).

---

## Quiz — Niveau 3 (Chapitres 12 à 14) — 20 questions

1. Quelle est la différence entre une classe et un objet ?
2. À quoi sert la syntaxe `this.x` dans un constructeur ?
3. Pourquoi une classe peut-elle avoir plusieurs constructeurs nommés ?
4. Quelle condition un champ doit-il remplir pour qu'un constructeur `const` soit valide ?
5. Quand un constructeur `factory` est-il préférable à un constructeur normal ?
6. Que fait un getter, syntaxiquement, par rapport à une méthode normale ?
7. Où vit un membre `static` en mémoire : une copie par instance, ou une seule copie partagée ?
8. Que permet `extends` que `implements` ne permet pas ?
9. Pourquoi `@override` n'est-il pas strictement obligatoire, mais fortement recommandé ?
10. Qu'est-ce que le polymorphisme, en une phrase ?
11. Pourquoi une classe `abstract` ne peut-elle pas être instanciée directement ?
12. Quel mécanisme interne permet au dispatch dynamique de choisir la bonne méthode à l'exécution ?
13. Dans quel ordre s'exécutent les constructeurs parent et enfant lors d'un héritage ?
14. Quelle est la différence fondamentale entre `extends` et `implements` en termes de code hérité ?
15. À quoi sert un `mixin`, et avec quel mot-clé l'applique-t-on à une classe ?
16. Si deux mixins définissent la même méthode, lequel "gagne" ?
17. Que garantit le modificateur `sealed` qu'un `switch` peut exploiter ?
18. Que garantit le modificateur `final` sur une classe ?
19. Que garantit le modificateur `interface` sur une classe ?
20. Pourquoi Dart limite-t-il `extends` à une seule superclasse ?

### Réponses au quiz

1. Une classe est un plan/modèle ; un objet est une instance concrète créée à partir de ce plan, avec ses propres valeurs.
2. Elle affecte directement le paramètre reçu au champ du même nom, sans avoir à l'écrire explicitement dans le corps du constructeur.
3. Parce qu'une classe n'a qu'un seul constructeur "par défaut", mais souvent plusieurs façons logiques et nommées de construire un objet ont du sens.
4. Tous ses champs doivent être `final` (ou `const`) — un objet `const` doit être entièrement figé et calculable à la compilation.
5. Quand la création doit retourner un objet existant (singleton) ou une instance d'une sous-classe différente selon les paramètres — ce qu'un constructeur classique ne peut pas faire.
6. Il se lit comme un champ, sans parenthèses à l'appel, même s'il exécute du code (souvent un calcul dérivé).
7. Une seule copie partagée par toutes les instances de la classe.
8. `extends` hérite du **comportement concret** (l'implémentation) de la superclasse, pas seulement de sa signature.
9. Il ne change rien à l'exécution du programme lui-même, mais demande au compilateur de vérifier qu'une méthode du même nom existe bien dans la superclasse, évitant une faute de frappe silencieuse.
10. La capacité à traiter des objets de sous-classes différentes de façon uniforme, chacun exécutant sa propre version d'une méthode partagée.
11. Parce qu'elle peut contenir des méthodes sans corps ; l'instancier créerait un objet incapable d'exécuter certaines de ses propres méthodes.
12. La vtable (table de méthodes virtuelles) : chaque objet porte une référence vers celle de sa classe **réelle**, consultée à l'exécution.
13. Le constructeur de la superclasse s'exécute toujours en premier, avant le corps du constructeur de la sous-classe.
14. `extends` hérite du code (implémentation) ; `implements` n'hérite que du contrat (signatures), tout doit être réécrit.
15. À réutiliser un comportement concret dans plusieurs familles de classes indépendantes ; on l'applique avec `with`.
16. Le mixin le plus à droite dans la liste `with A, B, ...` (le plus proche de la classe finale dans la linéarisation).
17. Qu'un `switch` sur ce type peut être vérifié exhaustif à la compilation, sans nécessiter de `default`, puisque toutes les sous-classes sont connues et déclarées dans le même fichier.
18. Qu'aucune classe en dehors du fichier ne peut l'étendre, l'implémenter, ni l'utiliser comme mixin.
19. Qu'aucune classe en dehors du fichier ne peut l'étendre avec `extends` — seul `implements` est autorisé à l'extérieur.
20. Pour éviter le "problème du diamant" : si deux superclasses définissaient différemment la même méthode héritée, il y aurait une ambiguïté sur quelle version utiliser.

## Résumé du Niveau 3

- Une classe regroupe données (champs) et comportements (méthodes) ; un objet en est une instance concrète, allouée sur le heap.
- Les constructeurs nommés, `const`, et `factory` couvrent des besoins de création différents : formes multiples, immuabilité figée à la compilation, contrôle total de l'objet retourné.
- `extends` hérite d'une implémentation complète (une seule superclasse possible) ; `implements` n'hérite que d'un contrat (plusieurs interfaces possibles) ; `mixin`/`with` réutilise du comportement concret dans des familles de classes indépendantes.
- Le polymorphisme et le dispatch dynamique permettent d'écrire du code qui reste correct même quand de nouvelles sous-classes apparaissent plus tard.
- Les *class modifiers* de Dart 3 (`base`, `interface`, `final`, `sealed`, `mixin class`) rendent explicite la façon dont une classe est censée être étendue — `sealed` en particulier active la vérification exhaustive des `switch`.

\newpage

# NIVEAU 4 — FONCTIONNALITÉS MODERNES

# CHAPITRE 15 — GENERICS

## 15.1 Le problème que les generics résolvent

```dart
class BoiteInt {
  int contenu;
  BoiteInt(this.contenu);
}

class BoiteString {
  String contenu;
  BoiteString(this.contenu);
}
```

Dupliquer une classe pour chaque type qu'elle doit contenir est intenable — une `BoiteDouble`, une `BoiteBool`... Une alternative naïve serait d'utiliser `dynamic`, mais on perdrait alors toute vérification de type (Chapitre 4.4), avec le risque de mélanger des types incompatibles sans que le compilateur ne s'en aperçoive.

**La solution.** Les **generics** permettent d'écrire une classe ou une fonction **une seule fois**, paramétrée par un type qui sera précisé à l'utilisation, tout en gardant une vérification de type complète.

## 15.2 Classes génériques

```dart
class Boite<T> {
  T contenu;
  Boite(this.contenu);

  void afficher() => print('Contenu : $contenu');
}

void main() {
  var boiteEntier = Boite<int>(42);
  var boiteTexte = Boite<String>('Bonjour');

  boiteEntier.afficher();  // Contenu : 42
  // boiteEntier.contenu = 'oups';  // ERREUR de compilation : String au lieu de int
}
```

`T` est un **paramètre de type** — un nom conventionnel (comme `i` pour un index de boucle) qui représente "le type que cette boîte particulière contiendra". `Boite<int>` et `Boite<String>` sont deux **types distincts** aux yeux du compilateur, même s'ils partagent le même code source.

## 15.3 Méthodes génériques

```dart
T premier<T>(List<T> liste) {
  return liste[0];
}

void main() {
  print(premier<int>([1, 2, 3]));       // 1
  print(premier(['a', 'b']));           // 'a' — Dart infère T = String, pas besoin de le préciser
}
```

Comme pour les classes, une fonction seule peut aussi être paramétrée par un type — très utile pour des fonctions utilitaires générales (`List<T>` du SDK en est un exemple omniprésent).

## 15.4 Contraintes de type (`extends`)

```dart
class Classement<T extends Comparable<T>> {
  List<T> elements = [];

  void ajouter(T element) => elements.add(element);

  T max() {
    return elements.reduce((a, b) => a.compareTo(b) > 0 ? a : b);
  }
}

void main() {
  var c = Classement<int>();
  c.ajouter(5);
  c.ajouter(9);
  c.ajouter(2);
  print(c.max());  // 9
}
```

**Le problème que ça résout.** Sans contrainte, `T` pourrait être n'importe quoi — y compris un type qui n'a pas de méthode `compareTo()`, ce dont `max()` a besoin. `T extends Comparable<T>` (ici, "extends" au sens des generics signifie "doit implémenter ou étendre") garantit à la compilation que **seuls** les types qui savent se comparer entre eux (`int`, `String`, `DateTime`...) peuvent être utilisés avec `Classement`.

## 15.5 Generics avec plusieurs paramètres de type

```dart
class Paire<A, B> {
  A premier;
  B second;
  Paire(this.premier, this.second);

  @override
  String toString() => '($premier, $second)';
}

void main() {
  var p = Paire<String, int>('Alice', 25);
  print(p);  // (Alice, 25)
}
```

Les collections du SDK utilisent ce mécanisme : `Map<K, V>` est une classe générique à deux paramètres de type (clé, valeur).

## 15.6 SOUS LE CAPOT — effacement de type et réification

Dart utilise une réification **partielle** des generics : contrairement à Java (où les generics sont "effacés" à la compilation et invisibles à l'exécution), Dart **conserve** l'information de type à l'exécution.

```dart
void main() {
  var liste = <int>[1, 2, 3];
  print(liste is List<int>);     // true
  print(liste.runtimeType);      // List<int>
}
```

C'est ce qui rend possible des vérifications comme `liste is List<String>` à l'exécution, et explique pourquoi une erreur de type sur un generic est détectée fiablement même dans des cas dynamiques — un avantage par rapport aux langages qui effacent complètement cette information.

---

## Exercices — Chapitre 15

### À toi de jouer

**Facile.** Crée une classe générique `Pile<T>` (une *stack*) avec `empiler(T element)`, `depiler()` qui retourne et retire le dernier élément, et `estVide`.

**Intermédiaire.** Crée une fonction générique `dernier<T>(List<T> liste)` qui retourne le dernier élément.

**Difficile.** Crée une classe `Cache<K, V>` avec une `Map<K, V>` interne, une méthode `obtenir(K cle, V Function() sinon)` qui retourne la valeur en cache si elle existe, sinon calcule `sinon()`, la stocke, et la retourne.

**Réflexion.** Pourquoi `T extends Comparable<T>` est-il nécessaire pour `Classement<T>.max()`, alors que rien n'empêcherait techniquement d'écrire `elements.reduce((a, b) => a > b ? a : b)` directement ?

### Correction

**Facile.**
```dart
class Pile<T> {
  final List<T> _elements = [];

  void empiler(T element) => _elements.add(element);

  T depiler() => _elements.removeLast();

  bool get estVide => _elements.isEmpty;
}
```

**Intermédiaire.**
```dart
T dernier<T>(List<T> liste) => liste[liste.length - 1];
```

**Difficile.**
```dart
class Cache<K, V> {
  final Map<K, V> _donnees = {};

  V obtenir(K cle, V Function() sinon) {
    if (_donnees.containsKey(cle)) {
      return _donnees[cle] as V;
    }
    var valeur = sinon();
    _donnees[cle] = valeur;
    return valeur;
  }
}
```

**Réflexion.** L'opérateur `>` n'est défini que sur les types numériques (`num`) en Dart — il ne fonctionnerait pas sur `String`, `DateTime`, ou n'importe quel type personnalisé, même si celui-ci a une notion logique d'ordre. `Comparable<T>.compareTo()` est le contrat générique que **tout** type "comparable" implémente (y compris `String`, `DateTime`), donc contraindre `T` à `Comparable<T>` permet à `Classement<T>` de fonctionner avec n'importe lequel de ces types, pas seulement les nombres.

---

# CHAPITRE 16 — EXTENSIONS

## 16.1 Le problème que les extensions résolvent

Tu ne contrôles pas le code source de `String`, `int`, ou d'un type venant d'un package externe. Si tu veux leur ajouter une méthode utilitaire (par exemple, vérifier si une `String` est un email valide), tu ne peux ni modifier leur fichier source, ni les faire hériter d'une nouvelle classe (`String` est `final` dans le SDK, entre autres raisons).

**La solution.** Une **extension** ajoute des méthodes (et des getters/setters) à un type existant, **sans le modifier** et sans hériter de lui.

## 16.2 Syntaxe

```dart
extension EmailValidation on String {
  bool get estEmailValide {
    return RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$').hasMatch(this);
  }
}

void main() {
  print('alice@example.com'.estEmailValide);  // true
  print('pas-un-email'.estEmailValide);       // false
}
```

`on String` déclare le type étendu. À l'intérieur, `this` fait référence à l'instance de `String` sur laquelle la méthode/le getter est appelé — exactement comme dans une classe normale.

## 16.3 Extensions avec generics

```dart
extension ListeUtiles<T> on List<T> {
  T? premierOuNull() => isEmpty ? null : first;
}

void main() {
  print([1, 2, 3].premierOuNull());  // 1
  print(<int>[].premierOuNull());    // null
}
```

## 16.4 Extensions nommées et non nommées

```dart
extension on int {
  bool get estPair => this % 2 == 0;
}

void main() {
  print(4.estPair);  // true
}
```

Une extension peut être **anonyme** (sans nom après `extension`) si elle n'a pas besoin d'être importée/exportée sélectivement ailleurs. Nommer l'extension (`extension EmailValidation on String`) devient utile pour la documentation, ou si deux extensions risquent d'entrer en conflit (voir 16.5).

## 16.5 Limites des extensions

- **Pas de nouveaux champs d'instance** : une extension ne peut ajouter que des méthodes, getters, setters, ou membres statiques — jamais de champ stockant une vraie donnée sur chaque instance existante.
- **Résolution statique** : la méthode d'extension appelée dépend du **type déclaré** de la variable à la compilation, pas de son type réel à l'exécution (contrairement au dispatch dynamique du Chapitre 13.6).

```dart
extension Salutation on Object {
  String saluer() => 'Bonjour, Object générique';
}

extension SalutationString on String {
  String saluer() => 'Bonjour, String précis';
}

void main() {
  Object valeur = 'texte';
  print(valeur.saluer());       // 'Bonjour, Object générique' — type déclaré = Object
  print('texte'.saluer());      // 'Bonjour, String précis' — type déclaré = String
}
```

**Erreur fréquente.** Croire qu'une extension se comporte comme une méthode héritée (dispatch dynamique). Si deux extensions s'appliquent au même type déclaré et qu'aucune n'est explicitement importée avec un préfixe pour lever l'ambiguïté, le compilateur signale un conflit plutôt que de deviner.

---

## Exercices — Chapitre 16

### À toi de jouer

**Facile.** Crée une extension sur `int` avec un getter `estPremier` qui vérifie si le nombre est premier.

**Intermédiaire.** Crée une extension sur `String` avec une méthode `capitaliser()` qui met la première lettre en majuscule (le reste inchangé).

**Difficile.** Crée une extension générique `StatsList<T extends num>` sur `List<T>` avec des getters `moyenne` et `somme`.

**Réflexion.** Pourquoi une extension ne peut-elle pas ajouter de nouveau champ d'instance à `String`, alors qu'elle peut ajouter un getter qui semble se comporter presque pareil ?

### Correction

**Facile.**
```dart
extension NombrePremier on int {
  bool get estPremier {
    if (this < 2) return false;
    for (int i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}
```

**Intermédiaire.**
```dart
extension Capitalisation on String {
  String capitaliser() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}
```

**Difficile.**
```dart
extension StatsList<T extends num> on List<T> {
  num get somme => fold(0, (acc, n) => acc + n);
  double get moyenne => isEmpty ? 0 : somme / length;
}
```

**Réflexion.** Un champ d'instance a besoin d'un **emplacement mémoire réel** dans chaque objet créé — mais les objets `String` existants ont déjà été alloués (par le SDK, avant même que ton extension n'existe) avec une structure mémoire fixe qui ne prévoit pas cet espace. Un getter, en revanche, n'est qu'une **fonction** qui *calcule* une valeur à la demande à partir de ce qui existe déjà (`this`) — il ne nécessite aucun espace mémoire supplémentaire sur l'objet, donc peut être ajouté après coup sans toucher à sa structure.

---

# CHAPITRE 17 — ENUMS, RECORDS ET PATTERNS

## 17.1 `enum` simple

**Le problème.** Une variable `String statut = 'actif'` peut recevoir n'importe quelle chaîne — `'actf'` (faute de frappe), `'ACTIF'` (casse différente) — sans que le compilateur ne le remarque.

```dart
enum Statut { actif, inactif, suspendu }

void main() {
  Statut s = Statut.actif;
  print(s);              // Statut.actif
  print(s.name);         // 'actif'
  print(Statut.values);  // [Statut.actif, Statut.inactif, Statut.suspendu]
}
```

**L'idée.** Un `enum` définit un ensemble **fini et fermé** de valeurs possibles, vérifié à la compilation — impossible d'assigner une valeur en dehors de cette liste.

## 17.2 `enum` enrichi (Dart 2.17+)

```dart
enum Plan {
  gratuit(giga: 1, prix: 0),
  standard(giga: 10, prix: 2000),
  premium(giga: 100, prix: 5000);

  final int giga;
  final int prix;
  const Plan({required this.giga, required this.prix});

  String get description => '$giga Go pour $prix FCFA';
}

void main() {
  print(Plan.standard.description);  // 10 Go pour 2000 FCFA
}
```

**L'idée.** Depuis Dart 2.17, un `enum` peut avoir des champs, un constructeur `const`, et des méthodes — comme une classe presque normale, sauf que l'ensemble de ses instances est **entièrement connu et figé** à la compilation (`Plan.values` contient exactement ces trois éléments, jamais plus).

## 17.3 Records (Dart 3+)

**Le problème.** Retourner plusieurs valeurs depuis une fonction obligeait auparavant à créer une classe dédiée, même pour un usage ponctuel, ou à utiliser une `Map`/`List` qui perd la sécurité de type.

```dart
(String, int) analyserNom(String nomComplet) {
  var parties = nomComplet.split(' ');
  return (parties[0], parties.length);
}

void main() {
  var (prenom, nbMots) = analyserNom('Samy Michel Viery');
  print(prenom);   // 'Samy'
  print(nbMots);   // 3
}
```

Un **record** `(String, int)` est un type **anonyme et immuable** qui regroupe plusieurs valeurs, sans avoir besoin de déclarer de classe. Deux records avec les mêmes valeurs dans les mêmes positions sont égaux (`==`), contrairement à deux objets de classe distincts.

### Records nommés

```dart
({String nom, int age}) creerPersonne() {
  return (nom: 'Alice', age: 25);
}

void main() {
  var p = creerPersonne();
  print('${p.nom} a ${p.age} ans');
}
```

## 17.4 Destructuring (déstructuration)

```dart
var (x, y) = (10, 20);
print(x + y);  // 30

var {nom: n, age: a} = {'nom': 'Bob', 'age': 30};  // déstructuration de Map aussi

for (var (i, valeur) in ['a', 'b', 'c'].indexed) {
  print('$i: $valeur');
}
```

La déstructuration extrait plusieurs valeurs d'une structure (record, `List`, `Map`, objet) en une seule instruction, plutôt que d'accéder à chaque champ séparément.

## 17.5 Patterns — `switch` et `if-case`

```dart
Object valeur = 42;

switch (valeur) {
  case int n when n > 100:
    print('Grand entier : $n');
  case int n:
    print('Entier : $n');
  case String s:
    print('Texte : $s');
  default:
    print('Autre chose');
}
```

`when` ajoute une **garde** : le `case` ne correspond que si le pattern **et** la condition sont vrais.

```dart
if (valeur case int n when n.isEven) {
  print('$n est un entier pair');
} else {
  print('Ne correspond pas');
}
```

`if-case` teste un pattern unique sans la lourdeur d'un `switch` complet — pratique pour un seul cas à vérifier.

## 17.6 `sealed class` + `switch` exhaustif (rappel enrichi du Chapitre 14)

```dart
sealed class Forme {}
class Cercle extends Forme { final double rayon; Cercle(this.rayon); }
class Carre extends Forme { final double cote; Carre(this.cote); }
class Triangle extends Forme { final double base, hauteur; Triangle(this.base, this.hauteur); }

double calculerAire(Forme f) => switch (f) {
  Cercle(rayon: var r) => 3.14159 * r * r,
  Carre(cote: var c) => c * c,
  Triangle(base: var b, hauteur: var h) => 0.5 * b * h,
};
```

**SOUS LE CAPOT — exhaustivité.** Parce que `Forme` est `sealed`, Dart connaît, dès la compilation, **toutes** ses sous-classes possibles (elles doivent être déclarées dans le même fichier). Le compilateur vérifie alors que le `switch` couvre bien chacune d'elles — si tu ajoutes `class Rectangle extends Forme` sans mettre à jour `calculerAire`, la compilation **échoue** immédiatement, plutôt que de laisser un cas non géré silencieusement planter à l'exécution (comme un `default` oublié l'aurait permis).

---

## Exercices — Chapitre 17

### À toi de jouer

**Facile.** Crée un `enum JourSemaine` avec les 7 jours, et une méthode `estWeekend` (via un enum enrichi).

**Intermédiaire.** Écris une fonction `diviser(int a, int b)` qui retourne un record `(bool succes, double? resultat, String? erreur)` — succès avec résultat si `b != 0`, sinon échec avec un message d'erreur.

**Intermédiaire.** Utilise `if-case` pour vérifier si une variable `Object valeur` est une `List<int>` non vide, et affiche son premier élément si c'est le cas.

**Difficile.** Modélise `EtatCommande` en `sealed class` avec `EnAttente`, `Expediee(String numeroSuivi)`, `Livree(DateTime date)`, `Annulee(String raison)`. Écris une fonction `resume(EtatCommande e)` avec un `switch` exhaustif qui retourne une description textuelle pour chaque cas.

### Correction

**Facile.**
```dart
enum JourSemaine {
  lundi, mardi, mercredi, jeudi, vendredi, samedi, dimanche;

  bool get estWeekend => this == JourSemaine.samedi || this == JourSemaine.dimanche;
}
```

**Intermédiaire 1.**
```dart
(bool succes, double? resultat, String? erreur) diviser(int a, int b) {
  if (b == 0) {
    return (false, null, 'Division par zéro');
  }
  return (true, a / b, null);
}
```

**Intermédiaire 2.**
```dart
void verifier(Object valeur) {
  if (valeur case List<int> liste when liste.isNotEmpty) {
    print('Premier élément : ${liste.first}');
  } else {
    print('Ne correspond pas');
  }
}
```

**Difficile.**
```dart
sealed class EtatCommande {}
class EnAttente extends EtatCommande {}
class Expediee extends EtatCommande {
  final String numeroSuivi;
  Expediee(this.numeroSuivi);
}
class Livree extends EtatCommande {
  final DateTime date;
  Livree(this.date);
}
class Annulee extends EtatCommande {
  final String raison;
  Annulee(this.raison);
}

String resume(EtatCommande e) => switch (e) {
  EnAttente() => 'En attente de traitement',
  Expediee(numeroSuivi: var n) => 'Expédiée, suivi : $n',
  Livree(date: var d) => 'Livrée le $d',
  Annulee(raison: var r) => 'Annulée : $r',
};
```

---

## Quiz — Niveau 4 (Chapitres 15 à 17) — 20 questions

1. À quoi servent les generics, en une phrase ?
2. Que signifie `T` dans `class Boite<T> { ... }` ?
3. `Boite<int>` et `Boite<String>` sont-ils le même type aux yeux du compilateur ?
4. Que garantit `T extends Comparable<T>` dans une classe générique ?
5. Dart efface-t-il les informations de type des generics à l'exécution, comme Java ?
6. À quoi sert une `extension` ?
7. Une extension peut-elle ajouter un nouveau champ d'instance stocké à un type existant ?
8. Quelle est la règle de résolution d'une méthode d'extension : type déclaré ou type réel à l'exécution ?
9. Que garantit un `enum` classique qu'une simple `String` ne garantit pas ?
10. Depuis quelle version de Dart les enums peuvent-ils avoir des champs et des méthodes ?
11. Qu'est-ce qu'un record, en une phrase ?
12. Deux records avec les mêmes valeurs dans le même ordre sont-ils égaux avec `==` ?
13. Qu'apporte la syntaxe `(nom: 'Alice', age: 25)` par rapport à `('Alice', 25)` ?
14. Que fait la déstructuration `var (x, y) = (10, 20);` ?
15. À quoi sert le mot-clé `when` dans un pattern de `switch` ?
16. Que fait `if-case` par rapport à un `switch` complet ?
17. Que garantit `sealed` qu'une classe normale ne garantit pas pour un `switch` ?
18. Que se passe-t-il si tu ajoutes une nouvelle sous-classe à une `sealed class` sans mettre à jour un `switch` exhaustif existant sur ce type ?
19. Pourquoi une classe `sealed` doit-elle avoir toutes ses sous-classes dans le même fichier ?
20. Cite un avantage des records par rapport à la création d'une classe dédiée pour un usage ponctuel.

### Réponses au quiz

1. Écrire une classe ou une fonction une seule fois, réutilisable avec différents types, tout en gardant la vérification de type à la compilation.
2. Un paramètre de type : un nom représentant le type qui sera précisé à l'utilisation de la classe.
3. Non — ce sont deux types distincts pour le compilateur, même s'ils partagent le même code source.
4. Que `T` implémente `Comparable<T>`, donc que deux valeurs de type `T` peuvent être comparées entre elles avec `.compareTo()`.
5. Non — Dart conserve (réifie) l'information de type des generics à l'exécution, contrairement à Java.
6. Ajouter des méthodes, getters ou setters à un type existant sans le modifier ni en hériter.
7. Non — seulement des méthodes, getters, setters ou membres statiques ; jamais de champ d'instance stocké.
8. Le type **déclaré** de la variable à la compilation (résolution statique), pas son type réel à l'exécution.
9. Un ensemble fini et fermé de valeurs possibles, vérifié à la compilation — impossible d'assigner une valeur hors de cette liste.
10. Depuis Dart 2.17.
11. Un type anonyme et immuable qui regroupe plusieurs valeurs, sans nécessiter de déclarer une classe.
12. Oui — l'égalité des records compare les valeurs, contrairement à deux objets de classes distinctes qui comparent par référence par défaut.
13. Elle nomme chaque champ du record, rendant l'accès plus lisible (`p.nom`, `p.age`) qu'un accès positionnel.
14. Elle extrait `x` et `y` du record `(10, 20)` en une seule instruction, plutôt que d'accéder à chaque position séparément.
15. Ajouter une condition supplémentaire (une garde) : le `case` ne correspond que si le pattern **et** la condition `when` sont vrais.
16. Il teste un seul pattern, sans la lourdeur syntaxique d'un `switch` complet à plusieurs cas.
17. Que toutes les sous-classes possibles sont connues à la compilation, permettant au compilateur de vérifier qu'un `switch` couvre bien tous les cas, sans `default`.
18. La compilation échoue si un `switch` exhaustif existant ne gère pas le nouveau cas — le compilateur force la mise à jour immédiatement.
19. Pour que le compilateur puisse garantir qu'aucune autre sous-classe n'existe ailleurs dans le projet, condition nécessaire à la vérification d'exhaustivité.
20. Pas besoin de déclarer une classe dédiée pour un regroupement de valeurs ponctuel ; syntaxe légère, égalité par valeur automatique.

## Résumé du Niveau 4

- Les generics (`<T>`) permettent d'écrire du code réutilisable pour plusieurs types sans sacrifier la sécurité de type ; les contraintes (`T extends ...`) restreignent les types acceptés à ceux qui offrent les capacités nécessaires.
- Les extensions ajoutent des méthodes à des types existants (y compris ceux qu'on ne contrôle pas) sans en hériter, mais ne peuvent ajouter aucun champ stocké et se résolvent selon le type déclaré, pas le type réel.
- Les enums enrichis (Dart 2.17+) combinent la sécurité d'un ensemble fermé de valeurs avec des champs et méthodes propres à chaque cas.
- Les records (Dart 3+) regroupent plusieurs valeurs sans classe dédiée, avec égalité par valeur et déstructuration native.
- Les patterns (`switch` moderne, `if-case`, `when`) et les `sealed class` combinés offrent une vérification d'exhaustivité à la compilation, un filet de sécurité précieux quand un type évolue.

\newpage

# NIVEAU 5 — PROGRAMMATION ASYNCHRONE

# CHAPITRE 18 — FUTURE ET ASYNC/AWAIT

## 18.1 Le problème que l'asynchrone résout

Certaines opérations prennent du temps : lire un fichier, appeler une API réseau, interroger une base de données. Si le programme **attendait bêtement** (bloquait) pendant ces opérations, une application ne pourrait rien faire d'autre pendant ce temps — inacceptable pour une interface utilisateur (Flutter) ou un serveur qui doit gérer plusieurs requêtes.

**La solution.** Dart utilise un modèle asynchrone **non-bloquant** basé sur un seul thread principal et une boucle d'événements (*event loop*) : pendant qu'une opération longue est en cours, le programme peut continuer à faire autre chose, et reprendre le traitement du résultat dès qu'il est prêt.

## 18.2 `Future<T>`

```dart
Future<String> recupererDonnees() {
  return Future.delayed(Duration(seconds: 2), () => 'Données reçues');
}

void main() {
  print('Début');
  recupererDonnees().then((donnees) {
    print(donnees);  // affiché après 2 secondes
  });
  print('Fin (affiché immédiatement, avant les données !)');
}
// Ordre réel affiché : Début, Fin, Données reçues
```

Un `Future<T>` représente une valeur de type `T` **pas encore disponible**, mais qui le sera plus tard (ou qui échouera avec une erreur). `.then()` enregistre une fonction à exécuter **quand** la valeur sera prête, sans bloquer le programme en attendant.

## 18.3 `async` / `await` — la syntaxe préférée

```dart
Future<String> recupererDonnees() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Données reçues';
}

void main() async {
  print('Début');
  var donnees = await recupererDonnees();
  print(donnees);
  print('Fin');
}
// Ordre réel affiché : Début, (attente de 2s), Données reçues, Fin
```

**L'idée.** `async` marque une fonction comme asynchrone (elle retourne toujours un `Future`, même si le corps semble retourner une valeur normale — `String` devient en réalité `Future<String>`). `await` **suspend** l'exécution de la fonction courante jusqu'à ce que le `Future` attendu soit résolu, **sans bloquer** le reste du programme — c'est une façon d'écrire du code asynchrone qui **se lit comme du code synchrone**, séquentiel, bien plus lisible que des chaînes de `.then()` imbriquées.

## 18.4 SOUS LE CAPOT — event loop et microtask queue

Dart est **mono-thread** par isolate (un isolate = un contexte d'exécution indépendant, approfondi plus loin dans l'écosystème Dart/Flutter). Comment peut-il alors gérer plusieurs opérations "en même temps" sans thread supplémentaire ?

1. Le programme s'exécute normalement, ligne par ligne, jusqu'à ce qu'il rencontre une opération asynchrone (`await`, `Future.delayed`...).
2. Plutôt que d'attendre sur place, Dart **enregistre** un callback (« quand ce sera prêt, exécute ceci ») et **rend immédiatement la main** — le programme continue d'exécuter le code qui suit (comme `print('Fin')` avant les données dans l'exemple 18.2).
3. En arrière-plan, la **event loop** tourne en boucle : elle vérifie en permanence deux files d'attente — la **microtask queue** (pour les `Future` déjà résolus, callbacks internes) et l'**event queue** (E/S, timers, entrées utilisateur).
4. Une fois la pile d'exécution principale vide, l'event loop traite la microtask queue **en entier** avant de passer à un seul événement de l'event queue, puis recommence.
5. Quand l'opération asynchrone se termine réellement (le délai de 2 secondes s'écoule, la réponse réseau arrive), son callback est placé dans la queue appropriée, et sera exécuté à son tour par l'event loop.

**Conséquence concrète.** Rien ne s'exécute jamais "vraiment en parallèle" dans un seul isolate — c'est une **concurrence coopérative** : chaque morceau de code s'exécute entièrement avant de rendre la main, jamais interrompu au milieu par un autre. C'est pour cela qu'il n'y a (en général) pas besoin de verrous (*locks*) en Dart pour protéger une donnée partagée entre opérations asynchrones, contrairement à des langages multi-threads classiques.

## 18.5 Gestion des erreurs avec `async`/`await`

```dart
Future<int> diviser(int a, int b) async {
  if (b == 0) throw Exception('Division par zéro');
  return a ~/ b;
}

void main() async {
  try {
    var resultat = await diviser(10, 0);
    print(resultat);
  } catch (e) {
    print('Erreur capturée : $e');
  }
}
```

**L'idée.** Avec `async`/`await`, la gestion des erreurs redevient un simple `try`/`catch` classique (approfondi au Chapitre 20) — beaucoup plus lisible que `.then(...).catchError(...)` avec des `Future` chaînés manuellement.

## 18.6 `Future.wait` — attendre plusieurs opérations en parallèle

```dart
Future<String> tacheA() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Résultat A';
}

Future<String> tacheB() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Résultat B';
}

void main() async {
  var resultats = await Future.wait([tacheA(), tacheB()]);
  print(resultats);  // [Résultat A, Résultat B] — après environ 2 secondes, pas 3
}
```

**Pourquoi c'est important.** Si on avait écrit `await tacheA(); await tacheB();` séquentiellement, le total aurait pris environ 3 secondes (1 + 2, l'une après l'autre). `Future.wait` lance les deux `Future` **en même temps** dès le départ (chacun démarre son "attente" indépendamment), puis attend que **toutes** se terminent — le temps total est celui de la plus longue, pas la somme.

## 18.7 Chaînage avec `.then()`

```dart
void main() {
  recupererDonnees()
      .then((donnees) => donnees.toUpperCase())
      .then((donneesMaj) => print(donneesMaj))
      .catchError((e) => print('Erreur : $e'));
}
```

`async`/`await` est généralement préféré pour la lisibilité, mais `.then()` reste utile pour des chaînes courtes ou du code fonctionnel condensé. Les deux styles produisent exactement le même comportement — ce sont deux syntaxes pour la même mécanique de `Future`.

---

## Exercices — Chapitre 18

### À toi de jouer

**Facile.** Écris une fonction `Future<int> carreApresDelai(int n)` qui retourne `n * n` après 1 seconde, en utilisant `async`/`await`.

**Intermédiaire.** Écris une fonction `Future<String> recupererUtilisateur(int id)` qui simule un appel réseau (délai de 1 seconde) et lève une exception si `id <= 0`. Appelle-la avec un `try`/`catch`.

**Difficile.** Utilise `Future.wait` pour lancer trois fonctions simulant des appels réseau de durées différentes (1s, 2s, 3s) en parallèle, et affiche le temps total écoulé (indice : `Stopwatch`).

**Réflexion.** Pourquoi `print('Fin')` s'affiche-t-il *avant* les données dans l'exemple 18.2 avec `.then()`, alors qu'il est écrit *après* l'appel à `recupererDonnees()` dans le code source ?

### Correction

**Facile.**
```dart
Future<int> carreApresDelai(int n) async {
  await Future.delayed(Duration(seconds: 1));
  return n * n;
}
```

**Intermédiaire.**
```dart
Future<String> recupererUtilisateur(int id) async {
  await Future.delayed(Duration(seconds: 1));
  if (id <= 0) throw Exception('ID invalide : $id');
  return 'Utilisateur #$id';
}

void main() async {
  try {
    var u = await recupererUtilisateur(-1);
    print(u);
  } catch (e) {
    print('Erreur : $e');
  }
}
```

**Difficile.**
```dart
Future<String> tache(int secondes) async {
  await Future.delayed(Duration(seconds: secondes));
  return 'Terminé après ${secondes}s';
}

void main() async {
  var chrono = Stopwatch()..start();
  await Future.wait([tache(1), tache(2), tache(3)]);
  chrono.stop();
  print('Temps total : ${chrono.elapsed.inSeconds}s');  // environ 3s, pas 6s
}
```

**Réflexion.** Parce que `recupererDonnees()` **rend immédiatement la main** dès qu'elle rencontre son opération asynchrone (`Future.delayed`) — elle ne bloque pas le programme pour attendre les 2 secondes. Le callback passé à `.then()` n'est enregistré que pour être exécuté **plus tard**, quand l'event loop traitera l'événement du timer terminé. Entre-temps, l'exécution continue normalement avec la ligne suivante, `print('Fin')`.

---

# CHAPITRE 19 — STREAM

## 19.1 Le problème qu'un Stream résout

Un `Future` représente **une seule** valeur future. Mais certaines sources de données produisent **plusieurs valeurs dans le temps** : les frappes clavier d'un utilisateur, les messages reçus d'un serveur, la progression d'un téléchargement, les lignes d'un fichier lues une à une.

**La solution.** Un `Stream<T>` est une **séquence asynchrone** de valeurs de type `T`, arrivant une par une au fil du temps — la version "plurielle" d'un `Future`.

## 19.2 Créer et consommer un Stream

```dart
Stream<int> compterJusqua(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;  // émet une valeur dans le stream
  }
}

void main() async {
  await for (var nombre in compterJusqua(5)) {
    print(nombre);  // affiche 1, 2, 3, 4, 5, avec 500ms entre chaque
  }
  print('Terminé');
}
```

- `async*` marque une fonction **génératrice** de `Stream` (au lieu de `async` pour un simple `Future`).
- `yield` émet une valeur dans le flux, sans terminer la fonction — elle continue ensuite à la ligne suivante.
- `await for` consomme le stream élément par élément, de façon asynchrone et non-bloquante — l'équivalent "flux" de `await` pour un `Future`.

## 19.3 Types de Stream : single-subscription vs broadcast

```dart
// Single-subscription : un seul auditeur possible, la plupart des cas d'usage
Stream<int> stream1 = compterJusqua(3);

// Broadcast : plusieurs auditeurs simultanés possibles
StreamController<int> controleur = StreamController<int>.broadcast();
```

**La différence.** Un stream *single-subscription* (le défaut) ne peut être écouté qu'**une seule fois** — utile pour un flux séquentiel qui a un début et une fin clairs (lire un fichier). Un stream *broadcast* accepte **plusieurs auditeurs indépendants**, comme un événement diffusé (clics de souris, notifications) que plusieurs parties du programme veulent observer sans s'interférer.

## 19.4 `StreamController` — créer un Stream manuellement

```dart
import 'dart:async';

void main() {
  var controleur = StreamController<String>();

  controleur.stream.listen((evenement) {
    print('Reçu : $evenement');
  });

  controleur.add('Premier message');
  controleur.add('Deuxième message');
  controleur.close();  // ferme le stream, plus aucune valeur ne pourra être ajoutée
}
```

**Le problème que ça résout.** `async*`/`yield` convient pour générer un stream à partir d'une logique connue à l'avance (une boucle, un calcul). Un `StreamController` donne un contrôle **manuel et externe** : on peut ajouter des valeurs (`add`) depuis n'importe où dans le programme, en réaction à un événement extérieur (clic, message réseau reçu), pas seulement depuis l'intérieur d'une fonction génératrice.

## 19.5 Méthodes fonctionnelles sur Stream

```dart
compterJusqua(10)
    .where((n) => n % 2 == 0)
    .map((n) => n * n)
    .listen((n) => print(n));  // 4, 16, 36, 64, 100
```

`map`, `where`, et beaucoup d'autres méthodes familières des collections (Chapitre 9) existent aussi sur `Stream` — la logique est la même, seulement appliquée à des valeurs qui arrivent au fil du temps plutôt que déjà toutes présentes en mémoire.

**Erreur fréquente.** Oublier d'appeler `.close()` sur un `StreamController` qu'on n'utilise plus — le stream reste "ouvert" indéfiniment, ce qui peut provoquer des fuites de ressources dans une application longue durée (particulièrement pertinent en Flutter, où un `StreamController` doit typiquement être fermé dans `dispose()`).

---

## Exercices — Chapitre 19

### À toi de jouer

**Facile.** Crée un `Stream<int>` génératif (`async*`) qui émet les carrés des nombres de 1 à 5, avec 300ms entre chaque valeur.

**Intermédiaire.** Utilise `.listen()` sur un `Stream<int>` de 1 à 20 (via `Stream.fromIterable`) pour n'afficher que les multiples de 3.

**Difficile.** Crée un `StreamController<String>` simulant un flux de commandes reçues (`add` de quelques chaînes manuellement), avec un `listen()` qui compte et affiche le nombre total de commandes reçues une fois le stream fermé (indice : `onDone`).

**Réflexion.** Pourquoi un stream *broadcast* est-il adapté à des événements comme des clics de souris, alors qu'un stream *single-subscription* conviendrait mal pour ce cas ?

### Correction

**Facile.**
```dart
Stream<int> carresJusqua(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 300));
    yield i * i;
  }
}
```

**Intermédiaire.**
```dart
void main() {
  Stream.fromIterable(List.generate(20, (i) => i + 1))
      .where((n) => n % 3 == 0)
      .listen((n) => print(n));
}
```

**Difficile.**
```dart
import 'dart:async';

void main() {
  var controleur = StreamController<String>();
  int total = 0;

  controleur.stream.listen(
    (commande) {
      total++;
      print('Commande reçue : $commande');
    },
    onDone: () => print('Total de commandes : $total'),
  );

  controleur.add('Pizza');
  controleur.add('Burger');
  controleur.add('Salade');
  controleur.close();
}
```

**Réflexion.** Les clics de souris peuvent intéresser **plusieurs parties indépendantes** du programme en même temps (un bouton qui réagit, un système de log qui enregistre l'événement, une animation qui se déclenche) — chacune doit pouvoir "écouter" sans empêcher les autres de le faire aussi. Un stream *single-subscription* n'autorise qu'**un seul** auditeur ; une deuxième tentative d'écoute lèverait une exception, ce qui serait incompatible avec ce besoin de diffusion à plusieurs récepteurs.

---

## Quiz — Niveau 5 (Chapitres 18 à 19) — 20 questions

1. Que représente un `Future<T>` ?
2. Pourquoi le modèle asynchrone de Dart est-il qualifié de "non-bloquant" ?
3. Que fait le mot-clé `await` ?
4. Une fonction marquée `async` qui semble retourner un `String` retourne en réalité quoi ?
5. Quelle est la principale raison de préférer `async`/`await` à `.then()` chaîné ?
6. Qu'est-ce que la event loop ?
7. Quelle est la différence entre la microtask queue et l'event queue ?
8. Pourquoi Dart n'a-t-il généralement pas besoin de verrous (*locks*) pour protéger une donnée partagée en asynchrone ?
9. Comment gère-t-on les erreurs dans une fonction `async`/`await` ?
10. Que fait `Future.wait` par rapport à plusieurs `await` séquentiels ?
11. Combien de temps prend `Future.wait([tacheDe1s, tacheDe2s])` environ, au total ?
12. Que représente un `Stream<T>` par rapport à un `Future<T>` ?
13. Que fait le mot-clé `yield` dans une fonction `async*` ?
14. Que fait `await for` ?
15. Quelle est la différence entre un stream *single-subscription* et *broadcast* ?
16. À quoi sert un `StreamController` par rapport à une fonction `async*` ?
17. Quelles méthodes de collections (Chapitre 9) se retrouvent aussi sur `Stream` ?
18. Pourquoi faut-il appeler `.close()` sur un `StreamController` qu'on n'utilise plus ?
19. Un stream *single-subscription* peut-il être écouté deux fois ?
20. Dans quel type d'application `StreamController` doit-il typiquement être fermé dans `dispose()` ?

### Réponses au quiz

1. Une valeur de type `T` pas encore disponible, mais qui le sera plus tard (ou qui échouera avec une erreur).
2. Parce que pendant qu'une opération longue est en cours, le programme continue d'exécuter d'autres tâches plutôt que d'attendre sur place.
3. Il suspend l'exécution de la fonction courante jusqu'à ce que le `Future` attendu soit résolu, sans bloquer le reste du programme.
4. Un `Future<String>`, même si le corps de la fonction semble retourner directement une `String`.
5. La lisibilité : le code se lit de façon séquentielle, comme du code synchrone classique, plutôt qu'en chaînes de callbacks imbriqués.
6. La boucle qui vérifie en permanence les files d'attente (microtask et event) et exécute les callbacks prêts à s'exécuter, une fois la pile principale vide.
7. La microtask queue est traitée en entier avant chaque passage à l'event queue ; la microtask queue gère les `Future` internes résolus, l'event queue gère les E/S, timers, entrées utilisateur.
8. Parce que chaque morceau de code s'exécute entièrement avant de rendre la main (concurrence coopérative), jamais interrompu au milieu par un autre morceau de code dans le même isolate.
9. Avec un `try`/`catch` classique autour du code contenant les `await`.
10. Il lance toutes les opérations en parallèle dès le départ, puis attend que toutes se terminent, plutôt que de les exécuter l'une après l'autre.
11. Environ 2 secondes (le temps de la plus longue), pas 3 secondes (la somme).
12. Un `Stream<T>` représente plusieurs valeurs de type `T` arrivant au fil du temps, alors qu'un `Future<T>` n'en représente qu'une seule.
13. Il émet une valeur dans le flux, sans terminer la fonction, qui continue ensuite à la ligne suivante.
14. Il consomme un stream élément par élément, de façon asynchrone et non-bloquante.
15. Un single-subscription ne peut être écouté qu'une seule fois ; un broadcast accepte plusieurs auditeurs indépendants simultanés.
16. Il permet d'ajouter des valeurs manuellement (`add`) depuis n'importe où dans le programme, pas seulement depuis l'intérieur d'une fonction génératrice.
17. `map`, `where`, entre autres — la même logique fonctionnelle appliquée à des valeurs arrivant au fil du temps.
18. Pour éviter que le stream reste ouvert indéfiniment, ce qui peut provoquer des fuites de ressources dans une application longue durée.
19. Non — une deuxième tentative d'écoute lèverait une exception.
20. Dans une application Flutter, typiquement au niveau d'un widget avec état (`StatefulWidget`).

## Résumé du Niveau 5

- Un `Future<T>` représente une valeur unique disponible plus tard ; `async`/`await` rend le code asynchrone aussi lisible que du code séquentiel classique.
- L'event loop de Dart traite microtask queue et event queue en alternance, dans un modèle mono-thread à concurrence coopérative — d'où l'absence générale de besoin de verrous.
- `Future.wait` lance plusieurs opérations asynchrones en parallèle, réduisant le temps total à celui de la plus longue plutôt qu'à leur somme.
- Un `Stream<T>` généralise `Future<T>` à plusieurs valeurs dans le temps ; `async*`/`yield` génère un stream, `await for` le consomme.
- Les streams *single-subscription* (un seul auditeur) et *broadcast* (plusieurs auditeurs) répondent à des besoins différents ; un `StreamController` permet d'alimenter un stream manuellement depuis l'extérieur, et doit être fermé après usage.

\newpage

# NIVEAU 6 — GESTION DES ERREURS

# CHAPITRE 20 — EXCEPTIONS

## 20.1 Le problème que les exceptions résolvent

Sans mécanisme dédié, une fonction qui échoue devrait signaler l'échec par une valeur spéciale (`null`, `-1`, un code d'erreur) — mais rien n'oblige l'appelant à vérifier cette valeur, et cela pollue le type de retour normal avec des cas d'erreur. Une exception **interrompt** le flux normal d'exécution et **force** la gestion de l'erreur (ou la propage jusqu'à ce que quelqu'un la gère, ou le programme plante).

## 20.2 `try` / `catch` / `finally`

```dart
void main() {
  try {
    int resultat = 10 ~/ 0;  // lève une exception : IntegerDivisionByZeroException
    print(resultat);          // jamais atteint
  } catch (e) {
    print('Une erreur est survenue : $e');
  } finally {
    print('Ce bloc s\'exécute TOUJOURS, erreur ou non');
  }
}
```

- `try` contient le code susceptible d'échouer.
- `catch (e)` intercepte l'exception si elle survient ; `e` contient l'objet exception.
- `finally` s'exécute **systématiquement**, que le `try` ait réussi, échoué, ou même si un `return` a été rencontré — idéal pour libérer une ressource (fermer un fichier, une connexion).

### Capturer un type précis

```dart
try {
  int.parse('abc');
} on FormatException catch (e) {
  print('Format invalide : ${e.message}');
} catch (e) {
  print('Autre erreur : $e');
}
```

`on TypeException` cible un type d'exception précis ; un `catch` générique en dernier attrape tout le reste. L'ordre compte : Dart évalue les blocs `on`/`catch` **de haut en bas**, et s'arrête au premier qui correspond.

## 20.3 `throw` — lever ses propres exceptions

```dart
class SoldeInsuffisantException implements Exception {
  final String message;
  SoldeInsuffisantException(this.message);

  @override
  String toString() => 'SoldeInsuffisantException: $message';
}

void retirer(double solde, double montant) {
  if (montant > solde) {
    throw SoldeInsuffisantException('Solde de $solde FCFA insuffisant pour retirer $montant FCFA');
  }
  print('Retrait de $montant FCFA effectué');
}

void main() {
  try {
    retirer(1000, 5000);
  } on SoldeInsuffisantException catch (e) {
    print(e);
  }
}
```

**Pourquoi créer une exception personnalisée.** Une exception nommée et typée (`SoldeInsuffisantException` plutôt qu'un simple `throw 'erreur'`) permet à l'appelant de la **cibler précisément** avec `on`, et documente clairement, par son nom, ce qui a pu mal se passer.

## 20.4 `Exception` vs `Error`

| | `Exception` | `Error` |
|---|---|---|
| Signifie | Un problème **prévisible**, lié aux données ou à l'environnement (fichier absent, réseau indisponible, entrée invalide) | Un problème de **programmation** (bug), qui ne devrait normalement jamais arriver en production |
| Exemple | `FormatException`, `HttpException` | `RangeError`, `ArgumentError`, `StateError`, `NoSuchMethodError` |
| Doit-on le capturer ? | Oui, généralement — c'est une situation à anticiper | Rarement — mieux vaut corriger le bug qui le cause que le capturer silencieusement |

```dart
List<int> nombres = [1, 2, 3];
print(nombres[10]);  // RangeError : la programmation elle-même est en tort ici
```

**L'idée directrice.** Une `Exception` fait partie du fonctionnement normal d'un programme robuste (un utilisateur *va* un jour taper un email invalide). Une `Error` signale généralement qu'il faut **corriger le code**, pas juste l'attraper pour continuer comme si de rien n'était.

## 20.5 `rethrow` — propager après inspection

```dart
void traiterCommande(String id) {
  try {
    validerCommande(id);
  } catch (e) {
    print('Log : échec du traitement de la commande $id');
    rethrow;  // propage l'exception d'origine, avec sa stack trace intacte
  }
}
```

**Différence avec `throw e` à l'intérieur d'un `catch`.** `rethrow` préserve la **stack trace originale** (l'endroit exact où l'exception a été levée en premier), utile pour le débogage. Refaire un `throw e;` créerait une nouvelle trace pointant vers ce `catch`, masquant l'origine réelle du problème.

## 20.6 SOUS LE CAPOT — déroulement de la pile (stack unwinding)

Quand une exception est levée :

1. Dart arrête immédiatement l'exécution normale à l'endroit du `throw`.
2. Il recherche, en **remontant la pile d'appels** (frame par frame, de la fonction courante vers ses appelantes), le premier bloc `try`/`catch` capable de gérer cette exception (par son type, via `on`).
3. Chaque frame traversée sans `catch` correspondant est **dépilée** — toute variable locale de cette frame est perdue (sauf ce qui a été explicitement retourné ou stocké ailleurs avant l'exception).
4. Si aucun `catch` n'est trouvé jusqu'à `main()`, le programme se termine avec un message d'erreur non géré et un code de sortie différent de zéro.
5. Les blocs `finally` rencontrés pendant cette remontée s'exécutent **avant** que la pile ne continue à se dérouler, garantissant que le nettoyage de ressources a bien lieu même en cas d'échec.

Ce mécanisme s'appelle le **déroulement de la pile** (*stack unwinding*) — c'est ce qui permet à une exception levée profondément dans une chaîne d'appels d'être gérée bien plus haut, sans que chaque fonction intermédiaire n'ait besoin de vérifier et propager manuellement un code d'erreur.

---

## Exercices — Chapitre 20

### À toi de jouer

**Facile.** Écris un `try`/`catch` autour de `int.parse(saisieUtilisateur)` qui affiche un message clair si `saisieUtilisateur` n'est pas un nombre valide.

**Intermédiaire.** Crée une exception personnalisée `AgeInvalideException`, levée par une fonction `validerAge(int age)` si `age < 0 || age > 150`.

**Intermédiaire.** Écris une fonction qui capture spécifiquement une `RangeError` sur un accès de liste hors bornes, et une autre branche `catch` générique pour le reste.

**Difficile.** Explique, avec le mécanisme du *stack unwinding*, pourquoi une fonction `a()` qui appelle `b()` qui appelle `c()` (et où seule `c()` lève une exception) peut être entièrement gérée par un `try`/`catch` dans `a()`, sans que `b()` n'ait besoin d'écrire le moindre code de gestion d'erreur.

### Correction

**Facile.**
```dart
void main() {
  String saisieUtilisateur = 'abc';
  try {
    int n = int.parse(saisieUtilisateur);
    print('Nombre valide : $n');
  } on FormatException {
    print('Ce n\'est pas un nombre valide');
  }
}
```

**Intermédiaire 1.**
```dart
class AgeInvalideException implements Exception {
  final String message;
  AgeInvalideException(this.message);

  @override
  String toString() => 'AgeInvalideException: $message';
}

void validerAge(int age) {
  if (age < 0 || age > 150) {
    throw AgeInvalideException('Âge invalide : $age');
  }
}
```

**Intermédiaire 2.**
```dart
void main() {
  var nombres = [1, 2, 3];
  try {
    print(nombres[10]);
  } on RangeError catch (e) {
    print('Index hors limites : $e');
  } catch (e) {
    print('Autre erreur : $e');
  }
}
```

**Difficile.** Le *stack unwinding* remonte automatiquement la pile d'appels, frame par frame, jusqu'à trouver un `try`/`catch` correspondant — sans que le code intermédiaire n'ait à faire quoi que ce soit de spécial. `b()` n'a donc pas besoin d'un `try`/`catch` : l'exception levée dans `c()` traverse simplement la frame de `b()` (qui est dépilée sans y toucher), et remonte jusqu'à la frame de `a()`, où le `try`/`catch` prévu l'intercepte. C'est exactement l'intérêt des exceptions par rapport aux codes d'erreur retournés manuellement : elles évitent d'avoir à vérifier et propager un échec à *chaque* niveau intermédiaire de la chaîne d'appels.

---

## Quiz — Niveau 6 (Chapitre 20) — 20 questions

1. Que fait un bloc `finally`, et dans quels cas s'exécute-t-il ?
2. Quelle est la différence entre `catch (e)` et `on TypeException catch (e)` ?
3. Dans quel ordre Dart évalue-t-il plusieurs blocs `on`/`catch` successifs ?
4. Pourquoi créer une exception personnalisée plutôt que `throw 'un message'` ?
5. Quelle est la différence conceptuelle entre `Exception` et `Error` ?
6. Cite un exemple typique d'`Error` (pas d'`Exception`).
7. Une `Error` doit-elle généralement être capturée et ignorée en production ?
8. Que fait `rethrow` par rapport à `throw e;` dans un bloc `catch` ?
9. Pourquoi `rethrow` préserve-t-il une information perdue par `throw e;` ?
10. Qu'est-ce que le "déroulement de la pile" (*stack unwinding*) ?
11. Que devient une frame de la pile d'appels qui ne contient pas de `catch` correspondant, lors de la remontée ?
12. Que se passe-t-il si aucun `catch` n'est trouvé jusqu'à `main()` ?
13. À quel moment un bloc `finally` s'exécute-t-il par rapport à la poursuite du déroulement de la pile ?
14. Pourquoi les exceptions évitent-elles d'avoir à vérifier un code d'erreur à chaque niveau intermédiaire d'une chaîne d'appels ?
15. `FormatException` est-elle une `Exception` ou une `Error` ?
16. `RangeError` est-elle une `Exception` ou une `Error` ?
17. Que se passe-t-il si un `try` contient un `return`, mais qu'un `finally` associé modifie une variable après ?
18. Pourquoi est-il utile qu'une exception personnalisée implémente `Exception` plutôt que `Object` ?
19. À quoi sert de nommer précisément une exception (ex. `SoldeInsuffisantException`) plutôt que d'utiliser une `Exception` générique partout ?
20. Vrai ou faux : un `try`/`catch` peut capturer une exception levée dans une fonction appelée plusieurs niveaux plus bas dans la chaîne d'appels.

### Réponses au quiz

1. Il exécute du code systématiquement, que le `try` ait réussi ou échoué (voire en présence d'un `return`) — typiquement pour libérer des ressources.
2. `on TypeException catch (e)` ne capture que les exceptions de ce type précis ; `catch (e)` seul capture tout type d'exception, sans distinction.
3. De haut en bas — Dart s'arrête au premier bloc `on`/`catch` dont le type correspond à l'exception levée.
4. Pour permettre à l'appelant de la cibler précisément avec `on`, et pour documenter clairement, par son nom, la nature du problème.
5. `Exception` signale un problème prévisible lié aux données/à l'environnement ; `Error` signale généralement un bug de programmation.
6. `RangeError`, `ArgumentError`, `StateError`, ou `NoSuchMethodError`.
7. Non — mieux vaut généralement corriger le bug qui la cause plutôt que la capturer silencieusement.
8. `rethrow` propage l'exception d'origine avec sa stack trace intacte ; `throw e;` crée une nouvelle trace pointant vers ce `catch`.
9. Parce que `rethrow` conserve l'information sur l'endroit exact où l'exception a été levée en premier, utile pour le débogage.
10. Le mécanisme par lequel Dart remonte la pile d'appels, frame par frame, à la recherche d'un `try`/`catch` correspondant après qu'une exception a été levée.
11. Elle est dépilée : toute variable locale de cette frame est perdue (sauf ce qui a été explicitement retourné ou stocké ailleurs avant).
12. Le programme se termine avec un message d'erreur non géré et un code de sortie différent de zéro.
13. Avant que la pile ne continue à se dérouler — le nettoyage a donc lieu même en cas d'échec non géré plus haut.
14. Parce que l'exception traverse automatiquement les frames intermédiaires sans qu'elles aient besoin d'un code de vérification/propagation manuel.
15. C'est une `Exception` — un problème prévisible (une chaîne mal formée).
16. C'est une `Error` — un accès hors bornes est généralement un bug de programmation.
17. Le `finally` s'exécute avant que la fonction ne retourne réellement ; toute modification qu'il effectue sur une variable capturée peut influencer le comportement, bien que la valeur de retour déjà déterminée par `return` reste généralement celle calculée avant le `finally`, sauf si le `finally` lui-même contient un `return`.
18. Cela permet à un `catch (e)` générique ou à `on Exception catch (e)` de la capturer de façon cohérente avec les autres exceptions du langage, et signale clairement l'intention (un problème prévisible, pas un bug).
19. Cela documente précisément, par le nom du type, quelle situation d'échec s'est produite, et permet à l'appelant de réagir différemment selon le type exact intercepté.
20. Vrai — c'est exactement l'intérêt du mécanisme de déroulement de la pile.

## Résumé du Niveau 6

- `try`/`catch`/`finally` interrompt le flux normal en cas d'erreur, permet de la gérer par type avec `on`, et garantit un nettoyage systématique avec `finally`.
- Créer ses propres exceptions (`implements Exception`) rend les erreurs ciblables et auto-documentées.
- `Exception` signale un problème prévisible à gérer ; `Error` signale généralement un bug à corriger, pas à capturer silencieusement.
- `rethrow` propage une exception capturée en préservant sa trace d'origine, contrairement à un nouveau `throw`.
- Le déroulement de la pile (*stack unwinding*) permet à un `try`/`catch` de gérer une exception levée bien plus bas dans la chaîne d'appels, sans code de propagation manuel à chaque niveau intermédiaire.

\newpage

# NIVEAU 7 — FICHIERS ET SYSTÈME

# CHAPITRE 21 — FICHIERS ET ARGUMENTS

## 21.1 Le problème que `dart:io` résout

Un programme qui ne peut ni lire ni écrire de données persistantes (au-delà de sa propre exécution) est limité à des calculs jetables. `dart:io` donne accès au système de fichiers, aux arguments de ligne de commande, et aux variables d'environnement — tout ce qui connecte un programme Dart au monde extérieur de la machine sur laquelle il tourne.

> `dart:io` n'est disponible **que** côté serveur/CLI/desktop/mobile natif — pas dans un navigateur (Dart pour le web utilise d'autres APIs). C'est cohérent avec tout ce qu'on pratique depuis le Chapitre 1 : du Dart pur, exécuté en ligne de commande.

## 21.2 Lire et écrire un fichier — version synchrone

```dart
import 'dart:io';

void main() {
  var fichier = File('notes.txt');

  // Écriture (synchrone) — bloque jusqu'à la fin de l'opération
  fichier.writeAsStringSync('Première ligne\n', mode: FileMode.write);
  fichier.writeAsStringSync('Deuxième ligne\n', mode: FileMode.append);

  // Lecture (synchrone)
  String contenu = fichier.readAsStringSync();
  print(contenu);
}
```

`FileMode.write` **écrase** le fichier existant ; `FileMode.append` **ajoute** à la fin sans effacer le contenu précédent. Les versions `Sync` bloquent le programme jusqu'à la fin de l'opération — acceptables pour un petit script, mais à éviter pour une application qui doit rester réactive (voir 21.3).

## 21.3 Lire et écrire un fichier — version asynchrone (recommandée)

```dart
import 'dart:io';

Future<void> main() async {
  var fichier = File('notes.txt');

  await fichier.writeAsString('Contenu asynchrone\n');
  String contenu = await fichier.readAsString();
  print(contenu);

  // Lire ligne par ligne, en streaming — efficace pour un GROS fichier
  var lignes = fichier.openRead()
      .transform(SystemEncoding().decoder)
      .transform(LineSplitter());

  await for (var ligne in lignes) {
    print('Ligne : $ligne');
  }
}
```

**Pourquoi préférer l'asynchrone.** Reliant directement au Chapitre 18 : lire/écrire un fichier implique une opération d'entrée/sortie (E/S) qui peut prendre du temps (surtout un fichier volumineux ou un disque lent) — la version asynchrone ne bloque pas le reste du programme pendant ce temps. `openRead()` combiné à un `Stream` (Chapitre 19) permet même de traiter un fichier **trop gros pour tenir entièrement en mémoire**, ligne par ligne, sans jamais charger tout le contenu d'un coup.

## 21.4 Vérifier l'existence, créer, supprimer

```dart
import 'dart:io';

Future<void> main() async {
  var fichier = File('config.json');

  if (!await fichier.exists()) {
    await fichier.create();
    print('Fichier créé');
  }

  var dossier = Directory('exports');
  if (!await dossier.exists()) {
    await dossier.create(recursive: true);  // crée aussi les dossiers parents manquants
  }

  await fichier.delete();
}
```

**Erreur fréquente.** Tenter de lire un fichier qui n'existe pas sans vérifier au préalable — cela lève une `PathNotFoundException` (une sous-classe d'`Exception`, voir Chapitre 20) qu'il faut soit anticiper avec `exists()`, soit capturer avec `try`/`catch`.

## 21.5 Arguments de ligne de commande

```dart
// bin/mon_outil.dart
void main(List<String> args) {
  if (args.isEmpty) {
    print('Usage : dart run mon_outil.dart <nom>');
    return;
  }
  print('Bonjour, ${args[0]} !');
}
```

```bash
dart run bin/mon_outil.dart Samy
# Bonjour, Samy !
```

**L'idée.** `main` peut recevoir un paramètre `List<String> args` — c'est ainsi que tout outil en ligne de commande (`dart`, `git`, `ls`...) reçoit ce que l'utilisateur a tapé après le nom de la commande. Pour des options plus riches (`--verbose`, `-o fichier.txt`), le paquet `package:args` (à ajouter via `dart pub add args`) offre un système complet de parsing, plutôt que d'analyser `args` manuellement.

## 21.6 Variables d'environnement

```dart
import 'dart:io';

void main() {
  String? chemin = Platform.environment['PATH'];
  print(chemin);

  print(Platform.operatingSystem);   // 'linux', 'macos', 'windows'
  print(Platform.numberOfProcessors);
}
```

`Platform.environment` retourne une `Map<String, String>` **non-modifiable** (rappel du Chapitre 9.5) des variables d'environnement du processus — utile pour lire une configuration sensible (clé API) sans la coder en dur dans le fichier source.

---

## Exercices — Chapitre 21

### À toi de jouer

**Facile.** Écris un programme qui crée un fichier `journal.txt` et y ajoute la ligne `'Programme lancé le ${DateTime.now()}'` à chaque exécution (mode `append`).

**Intermédiaire.** Écris un programme qui prend un nom de fichier en argument de ligne de commande et affiche son nombre de lignes.

**Difficile.** Écris un programme qui lit un fichier `contacts.txt` (une ligne par contact, format `nom,telephone`) ligne par ligne en streaming, et affiche uniquement les contacts dont le numéro commence par `'6'` (indicatif mobile courant au Cameroun).

**Réflexion.** Pourquoi `openRead()` combiné à un `Stream` est-il préférable à `readAsStringSync()` pour un fichier de plusieurs gigaoctets ?

### Correction

**Facile.**
```dart
import 'dart:io';

Future<void> main() async {
  var fichier = File('journal.txt');
  await fichier.writeAsString(
    'Programme lancé le ${DateTime.now()}\n',
    mode: FileMode.append,
  );
}
```

**Intermédiaire.**
```dart
import 'dart:io';

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    print('Usage : dart run compte_lignes.dart <fichier>');
    return;
  }
  var fichier = File(args[0]);
  if (!await fichier.exists()) {
    print('Fichier introuvable');
    return;
  }
  var contenu = await fichier.readAsString();
  var nbLignes = LineSplitter().convert(contenu).length;
  print('$nbLignes lignes');
}
```

**Difficile.**
```dart
import 'dart:io';
import 'dart:convert';

Future<void> main() async {
  var fichier = File('contacts.txt');
  var lignes = fichier.openRead()
      .transform(utf8.decoder)
      .transform(LineSplitter());

  await for (var ligne in lignes) {
    var parties = ligne.split(',');
    if (parties.length == 2 && parties[1].trim().startsWith('6')) {
      print('${parties[0]} : ${parties[1]}');
    }
  }
}
```

**Réflexion.** `readAsStringSync()` charge **tout** le fichier en mémoire d'un coup avant de retourner quoi que ce soit — pour plusieurs gigaoctets, cela peut dépasser la mémoire disponible ou geler le programme le temps du chargement complet. `openRead()` avec un `Stream` traite le fichier **morceau par morceau**, sans jamais avoir besoin de le charger entièrement — la mémoire utilisée reste faible et constante, quelle que soit la taille du fichier.

---

# CHAPITRE 22 — JSON

## 22.1 Le problème que JSON résout

Un programme Dart manipule des objets typés (`Utilisateur`, `List<int>`...) qui n'existent qu'en mémoire, dans son propre processus. Pour échanger des données avec un serveur web, une API, ou simplement les sauvegarder dans un fichier lisible par d'autres outils, il faut un format **texte, structuré, et universellement compris**. JSON (*JavaScript Object Notation*) est ce format standard de facto pour les échanges de données sur le web et au-delà.

## 22.2 `dart:convert` — encoder et décoder

```dart
import 'dart:convert';

void main() {
  // Dart → JSON (encodage)
  Map<String, dynamic> utilisateur = {
    'nom': 'Alice',
    'age': 25,
    'estActif': true,
    'competences': ['Dart', 'Flutter'],
  };
  String texteJson = jsonEncode(utilisateur);
  print(texteJson);
  // {"nom":"Alice","age":25,"estActif":true,"competences":["Dart","Flutter"]}

  // JSON → Dart (décodage)
  String source = '{"nom":"Bob","age":30}';
  Map<String, dynamic> decode = jsonDecode(source) as Map<String, dynamic>;
  print(decode['nom']);  // Bob
}
```

**L'idée.** `jsonEncode` transforme une structure Dart (`Map`, `List`, `String`, `num`, `bool`, `null`, imbriqués librement) en une chaîne de caractères au format JSON. `jsonDecode` fait l'inverse : il retourne `dynamic` (souvent un `Map<String, dynamic>` ou `List<dynamic>`) puisqu'il ne peut pas connaître la structure exacte à la compilation — d'où le cast `as Map<String, dynamic>` généralement nécessaire.

## 22.3 Modélisation avec `fromJson` / `toJson`

**Le problème.** Manipuler du JSON brut avec `decode['nom']`, `decode['age']` partout dans le code perd tous les avantages du typage statique (Chapitre 4) — une faute de frappe dans une clé (`'nomm'`) ne serait détectée qu'à l'exécution, en silence (`null`), voire jamais.

```dart
class Utilisateur {
  final String nom;
  final int age;

  Utilisateur({required this.nom, required this.age});

  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      nom: json['nom'] as String,
      age: json['age'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'nom': nom, 'age': age};
  }
}

void main() {
  String source = '{"nom":"Charlie","age":28}';
  var utilisateur = Utilisateur.fromJson(jsonDecode(source));
  print(utilisateur.nom);  // Charlie, avec vérification de type

  String reencode = jsonEncode(utilisateur.toJson());
  print(reencode);
}
```

**Pourquoi ce patron (`fromJson`/`toJson`) est omniprésent en Dart/Flutter.** Il crée une **frontière claire** entre le monde "non typé" du JSON brut (à l'entrée/sortie du programme) et le monde "typé" des objets Dart utilisés partout ailleurs dans le code — toute la logique métier travaille avec de vrais objets `Utilisateur`, jamais avec des `Map<String, dynamic>` fragiles.

## 22.4 Gestion des erreurs de parsing

```dart
Utilisateur? parserUtilisateurSecurise(String source) {
  try {
    var json = jsonDecode(source) as Map<String, dynamic>;
    return Utilisateur.fromJson(json);
  } on FormatException catch (e) {
    print('JSON mal formé : $e');
    return null;
  } on TypeError catch (e) {
    print('Champ manquant ou de mauvais type : $e');
    return null;
  }
}
```

**Deux points de rupture possibles**, reliés au Chapitre 20 :
- `jsonDecode` lève une `FormatException` si la chaîne n'est **pas du JSON valide** (accolade manquante, virgule en trop...).
- Le cast `as String`/`as int` dans `fromJson` lève une `TypeError` si un champ est **absent** (`null`) ou d'un **type inattendu** (un nombre reçu comme texte, par exemple).

## 22.5 JSON imbriqué

```dart
class Adresse {
  final String ville;
  Adresse({required this.ville});
  factory Adresse.fromJson(Map<String, dynamic> json) => Adresse(ville: json['ville'] as String);
  Map<String, dynamic> toJson() => {'ville': ville};
}

class Utilisateur {
  final String nom;
  final Adresse adresse;
  Utilisateur({required this.nom, required this.adresse});

  factory Utilisateur.fromJson(Map<String, dynamic> json) => Utilisateur(
        nom: json['nom'] as String,
        adresse: Adresse.fromJson(json['adresse'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'nom': nom, 'adresse': adresse.toJson()};
}
```

Chaque classe imbriquée gère son propre `fromJson`/`toJson` — la classe englobante délègue simplement, plutôt que de tout gérer elle-même. Cette approche reste lisible même avec plusieurs niveaux d'imbrication.

---

## Exercices — Chapitre 22

### À toi de jouer

**Facile.** Encode en JSON une `Map` représentant un produit (`nom`, `prixFcfa`, `enStock`), puis décode-la à nouveau et affiche le prix.

**Intermédiaire.** Crée une classe `Produit` avec `fromJson`/`toJson`, et écris une fonction qui lit une liste de produits depuis une chaîne JSON (`List<dynamic>` de `Map`) et retourne une `List<Produit>`.

**Difficile.** Modélise `Commande` contenant un `Produit` imbriqué et une `quantite`, avec `fromJson`/`toJson` complets pour les deux classes.

**Réflexion.** Pourquoi `jsonDecode` retourne-t-il `dynamic` plutôt qu'un type précis comme `Map<String, dynamic>` directement typé sans cast nécessaire ?

### Correction

**Facile.**
```dart
import 'dart:convert';

void main() {
  var produit = {'nom': 'Sac à dos', 'prixFcfa': 15000, 'enStock': true};
  var texte = jsonEncode(produit);
  var decode = jsonDecode(texte) as Map<String, dynamic>;
  print(decode['prixFcfa']);  // 15000
}
```

**Intermédiaire.**
```dart
import 'dart:convert';

class Produit {
  final String nom;
  final int prixFcfa;

  Produit({required this.nom, required this.prixFcfa});

  factory Produit.fromJson(Map<String, dynamic> json) => Produit(
        nom: json['nom'] as String,
        prixFcfa: json['prixFcfa'] as int,
      );

  Map<String, dynamic> toJson() => {'nom': nom, 'prixFcfa': prixFcfa};
}

List<Produit> parserProduits(String source) {
  var liste = jsonDecode(source) as List<dynamic>;
  return liste
      .map((item) => Produit.fromJson(item as Map<String, dynamic>))
      .toList();
}
```

**Difficile.**
```dart
class Produit {
  final String nom;
  final int prixFcfa;
  Produit({required this.nom, required this.prixFcfa});

  factory Produit.fromJson(Map<String, dynamic> json) =>
      Produit(nom: json['nom'] as String, prixFcfa: json['prixFcfa'] as int);

  Map<String, dynamic> toJson() => {'nom': nom, 'prixFcfa': prixFcfa};
}

class Commande {
  final Produit produit;
  final int quantite;
  Commande({required this.produit, required this.quantite});

  factory Commande.fromJson(Map<String, dynamic> json) => Commande(
        produit: Produit.fromJson(json['produit'] as Map<String, dynamic>),
        quantite: json['quantite'] as int,
      );

  Map<String, dynamic> toJson() => {
        'produit': produit.toJson(),
        'quantite': quantite,
      };
}
```

**Réflexion.** Parce qu'à la compilation, `jsonDecode` ne peut absolument pas savoir quelle sera la structure du JSON qu'il recevra à l'exécution — cela dépend entièrement du contenu de la chaîne passée en argument, connue seulement à l'exécution. Retourner `dynamic` reflète honnêtement cette incertitude ; c'est ensuite au développeur de restaurer la sécurité de type via un cast explicite (`as Map<String, dynamic>`) ou, mieux, via `fromJson`, qui documente et vérifie la structure attendue.

---

## Quiz — Niveau 7 (Chapitres 21 à 22) — 20 questions

1. Dans quel contexte `dart:io` est-il disponible, et où ne l'est-il pas ?
2. Quelle est la différence entre `FileMode.write` et `FileMode.append` ?
3. Pourquoi préfère-t-on généralement les méthodes asynchrones (`readAsString`) aux méthodes synchrones (`readAsStringSync`) ?
4. Pourquoi `openRead()` combiné à un `Stream` est-il adapté à un très gros fichier ?
5. Quelle exception peut être levée si on tente de lire un fichier inexistant sans vérification préalable ?
6. Comment un programme Dart reçoit-il les arguments passés en ligne de commande ?
7. Que retourne `Platform.environment`, et est-elle modifiable ?
8. Que fait `jsonEncode` ?
9. Que fait `jsonDecode`, et quel est son type de retour ?
10. Pourquoi `jsonDecode` ne retourne-t-il pas directement un type précis comme `Map<String, dynamic>` ?
11. À quoi sert le patron `fromJson`/`toJson` ?
12. Quelle est la frontière que ce patron établit dans le code ?
13. Quelle exception `jsonDecode` lève-t-il si la chaîne n'est pas du JSON valide ?
14. Quelle exception un cast comme `json['age'] as int` peut-il lever, et dans quel cas ?
15. Comment gère-t-on du JSON représentant une liste d'objets (`List<dynamic>`) ?
16. Comment structure-t-on `fromJson`/`toJson` pour du JSON imbriqué (objet contenant un autre objet) ?
17. Pourquoi manipuler du JSON brut avec `decode['champ']` partout dans un projet est-il risqué ?
18. Quel est l'avantage de créer un `factory Utilisateur.fromJson(...)` plutôt qu'un constructeur normal pour cet usage ?
19. `dart:convert` fait-il partie du SDK de base, ou faut-il l'ajouter via `pub add` ?
20. Pourquoi utilise-t-on `recursive: true` avec `Directory(...).create()` ?

### Réponses au quiz

1. Il est disponible côté serveur/CLI/desktop/mobile natif ; il n'est pas disponible pour Dart compilé pour le web (navigateur).
2. `FileMode.write` écrase le contenu existant du fichier ; `FileMode.append` ajoute à la fin sans effacer ce qui précède.
3. Parce qu'elles ne bloquent pas le reste du programme pendant l'opération d'E/S, qui peut prendre du temps.
4. Parce qu'il traite le fichier morceau par morceau, sans jamais devoir le charger entièrement en mémoire.
5. `PathNotFoundException`.
6. Via le paramètre `List<String> args` de la fonction `main`.
7. Une `Map<String, String>` des variables d'environnement du processus ; elle est non-modifiable.
8. Il transforme une structure Dart (Map, List, valeurs simples) en une chaîne de caractères au format JSON.
9. Il transforme une chaîne JSON en structure Dart ; il retourne `dynamic`, car la structure exacte n'est connue qu'à l'exécution.
10. Parce qu'à la compilation, `jsonDecode` ne peut pas connaître la structure du JSON qu'il recevra, cette structure dépendant du contenu de la chaîne à l'exécution.
11. Créer une frontière claire entre le JSON non typé et des objets Dart typés, en centralisant la conversion dans la classe elle-même.
12. La frontière entre le monde "non typé" du JSON brut et le monde "typé" des objets Dart utilisés dans le reste du programme.
13. Une `FormatException`.
14. Une `TypeError`, si le champ est absent (`null`) ou d'un type différent de celui attendu par le cast.
15. En castant en `List<dynamic>`, puis en appliquant `.map((item) => Type.fromJson(item as Map<String, dynamic>)).toList()`.
16. Chaque classe imbriquée définit son propre `fromJson`/`toJson` ; la classe englobante délègue simplement à ces méthodes pour ses champs imbriqués.
17. Une faute de frappe dans une clé n'est détectée qu'à l'exécution (silencieusement, en retournant `null`), pas à la compilation.
18. `factory` permet de contenir toute la logique de validation/transformation du JSON en un seul endroit nommé et réutilisable, plutôt que de la dupliquer partout où on décode ce type d'objet.
19. Il fait partie du SDK de base (`dart:convert`) — pas besoin de `pub add`, seulement d'un `import`.
20. Pour créer automatiquement tous les dossiers parents manquants dans le chemin, pas seulement le dernier segment.

## Résumé du Niveau 7

- `dart:io` (indisponible côté web) donne accès aux fichiers, arguments de ligne de commande et variables d'environnement.
- Les méthodes asynchrones (`readAsString`, `openRead` + `Stream`) sont préférables aux synchrones pour rester réactif et gérer de gros fichiers sans tout charger en mémoire.
- `jsonEncode`/`jsonDecode` (`dart:convert`) convertissent entre structures Dart et texte JSON, avec `dynamic` en sortie de `jsonDecode` faute de connaître la structure à la compilation.
- Le patron `fromJson`/`toJson` restaure la sécurité de type en établissant une frontière claire entre JSON brut et objets Dart typés, y compris pour des structures imbriquées.
- Deux points de rupture classiques à anticiper : `FormatException` (JSON mal formé) et `TypeError` (champ manquant ou de mauvais type).

\newpage

# NIVEAU 8 — PACKAGES ET DÉPENDANCES

# CHAPITRE 23 — PUB ET PUBSPEC.YAML

## 23.1 Le problème que les packages résolvent

Réécrire depuis zéro chaque brique technique (parser JSON avancé, client HTTP, tests, formatage de dates) pour chaque projet serait un gaspillage de temps énorme, et une source d'erreurs évitables — d'autres développeurs ont déjà résolu ces problèmes, testé leurs solutions à grande échelle, et les ont publiées. Un **package** est une unité de code Dart réutilisable et partageable ; **pub.dev** est le registre officiel où la communauté Dart/Flutter publie ses packages.

## 23.2 Anatomie de `pubspec.yaml`

```yaml
name: mon_projet
description: Un outil en ligne de commande pour gérer mes notes.
version: 1.0.0
publish_to: 'none'  # empêche une publication accidentelle sur pub.dev

environment:
  sdk: '^3.13.0'

dependencies:
  http: ^1.2.0
  intl: ^0.19.0

dev_dependencies:
  test: ^1.25.0
  lints: ^4.0.0
```

- **`name`** : identifiant du projet, en `snake_case` (rappel du Chapitre 2.2).
- **`version`** : version du projet lui-même, suit le versionnage sémantique (voir 23.3).
- **`environment.sdk`** : contrainte de version du Dart SDK requis — `^3.13.0` signifie "3.13.0 ou toute version compatible plus récente" (voir 23.3).
- **`dependencies`** : packages nécessaires à l'**exécution normale** du programme.
- **`dev_dependencies`** : packages utiles seulement pendant le **développement** (tests, linters) — jamais inclus dans un exécutable final compilé pour la production.

## 23.3 Versionnage sémantique (SemVer)

Un numéro de version suit le format **MAJEUR.MINEUR.CORRECTIF** (ex. `2.4.1`) :

| Partie | Incrémentée quand... | Exemple |
|---|---|---|
| **MAJEUR** | Un changement **casse** la compatibilité avec le code existant (*breaking change*) | `1.0.0` → `2.0.0` |
| **MINEUR** | Une fonctionnalité est **ajoutée**, sans rien casser | `1.2.0` → `1.3.0` |
| **CORRECTIF** | Un bug est corrigé, sans ajouter ni casser quoi que ce soit | `1.2.3` → `1.2.4` |

### Les contraintes de version dans `pubspec.yaml`

```yaml
dependencies:
  http: ^1.2.0     # équivalent à >=1.2.0 <2.0.0 — le caret "^" autorise MINEUR et CORRECTIF
  intl: '>=0.19.0 <0.20.0'   # contrainte explicite, même effet que ^0.19.0
  autre_pkg: any    # accepte n'importe quelle version — DÉCONSEILLÉ, imprévisible
```

**L'idée du caret `^`.** `^1.2.0` fait confiance au fait que les auteurs du package respectent SemVer : toute version `1.x.y` (mais pas `2.0.0`) est censée rester compatible avec le code qui utilise `http: ^1.2.0`, puisque seul un changement **MAJEUR** est autorisé à casser la compatibilité. C'est ce mécanisme qui permet à `dart pub get` de choisir automatiquement la meilleure version compatible sans intervention manuelle à chaque mise à jour mineure.

## 23.4 Dépendances normales vs dépendances de développement

```yaml
dependencies:
  http: ^1.2.0        # utilisé DANS le code de production (appels réseau)

dev_dependencies:
  test: ^1.25.0        # utilisé SEULEMENT pour écrire des tests (Chapitre 24)
  lints: ^4.0.0         # utilisé SEULEMENT pour l'analyse statique pendant le développement
```

**Pourquoi cette distinction existe.** Un exécutable compilé en AOT (rappel du Chapitre 1.7) n'embarque que ce dont le programme final a réellement besoin pour fonctionner. Un package de test n'a aucune utilité une fois le programme livré à un utilisateur final — le séparer en `dev_dependencies` documente clairement cette distinction et évite de gonfler inutilement les dépendances de production.

## 23.5 Le fichier `pubspec.lock`

```yaml
# Extrait généré automatiquement — ne JAMAIS modifier à la main
packages:
  http:
    dependency: "direct main"
    version: "1.2.2"
```

Rappel du Chapitre 2.2 : `pubspec.yaml` déclare des **contraintes** (`^1.2.0`), `pubspec.lock` fige les **versions exactes** réellement installées après résolution. Il est de bonne pratique de **committer** `pubspec.lock` dans un dépôt Git pour une application (garantir que toute l'équipe et la production utilisent exactement les mêmes versions), mais généralement de **l'exclure** pour un package destiné à être réutilisé par d'autres (laisser leurs propres contraintes décider).

## 23.6 Structure d'un package publiable (aperçu)

```
mon_package/
├── lib/
│   ├── mon_package.dart        # point d'entrée public : exporte l'API
│   └── src/                     # implémentation interne, non exposée directement
│       └── utils.dart
├── test/
│   └── mon_package_test.dart
├── pubspec.yaml
├── README.md
├── CHANGELOG.md
└── LICENSE
```

```dart
// lib/mon_package.dart
export 'src/utils.dart' show fonctionPublique;
// ce qui n'est PAS explicitement exporté ici reste invisible pour qui importe le package
```

**L'idée.** Le dossier `src/` par convention contient les détails d'implémentation ; seul ce qui est explicitement `export`é depuis `lib/mon_package.dart` (le point d'entrée du package, nommé comme le package lui-même) devient accessible à quelqu'un qui écrit `import 'package:mon_package/mon_package.dart';`. Publier réellement le package se fait ensuite avec `dart pub publish`, après avoir vérifié `dart pub publish --dry-run`.

---

## Exercices — Chapitre 23

### À toi de jouer

**Facile.** Sans lancer de commande, écris ce que devrait contenir la section `dependencies` d'un `pubspec.yaml` pour un projet qui a besoin du package `http` version `1.2.0` ou toute version mineure/correctif compatible.

**Intermédiaire.** Une bibliothèque passe de la version `2.3.1` à `3.0.0`. D'après SemVer, que peut-on déduire sur la nature du changement, sans lire le changelog ?

**Difficile.** Explique pourquoi un package qui déclare `test: ^1.25.0` dans `dependencies` (au lieu de `dev_dependencies`) est considéré comme une erreur de conception, même si le code compile et fonctionne quand même.

**Réflexion.** Pourquoi committe-t-on généralement `pubspec.lock` pour une application, mais pas pour un package réutilisable ?

### Correction

**Facile.**
```yaml
dependencies:
  http: ^1.2.0
```

**Intermédiaire.** Le passage de `2.x.x` à `3.0.0` (incrément du numéro **MAJEUR**) signale, par convention SemVer, un **breaking change** : au moins une partie de l'API publique a changé de façon incompatible avec le code écrit pour la version `2.x.x` — une mise à jour ne devrait donc pas être faite sans vérifier ce qui a changé.

**Difficile.** `test` n'est utile que pour écrire et exécuter des tests pendant le développement — il n'est jamais utilisé par le code de production lui-même. Le déclarer en `dependencies` force tous les utilisateurs du package à télécharger et embarquer cette dépendance même s'ils n'exécutent jamais les tests, gonflant inutilement l'arbre de dépendances et la taille potentielle de tout ce qui dépend de ce package.

**Réflexion.** Une application est le **produit final** : on veut que chaque environnement (développement, CI, production) utilise strictement les mêmes versions exactes, pour garantir un comportement reproductible — d'où l'intérêt de committer `pubspec.lock`. Un package, en revanche, sera utilisé par des projets **tiers** dont on ne contrôle pas les autres dépendances ; figer ses propres versions exactes empêcherait ces projets tiers de résoudre un arbre de dépendances cohérent avec leurs propres contraintes — on laisse donc `pubspec.yaml` (les contraintes, pas les versions exactes) gouverner la compatibilité.

---

## Quiz — Niveau 8 (Chapitre 23) — 20 questions

1. Qu'est-ce qu'un package en Dart, en une phrase ?
2. Quel est le registre officiel de packages Dart/Flutter ?
3. Que signifie `name` dans `pubspec.yaml`, et quelle convention de nommage doit-il suivre ?
4. À quoi sert `environment.sdk` dans `pubspec.yaml` ?
5. Quelle est la différence entre `dependencies` et `dev_dependencies` ?
6. Que signifient les trois parties MAJEUR.MINEUR.CORRECTIF du versionnage sémantique ?
7. Quand incrémente-t-on le numéro MAJEUR d'une version ?
8. Quand incrémente-t-on le numéro MINEUR d'une version ?
9. Que signifie la contrainte `^1.2.0` ?
10. Pourquoi le caret `^` permet-il à `dart pub get` de choisir automatiquement une version compatible ?
11. Quelle est la différence entre `pubspec.yaml` et `pubspec.lock` ?
12. Committe-t-on généralement `pubspec.lock` pour une application ? Et pour un package réutilisable ?
13. Pourquoi ne faut-il jamais modifier `pubspec.lock` à la main ?
14. À quoi sert le dossier `src/` par convention dans un package publiable ?
15. Comment rend-on une fonction de `src/` accessible publiquement aux utilisateurs du package ?
16. Quelle commande vérifie qu'un package est prêt à être publié, sans le publier réellement ?
17. Quelle commande publie réellement un package sur pub.dev ?
18. Pourquoi une dépendance de test embarquée par erreur en `dependencies` (au lieu de `dev_dependencies`) pose-t-elle problème pour les utilisateurs du package ?
19. Que signifie `publish_to: 'none'` dans `pubspec.yaml` d'un projet ?
20. Pourquoi la contrainte `any` pour une dépendance est-elle généralement déconseillée ?

### Réponses au quiz

1. Une unité de code Dart réutilisable et partageable, publiée notamment sur pub.dev.
2. pub.dev.
3. L'identifiant du projet ou package ; il doit suivre la convention `snake_case`.
4. Il déclare la contrainte de version du Dart SDK requis pour que le projet compile et fonctionne correctement.
5. `dependencies` liste les packages nécessaires à l'exécution normale du programme ; `dev_dependencies` liste ceux utiles seulement pendant le développement (tests, linters).
6. MAJEUR pour un changement cassant la compatibilité, MINEUR pour un ajout de fonctionnalité sans rien casser, CORRECTIF pour une correction de bug sans rien ajouter ni casser.
7. Quand un changement casse la compatibilité avec le code existant (breaking change).
8. Quand une fonctionnalité est ajoutée sans rien casser dans l'API existante.
9. Toute version compatible à partir de `1.2.0` jusqu'à, mais sans inclure, `2.0.0` — c'est-à-dire les mises à jour MINEUR et CORRECTIF.
10. Parce que SemVer garantit conventionnellement qu'aucune version MINEUR/CORRECTIF ne casse la compatibilité, il est donc sûr de choisir automatiquement la plus récente compatible.
11. `pubspec.yaml` déclare des contraintes de version ; `pubspec.lock` fige les versions exactes réellement installées après résolution de ces contraintes.
12. Oui pour une application (reproductibilité garantie) ; généralement non pour un package réutilisable (laisser les contraintes gouverner la compatibilité chez les utilisateurs tiers).
13. Parce qu'il est généré automatiquement par `dart pub get`/`pub add`/etc. à partir de la résolution des contraintes ; le modifier à la main créerait une incohérence avec l'état réel des dépendances.
14. Contenir les détails d'implémentation interne, non exposés directement à qui importe le package.
15. En l'exportant explicitement depuis le fichier `lib/nom_du_package.dart`, le point d'entrée public du package.
16. `dart pub publish --dry-run`.
17. `dart pub publish`.
18. Cela force tous les utilisateurs du package à télécharger et embarquer une dépendance dont ils n'ont jamais besoin en dehors des tests du package lui-même, gonflant inutilement leur arbre de dépendances.
19. Cela empêche une publication accidentelle du projet sur pub.dev — typique pour une application privée, pas destinée à être un package public.
20. Parce qu'elle accepte n'importe quelle version, y compris une future version majeure incompatible, rendant le comportement du projet imprévisible dans le temps.

## Résumé du Niveau 8

- Un package regroupe du code Dart réutilisable ; `pub.dev` est le registre officiel de l'écosystème Dart/Flutter.
- `pubspec.yaml` déclare l'identité du projet, la contrainte de SDK, et les dépendances (`dependencies` pour la production, `dev_dependencies` pour le développement uniquement).
- Le versionnage sémantique (MAJEUR.MINEUR.CORRECTIF) et le caret `^` permettent une résolution automatique de versions compatibles sans casser le code existant.
- `pubspec.lock` fige les versions exactes ; on le committe pour une application (reproductibilité), généralement pas pour un package (flexibilité pour les utilisateurs tiers).
- Un package publiable sépare son implémentation interne (`lib/src/`) de son API publique, explicitement exportée depuis `lib/nom_du_package.dart`.

\newpage

# NIVEAU 9 — TESTS

# CHAPITRE 24 — TESTS UNITAIRES

## 24.1 Le problème que les tests automatisés résolvent

Vérifier manuellement, à chaque modification, que tout le programme fonctionne toujours comme prévu devient vite impossible à grande échelle — trop lent, trop sujet à l'oubli, et personne ne va relancer *toutes* les vérifications manuelles à chaque petit changement. Un **test automatisé** encode une vérification une fois pour toutes, réexécutable en une commande, à tout moment, par n'importe qui (y compris une machine, en intégration continue).

## 24.2 Mettre en place `package:test`

```yaml
# pubspec.yaml
dev_dependencies:
  test: ^1.25.0
```

```bash
dart pub add --dev test
```

Rappel du Chapitre 23.4 : `test` est une dépendance de **développement**, jamais embarquée dans l'exécutable final.

## 24.3 `test()`, `group()`, `expect()`

```dart
// test/calculatrice_test.dart
import 'package:test/test.dart';

int additionner(int a, int b) => a + b;

void main() {
  group('additionner', () {
    test('additionne deux nombres positifs', () {
      expect(additionner(2, 3), equals(5));
    });

    test('gère les nombres négatifs', () {
      expect(additionner(-2, -3), equals(-5));
    });

    test('gère zéro', () {
      expect(additionner(0, 5), equals(5));
    });
  });
}
```

```bash
dart test
# 00:00 +3: All tests passed!
```

- **`test(description, corps)`** : déclare un test individuel, avec une description lisible expliquant ce qui est vérifié.
- **`group(nom, corps)`** : regroupe plusieurs tests liés (ici, tous ceux qui concernent `additionner`), pour une sortie plus organisée et lisible.
- **`expect(valeurReelle, matcher)`** : compare la valeur obtenue à une attente ; si elles ne correspondent pas, le test **échoue** avec un message explicite indiquant ce qui était attendu et ce qui a réellement été obtenu.

## 24.4 Matchers courants

```dart
import 'package:test/test.dart';

void main() {
  test('exemples de matchers', () {
    expect(5, equals(5));
    expect(5, 5);                       // equals() est implicite si on compare directement
    expect([1, 2, 3], contains(2));
    expect([1, 2, 3], hasLength(3));
    expect('Bonjour', startsWith('Bon'));
    expect(3.14, closeTo(3.14159, 0.01));  // utile pour les double (imprécision flottante)
    expect(() => throw Exception('oups'), throwsException);
    expect(null, isNull);
    expect([1, 2, 3], isNotEmpty);
    expect(10, greaterThan(5));
    expect(10, inInclusiveRange(1, 20));
  });
}
```

**Pourquoi `closeTo` pour les `double`.** Comme beaucoup de langages, Dart représente les nombres à virgule flottante en binaire, ce qui peut introduire de minuscules imprécisions (`0.1 + 0.2` ne vaut pas exactement `0.3` en mémoire). Comparer deux `double` avec une égalité stricte (`equals`) est donc fragile ; `closeTo(valeur, tolerance)` compare avec une marge acceptable.

## 24.5 Tester les exceptions

```dart
int diviser(int a, int b) {
  if (b == 0) throw ArgumentError('Division par zéro');
  return a ~/ b;
}

void main() {
  test('lève une erreur pour une division par zéro', () {
    expect(() => diviser(10, 0), throwsArgumentError);
  });

  test('lève une erreur du type attendu, message compris', () {
    expect(
      () => diviser(10, 0),
      throwsA(isA<ArgumentError>().having((e) => e.message, 'message', 'Division par zéro')),
    );
  });
}
```

**Détail important.** `expect(() => diviser(10, 0), ...)` passe une **fonction** (`() => ...`), pas le résultat de l'appel — si on écrivait `diviser(10, 0)` directement dans `expect(...)`, l'exception serait levée **avant** même que `expect` ne soit appelé, en dehors de tout mécanisme de test, et ferait planter le test au lieu de le faire "échouer proprement" avec un message clair.

## 24.6 `setUp` et `tearDown`

```dart
import 'package:test/test.dart';

class CompteBancaire {
  double solde = 0;
  void deposer(double montant) => solde += montant;
}

void main() {
  late CompteBancaire compte;

  setUp(() {
    compte = CompteBancaire();  // ré-exécuté AVANT chaque test
  });

  test('dépôt simple', () {
    compte.deposer(100);
    expect(compte.solde, equals(100));
  });

  test('dépôts multiples', () {
    compte.deposer(50);
    compte.deposer(30);
    expect(compte.solde, equals(80));
  });
}
```

**Le problème que ça résout.** Sans `setUp`, chaque test devrait recréer manuellement son propre `CompteBancaire` au début de son corps — répétitif, et risque d'oubli. `setUp` garantit un **état frais et identique** avant chaque test, évitant qu'un test n'influence accidentellement le suivant à cause d'un état partagé résiduel.

## 24.7 Aperçu des mocks (`mockito`/`mocktail`)

**Le problème.** Certaines dépendances sont difficiles ou indésirables à utiliser réellement dans un test : un appel réseau réel (lent, instable, coûteux), une base de données réelle (état partagé entre tests). Un **mock** est un objet de substitution qui **simule** le comportement d'une vraie dépendance, entièrement contrôlé par le test.

```dart
// Aperçu conceptuel avec package:mocktail (dart pub add --dev mocktail)
class ServiceMeteo {
  Future<String> obtenirMeteo(String ville) async => 'Ensoleillé';  // implémentation réelle
}

class ServiceMeteoMock extends Mock implements ServiceMeteo {}

void main() {
  test('utilise un service météo simulé', () async {
    var mock = ServiceMeteoMock();
    when(() => mock.obtenirMeteo('Douala')).thenAnswer((_) async => 'Pluvieux');

    var resultat = await mock.obtenirMeteo('Douala');
    expect(resultat, equals('Pluvieux'));
  });
}
```

Ce n'est qu'un aperçu — approfondir `mockito`/`mocktail` en détail dépasse le cadre de ce manuel, mais il est important de connaître leur existence et leur rôle dès que les tests touchent à des dépendances externes (réseau, fichiers, horloge système).

---

## Exercices — Chapitre 24

### À toi de jouer

**Facile.** Écris un test pour une fonction `estPair(int n)` qui vérifie qu'elle retourne `true` pour `4` et `false` pour `7`.

**Intermédiaire.** Écris trois tests groupés pour une classe `Pile<T>` (rappel du Chapitre 15) : empiler puis dépiler retourne le bon élément ; `estVide` est `true` sur une pile neuve ; `estVide` est `false` après un `empiler`.

**Intermédiaire.** Écris un test qui vérifie qu'une fonction `racineCarree(double x)` lève une `ArgumentError` si `x` est négatif.

**Difficile.** Utilise `setUp` pour tester une classe `PanierAchat` (avec `ajouter(Produit p)`, `total`) sur plusieurs scénarios (panier vide, un article, plusieurs articles), sans dupliquer la création du panier dans chaque test.

### Correction

**Facile.**
```dart
import 'package:test/test.dart';

bool estPair(int n) => n % 2 == 0;

void main() {
  test('4 est pair', () {
    expect(estPair(4), isTrue);
  });
  test('7 n\'est pas pair', () {
    expect(estPair(7), isFalse);
  });
}
```

**Intermédiaire 1.**
```dart
import 'package:test/test.dart';

class Pile<T> {
  final List<T> _elements = [];
  void empiler(T e) => _elements.add(e);
  T depiler() => _elements.removeLast();
  bool get estVide => _elements.isEmpty;
}

void main() {
  group('Pile', () {
    test('empiler puis dépiler retourne le bon élément', () {
      var pile = Pile<int>();
      pile.empiler(42);
      expect(pile.depiler(), equals(42));
    });

    test('estVide est true sur une pile neuve', () {
      var pile = Pile<int>();
      expect(pile.estVide, isTrue);
    });

    test('estVide est false après un empiler', () {
      var pile = Pile<int>();
      pile.empiler(1);
      expect(pile.estVide, isFalse);
    });
  });
}
```

**Intermédiaire 2.**
```dart
import 'dart:math';
import 'package:test/test.dart';

double racineCarree(double x) {
  if (x < 0) throw ArgumentError('x doit être positif ou nul');
  return sqrt(x);
}

void main() {
  test('lève une erreur pour un nombre négatif', () {
    expect(() => racineCarree(-4), throwsArgumentError);
  });
}
```

**Difficile.**
```dart
import 'package:test/test.dart';

class Produit {
  final double prix;
  Produit(this.prix);
}

class PanierAchat {
  final List<Produit> _produits = [];
  void ajouter(Produit p) => _produits.add(p);
  double get total => _produits.fold(0, (acc, p) => acc + p.prix);
}

void main() {
  late PanierAchat panier;

  setUp(() {
    panier = PanierAchat();
  });

  test('panier vide a un total de 0', () {
    expect(panier.total, equals(0));
  });

  test('un article donne son propre prix comme total', () {
    panier.ajouter(Produit(1000));
    expect(panier.total, equals(1000));
  });

  test('plusieurs articles additionnent leurs prix', () {
    panier.ajouter(Produit(1000));
    panier.ajouter(Produit(2500));
    expect(panier.total, equals(3500));
  });
}
```

---

## Quiz — Niveau 9 (Chapitre 24) — 20 questions

1. Pourquoi les tests manuels deviennent-ils impraticables à grande échelle ?
2. Quel package est utilisé pour écrire des tests unitaires en Dart pur ?
3. Dans quelle section de `pubspec.yaml` déclare-t-on `test` ?
4. Quelle commande exécute tous les tests d'un projet ?
5. Que fait `test(description, corps)` ?
6. À quoi sert `group()` ?
7. Que fait `expect(valeurReelle, matcher)` en cas d'échec ?
8. Pourquoi préfère-t-on `closeTo()` à `equals()` pour comparer des `double` ?
9. Pourquoi doit-on passer une fonction (`() => ...`) plutôt que le résultat direct d'un appel dans `expect()` pour tester une exception ?
10. Que fait `setUp()` ?
11. Quel problème `setUp()` résout-il concrètement ?
12. Qu'est-ce qu'un mock, en une phrase ?
13. Cite une situation où utiliser un mock est préférable à une vraie dépendance dans un test.
14. Quels packages courants sont utilisés pour créer des mocks en Dart ?
15. Que garantit `throwsArgumentError` dans un `expect()` ?
16. Quelle est la différence entre `test` en `dependencies` et en `dev_dependencies` ?
17. Que vérifie le matcher `hasLength(3)` ?
18. Que vérifie le matcher `isA<ArgumentError>()` ?
19. Pourquoi est-il utile qu'un test échoue avec un message explicite plutôt qu'un simple "faux/vrai" ?
20. Que permet un test automatisé qu'une vérification manuelle ne permet pas facilement ?

### Réponses au quiz

1. Parce que c'est trop lent, sujet à l'oubli, et personne ne relance systématiquement toutes les vérifications manuelles à chaque petit changement.
2. `package:test`.
3. Dans `dev_dependencies`.
4. `dart test`.
5. Il déclare un test individuel avec une description lisible et un corps qui contient les vérifications.
6. Regrouper plusieurs tests liés, pour une organisation et une lisibilité de la sortie plus claires.
7. Il échoue avec un message explicite indiquant ce qui était attendu et ce qui a réellement été obtenu.
8. Parce que les `double` peuvent avoir de minuscules imprécisions dues à la représentation binaire des nombres à virgule flottante, rendant une égalité stricte fragile.
9. Parce que sinon l'exception serait levée avant même que `expect` ne soit appelé, en dehors du mécanisme de test, faisant planter le test au lieu de le faire échouer proprement.
10. Il ré-exécute du code de préparation avant chaque test, pour garantir un état frais et identique.
11. Éviter la duplication de code de préparation dans chaque test, et éviter qu'un test n'influence accidentellement le suivant via un état résiduel partagé.
12. Un objet de substitution qui simule le comportement d'une vraie dépendance, entièrement contrôlé par le test.
13. Un appel réseau réel (lent, instable, coûteux) ou une base de données réelle (état partagé entre tests) dans un test unitaire.
14. `mockito` et `mocktail`.
15. Que l'appel à la fonction passée lève bien une `ArgumentError`.
16. `test` en `dependencies` serait embarqué même dans l'exécutable final de production, ce qui est inutile ; en `dev_dependencies`, il ne l'est jamais.
17. Que la collection testée (liste, chaîne...) a exactement 3 éléments/caractères.
18. Que l'exception levée est bien une instance de `ArgumentError` (ou d'une sous-classe).
19. Cela accélère le débogage : on sait immédiatement quelle valeur était attendue et laquelle a été réellement obtenue, sans devoir ajouter des `print` manuellement.
20. Une réexécution rapide, fiable et répétable de toutes les vérifications à tout moment, y compris automatiquement par une machine (intégration continue), sans intervention humaine.

## Résumé du Niveau 9

- `package:test` (en `dev_dependencies`) fournit `test()`, `group()`, et `expect()` pour écrire des vérifications automatisées et réexécutables.
- Les matchers (`equals`, `contains`, `closeTo`, `throwsException`...) expriment précisément ce qui est attendu, avec des messages d'échec explicites.
- Tester une exception nécessite de passer une fonction à `expect()`, pas le résultat direct de l'appel.
- `setUp()` évite la duplication de préparation et garantit l'isolation entre tests.
- Les mocks (`mockito`/`mocktail`) simulent des dépendances difficiles ou indésirables à utiliser réellement dans un test (réseau, base de données).

\newpage

# NIVEAU 10 — ARCHITECTURE ET BONNES PRATIQUES

# CHAPITRE 25 — ARCHITECTURE ET PRINCIPES

## 25.1 Le problème que l'architecture logicielle résout

Un petit script tient entièrement dans un seul fichier sans problème. Mais dès qu'un projet grandit (plusieurs centaines ou milliers de lignes, plusieurs contributeurs, plusieurs mois de vie), l'absence d'organisation devient un frein concret : retrouver où modifier quelque chose prend du temps, une modification a des effets de bord inattendus ailleurs, tester une partie isolément devient impossible. L'**architecture** est l'ensemble des choix structurels qui rendent un projet compréhensible, modifiable et testable dans la durée — pas une contrainte bureaucratique, mais un investissement qui se rembourse dès que le projet dépasse une certaine taille.

## 25.2 Principes SOLID appliqués à Dart

**S — Responsabilité unique (*Single Responsibility*).** Une classe ne devrait avoir qu'**une seule raison de changer**.

```dart
// ❌ Mauvaise pratique : une classe qui fait trop de choses
class GestionnaireUtilisateur {
  void creerUtilisateur(String nom) { /* ... */ }
  void envoyerEmailBienvenue(String email) { /* ... */ }  // responsabilité différente !
  void genererRapportPDF() { /* ... */ }                   // encore une autre !
}

// ✅ Bonne pratique : séparer les responsabilités
class RepositoryUtilisateur {
  void creerUtilisateur(String nom) { /* ... */ }
}

class ServiceEmail {
  void envoyerEmailBienvenue(String email) { /* ... */ }
}

class GenerateurRapport {
  void genererRapportPDF() { /* ... */ }
}
```

**O — Ouvert/fermé (*Open/Closed*).** Rappel direct du Chapitre 13.7 : un code bien conçu est **ouvert à l'extension** (ajouter de nouvelles sous-classes) sans être **fermé aux modifications** (sans devoir toucher au code existant qui fonctionne déjà).

**L — Substitution de Liskov (*Liskov Substitution*).** Une sous-classe doit pouvoir remplacer sa superclasse sans casser le comportement attendu par le code appelant.

```dart
// ❌ Viole Liskov : Autruche ne peut pas honorer le contrat de Oiseau
class Oiseau {
  void voler() => print('Je vole');
}
class Autruche extends Oiseau {
  @override
  void voler() => throw UnsupportedError('Les autruches ne volent pas');  // surprise !
}
```

**I — Ségrégation des interfaces (*Interface Segregation*).** Mieux vaut plusieurs interfaces petites et ciblées qu'une seule grande interface que chaque classe doit implémenter en entier, même pour des méthodes qui ne la concernent pas.

**D — Inversion de dépendances (*Dependency Inversion*).** Approfondi en 25.3.

## 25.3 Injection de dépendances (aperçu)

```dart
// ❌ Couplage fort : ServiceCommande crée lui-même sa dépendance concrète
class ServiceCommande {
  final ServiceEmailSMTP _email = ServiceEmailSMTP();  // impossible à remplacer pour un test

  void confirmerCommande(String id) {
    _email.envoyer('Commande $id confirmée');
  }
}

// ✅ Injection de dépendances : la dépendance est fournie de l'extérieur
abstract class ServiceEmail {
  void envoyer(String message);
}

class ServiceEmailSMTP implements ServiceEmail {
  @override
  void envoyer(String message) => print('Envoi SMTP : $message');
}

class ServiceCommande {
  final ServiceEmail _email;
  ServiceCommande(this._email);  // injecté via le constructeur

  void confirmerCommande(String id) {
    _email.envoyer('Commande $id confirmée');
  }
}

void main() {
  var service = ServiceCommande(ServiceEmailSMTP());
  service.confirmerCommande('CMD001');
}
```

**Le problème que ça résout.** Dans la version couplée, `ServiceCommande` est **impossible à tester sans envoyer un vrai email** (rappel des mocks du Chapitre 24.7) et **impossible à faire évoluer** (changer de fournisseur d'email oblige à modifier `ServiceCommande` directement). En injectant une **abstraction** (`ServiceEmail`, l'interface) plutôt qu'une implémentation concrète, `ServiceCommande` ne dépend plus que du **contrat**, pas des détails — exactement le principe D de SOLID : dépendre d'abstractions, pas d'implémentations concrètes.

## 25.4 Organisation d'un projet — `lib/`

### Organisation par couche (*layer-first*)

```
lib/
├── models/
│   ├── utilisateur.dart
│   └── commande.dart
├── services/
│   ├── service_email.dart
│   └── service_commande.dart
├── repositories/
│   └── repository_utilisateur.dart
└── main.dart
```

### Organisation par fonctionnalité (*feature-first*)

```
lib/
├── utilisateurs/
│   ├── modele_utilisateur.dart
│   ├── service_utilisateur.dart
│   └── repository_utilisateur.dart
├── commandes/
│   ├── modele_commande.dart
│   ├── service_commande.dart
│   └── repository_commande.dart
└── main.dart
```

**Quand choisir quoi.** L'organisation par couche convient à de petits projets où les catégories techniques (modèles, services) restent peu nombreuses et faciles à parcourir mentalement. L'organisation par fonctionnalité **passe mieux à l'échelle** : tout ce qui concerne "commandes" reste regroupé au même endroit, ce qui limite le besoin de naviguer entre des dizaines de dossiers techniques dispersés dès que le projet grandit — c'est l'approche généralement recommandée pour des projets Flutter/Dart de taille moyenne à grande (comme un projet tel que CamRide, avec ses multiples modules).

## 25.5 Documentation avec `///`

```dart
/// Calcule le prix total d'une commande, taxes incluses.
///
/// [sousTotal] est le montant avant taxes, en FCFA.
/// [tauxTaxe] est exprimé en fraction (ex. 0.1925 pour 19,25%).
///
/// Lève une [ArgumentError] si [sousTotal] est négatif.
double calculerPrixTotal(double sousTotal, double tauxTaxe) {
  if (sousTotal < 0) throw ArgumentError('sousTotal ne peut pas être négatif');
  return sousTotal * (1 + tauxTaxe);
}
```

Rappel du Chapitre 3.5 : `///` génère une documentation officielle via `dart doc`, visible aussi directement dans l'autocomplétion de l'éditeur (VS Code). Documenter le "pourquoi" et les cas limites (comme l'exception levée ici) apporte bien plus de valeur que de reformuler ce que le code dit déjà clairement par lui-même.

---

## Exercices — Chapitre 25

### À toi de jouer

**Facile.** Identifie la violation du principe de responsabilité unique dans cette classe, et propose une refactorisation :
```dart
class Article {
  String titre;
  Article(this.titre);
  void sauvegarderEnBaseDeDonnees() { /* ... */ }
  void formaterEnHTML() { /* ... */ }
}
```

**Intermédiaire.** Réécris `ServiceCommande` (25.3) pour qu'il dépende aussi d'un `ServiceStockage` abstrait (`void sauvegarder(String donnees)`), injecté par le constructeur.

**Difficile.** Propose une structure de dossiers `feature-first` pour un projet comme CamRide (modules : courses, livraisons, paiements, utilisateurs) — liste seulement les dossiers principaux, pas chaque fichier.

**Réflexion.** Pourquoi l'injection de dépendances facilite-t-elle particulièrement l'écriture de tests unitaires (rappel du Chapitre 24) ?

### Correction

**Facile.** `Article` mélange une donnée métier avec deux responsabilités techniques différentes (persistance, présentation). Refactorisation :
```dart
class Article {
  String titre;
  Article(this.titre);
}

class RepositoryArticle {
  void sauvegarder(Article article) { /* ... */ }
}

class FormateurArticleHTML {
  String formater(Article article) => '<h1>${article.titre}</h1>';
}
```

**Intermédiaire.**
```dart
abstract class ServiceStockage {
  void sauvegarder(String donnees);
}

class ServiceCommande {
  final ServiceEmail _email;
  final ServiceStockage _stockage;
  ServiceCommande(this._email, this._stockage);

  void confirmerCommande(String id) {
    _stockage.sauvegarder('Commande $id');
    _email.envoyer('Commande $id confirmée');
  }
}
```

**Difficile.**
```
lib/
├── courses/
├── livraisons/
├── paiements/
├── utilisateurs/
├── partages/        (widgets/utilitaires communs à plusieurs modules)
└── main.dart
```

**Réflexion.** Parce qu'un test peut fournir une **implémentation simulée** (un mock, rappel du Chapitre 24.7) de la dépendance abstraite au lieu de la vraie — sans injection, la classe créerait elle-même sa dépendance concrète en interne, rendant impossible son remplacement par un mock sans modifier le code de la classe elle-même pour le test.

---

# CHAPITRE 26 — DÉBOGAGE

## 26.1 `print` debugging vs débogueur

```dart
void calculerMoyenne(List<int> notes) {
  print('DEBUG: notes reçues = $notes');  // print debugging : rapide, mais à retirer ensuite
  var total = notes.fold(0, (a, b) => a + b);
  print('DEBUG: total = $total');
  var moyenne = total / notes.length;
  print('Moyenne : $moyenne');
}
```

**Limites du `print` debugging.** Rapide à mettre en place, mais il faut penser à **retirer** chaque `print` de débogage avant de livrer le code (sinon la sortie du programme se pollue), et il ne permet pas d'**inspecter l'état** à un instant précis sans avoir anticipé exactement quelle variable afficher à l'avance.

## 26.2 Le débogueur intégré de VS Code (rappel enrichi du Chapitre 2.3)

1. Place un **point d'arrêt** (*breakpoint*) en cliquant dans la marge à gauche d'une ligne de code.
2. Lance avec **F5** — l'exécution s'arrête automatiquement dès qu'elle atteint cette ligne.
3. Inspecte **toutes** les variables actuellement en portée dans le panneau latéral, sans avoir eu besoin de prévoir un seul `print`.
4. Utilise **Step Over** (F10, exécute la ligne courante sans entrer dans les fonctions appelées), **Step Into** (F11, entre dans la fonction appelée pour l'examiner ligne par ligne), **Step Out** (Shift+F11, termine la fonction courante et remonte à l'appelante).
5. Ajoute un **point d'arrêt conditionnel** (clic droit sur le point d'arrêt) pour ne s'arrêter que si une expression est vraie — utile dans une boucle de 10 000 itérations où seule l'itération n°9 999 pose problème.

**Pourquoi c'est supérieur au `print` debugging pour un bug complexe.** Le débogueur permet d'explorer **n'importe quelle** variable en portée au moment de l'arrêt, y compris celles auxquelles on n'avait pas pensé à l'avance — alors que le `print` debugging n'affiche que ce qui a été explicitement anticipé et codé en dur.

## 26.3 `dart:developer` — outils de profilage

```dart
import 'dart:developer' as developer;

void main() {
  developer.log('Démarrage du traitement', name: 'MonApp.traitement');

  developer.Timeline.startSync('CalculLourd');
  var resultat = calculComplexe();
  developer.Timeline.finishSync();

  developer.log('Résultat : $resultat', name: 'MonApp.traitement');
}

int calculComplexe() {
  int somme = 0;
  for (int i = 0; i < 1000000; i++) {
    somme += i;
  }
  return somme;
}
```

`developer.log` offre un logging structuré (avec un `name` de catégorie, un niveau de sévérité optionnel), plus adapté qu'un simple `print` pour une application qui grandit — les logs peuvent être filtrés par catégorie dans les outils de développement (comme les DevTools de Dart/Flutter). `Timeline.startSync`/`finishSync` marquent une section de code à profiler pour en mesurer précisément la durée.

## 26.4 Analyser une stack trace

```dart
void a() => b();
void b() => c();
void c() => throw Exception('Problème trouvé ici');

void main() {
  a();
}
```

```
Unhandled exception:
Exception: Problème trouvé ici
#0      c (file:///bin/exemple.dart:3:14)
#1      b (file:///bin/exemple.dart:2:14)
#2      a (file:///bin/exemple.dart:1:14)
#3      main (file:///bin/exemple.dart:6:3)
```

**Comment la lire.** Rappel direct du Chapitre 20.6 (déroulement de la pile) : la stack trace liste les appels **du plus récent (`#0`) au plus ancien**, c'est-à-dire de l'endroit exact où l'exception a été levée (`c`, ligne 3) jusqu'à la chaîne d'appels qui y a mené (`b` a appelé `c`, `a` a appelé `b`, `main` a appelé `a`). La ligne `#0` est presque toujours le point de départ le plus utile pour localiser un bug — c'est là, précisément, que le programme a rencontré le problème.

## 26.5 `assert` — vérifications de développement

```dart
double calculerRacine(double x) {
  assert(x >= 0, 'x doit être positif ou nul, reçu : $x');
  return sqrt(x);
}
```

**L'idée.** `assert` vérifie une condition **uniquement en mode développement** (les assertions sont automatiquement désactivées dans un build de production compilé en AOT, rappel du Chapitre 1.7, pour ne pas ralentir le programme livré). Elles servent à détecter tôt, pendant le développement, des situations qui **ne devraient jamais** se produire si le reste du code est correct — une sorte de garde-fou interne, différent d'une validation d'entrée utilisateur (qui doit, elle, rester active en production via un vrai `throw`, rappel du Chapitre 20.3).

---

## Exercices — Chapitre 26

### À toi de jouer

**Facile.** Remplace les `print` de débogage de l'exemple 26.1 par des appels à `developer.log` avec un `name` approprié.

**Intermédiaire.** Place mentalement un point d'arrêt conditionnel dans une boucle `for (int i = 0; i < 1000; i++)` qui ne devrait s'arrêter que lorsque `i == 500`. Décris la condition que tu écrirais dans VS Code.

**Difficile.** Étant donné cette stack trace, identifie la fonction où l'exception a été levée en premier, et la chaîne d'appels qui y a mené :
```
#0      validerAge (file:///bin/app.dart:15:9)
#1      creerUtilisateur (file:///bin/app.dart:22:5)
#2      main (file:///bin/app.dart:30:3)
```

**Réflexion.** Pourquoi les `assert` sont-ils automatiquement désactivés dans un build de production, alors qu'un `throw` explicite pour valider une entrée utilisateur, lui, doit rester actif ?

### Correction

**Facile.**
```dart
import 'dart:developer' as developer;

void calculerMoyenne(List<int> notes) {
  developer.log('notes reçues = $notes', name: 'MonApp.calculerMoyenne');
  var total = notes.fold(0, (a, b) => a + b);
  developer.log('total = $total', name: 'MonApp.calculerMoyenne');
  var moyenne = total / notes.length;
  print('Moyenne : $moyenne');
}
```

**Intermédiaire.** La condition serait `i == 500` : VS Code n'arrêtera l'exécution que lorsque cette expression sera vraie, ignorant silencieusement les 500 itérations précédentes.

**Difficile.** L'exception a été levée en premier dans `validerAge` (ligne 15, `#0`). La chaîne d'appels est : `main` (ligne 30) a appelé `creerUtilisateur` (ligne 22), qui a appelé `validerAge` (ligne 15), où l'exception a été levée.

**Réflexion.** Un `assert` vérifie une condition qui, si le reste du code est **correct**, ne devrait **jamais** être fausse — c'est un garde-fou pour détecter un bug de programmation pendant le développement, pas une situation normale à anticiper en production. Le désactiver en production évite un coût de performance inutile pour vérifier quelque chose déjà censé être garanti. Un `throw` de validation, en revanche, gère une situation **normale et attendue** (une entrée utilisateur invalide *va* arriver un jour en production) — le désactiver laisserait passer des données invalides silencieusement, exactement le problème que la validation cherche à éviter.

---

## Quiz — Niveau 10 (Chapitres 25 à 26) — 20 questions

1. Que signifie le "S" dans SOLID, et que garantit-il ?
2. Que signifie le "O" dans SOLID (rappel du Chapitre 13) ?
3. Que garantit le principe de substitution de Liskov ("L") ?
4. Que recommande le principe de ségrégation des interfaces ("I") ?
5. Que recommande le principe d'inversion de dépendances ("D") ?
6. Qu'est-ce que l'injection de dépendances, en une phrase ?
7. Pourquoi une classe qui crée elle-même ses dépendances concrètes est-elle difficile à tester ?
8. Quelle est la différence entre une organisation `layer-first` et `feature-first` d'un projet ?
9. Pourquoi l'organisation `feature-first` passe-t-elle mieux à l'échelle sur un gros projet ?
10. À quoi sert la documentation `///`, et quelle commande la génère ?
11. Quelle est la principale limite du `print` debugging ?
12. Que fait un point d'arrêt (*breakpoint*) dans un débogueur ?
13. Quelle est la différence entre Step Over et Step Into ?
14. À quoi sert un point d'arrêt conditionnel ?
15. Pourquoi le débogueur est-il supérieur au `print` debugging pour explorer un état inattendu ?
16. À quoi sert `dart:developer`, par rapport à un simple `print` ?
17. Comment lit-on une stack trace : du plus récent au plus ancien appel, ou l'inverse ?
18. Quelle ligne d'une stack trace pointe généralement vers l'endroit le plus utile pour localiser un bug ?
19. À quoi sert `assert`, et quand est-il actif ?
20. Pourquoi un `throw` de validation d'entrée utilisateur ne doit-il jamais être remplacé par un simple `assert` ?

### Réponses au quiz

1. Responsabilité unique : une classe ne devrait avoir qu'une seule raison de changer.
2. Ouvert/fermé : le code doit être ouvert à l'extension (nouvelles sous-classes) sans devoir être modifié pour cela.
3. Qu'une sous-classe peut remplacer sa superclasse sans casser le comportement attendu par le code appelant.
4. Préférer plusieurs interfaces petites et ciblées à une seule grande interface que chaque classe doit implémenter en entier.
5. Dépendre d'abstractions (interfaces/classes abstraites), pas d'implémentations concrètes.
6. Fournir les dépendances d'une classe depuis l'extérieur (typiquement via le constructeur), plutôt que de les créer elle-même en interne.
7. Parce qu'il est impossible de la remplacer par un mock (rappel du Chapitre 24.7) sans modifier le code de la classe elle-même.
8. `layer-first` organise par catégorie technique (models, services...) ; `feature-first` organise par domaine métier (utilisateurs, commandes...).
9. Parce que tout ce qui concerne une fonctionnalité reste regroupé au même endroit, limitant le besoin de naviguer entre de nombreux dossiers techniques dispersés.
10. Elle documente une fonction/classe pour l'autocomplétion de l'éditeur et la documentation générée ; la commande `dart doc` la génère.
11. Il faut retirer chaque `print` avant de livrer le code, et il ne permet d'inspecter que ce qui a été explicitement anticipé à l'avance.
12. Il arrête automatiquement l'exécution du programme dès qu'elle atteint la ligne où il a été placé.
13. Step Over exécute la ligne courante sans entrer dans les fonctions qu'elle appelle ; Step Into entre dans la fonction appelée pour l'examiner ligne par ligne.
14. Ne s'arrêter que si une expression donnée est vraie, utile dans une boucle où seule une itération précise pose problème.
15. Parce qu'il permet d'explorer n'importe quelle variable en portée au moment de l'arrêt, y compris celles auxquelles on n'avait pas pensé à l'avance.
16. Il offre un logging structuré (catégorisé par `name`) et des outils de profilage (`Timeline`), plus adaptés qu'un simple `print` pour une application qui grandit.
17. Du plus récent (`#0`) au plus ancien.
18. La ligne `#0`, qui pointe vers l'endroit exact où l'exception a été levée.
19. Il vérifie une condition qui ne devrait jamais être fausse si le reste du code est correct ; il n'est actif qu'en mode développement, désactivé en production.
20. Parce que `assert` est désactivé en production, laissant passer silencieusement des entrées utilisateur invalides que la validation était censée bloquer.

## Résumé du Niveau 10

- Les principes SOLID (responsabilité unique, ouvert/fermé, substitution de Liskov, ségrégation des interfaces, inversion de dépendances) guident la conception d'un code maintenable dans la durée.
- L'injection de dépendances (dépendre d'abstractions, fournies depuis l'extérieur) facilite le test et l'évolution d'un code, en évitant le couplage fort à des implémentations concrètes.
- L'organisation `feature-first` d'un projet Dart/Flutter passe généralement mieux à l'échelle que `layer-first`, en gardant chaque fonctionnalité regroupée.
- Le débogueur intégré (points d'arrêt, Step Over/Into/Out, points d'arrêt conditionnels) surpasse le `print` debugging pour explorer un état inattendu.
- Une stack trace se lit du plus récent (`#0`, l'endroit exact du problème) au plus ancien appel ; `assert` détecte des bugs de programmation en développement uniquement, sans jamais remplacer une validation d'entrée utilisateur qui doit rester active en production.

\newpage

# NIVEAU 11 — ALGORITHMES ET STRUCTURES DE DONNÉES

# CHAPITRE 27 — COMPLEXITÉ, STRUCTURES ET TRI

## 27.1 Le problème que la complexité algorithmique résout

Deux programmes peuvent produire le même résultat correct, mais l'un peut devenir inutilisable dès que les données grandissent (une recherche qui prend 10 secondes sur 1 million d'éléments) alors que l'autre reste rapide (0,001 seconde). Sans langage commun pour **comparer** l'efficacité de deux approches indépendamment du matériel utilisé, il est impossible de choisir la bonne stratégie avant même d'avoir un problème de performance en production.

## 27.2 La notation Big O

La notation **Big O** décrit comment le temps d'exécution (ou la mémoire utilisée) d'un algorithme **croît** en fonction de la taille de l'entrée `n`, dans le pire des cas, en ignorant les constantes et les détails d'implémentation précis.

| Notation | Nom | Exemple | Comportement quand `n` double |
|---|---|---|---|
| `O(1)` | Constant | Accès à `liste[i]` | Temps inchangé |
| `O(log n)` | Logarithmique | Recherche binaire (27.6) | Temps augmente à peine |
| `O(n)` | Linéaire | Parcourir une `List` une fois | Temps double |
| `O(n log n)` | Quasi-linéaire | Tri par fusion, tri rapide | Un peu plus que le double |
| `O(n²)` | Quadratique | Tri à bulles (27.5), boucles imbriquées sur `n` | Temps quadruple |

```dart
// O(1) — indépendant de la taille de la liste
int premier(List<int> l) => l[0];

// O(n) — un parcours complet
bool contient(List<int> l, int cible) {
  for (var x in l) {
    if (x == cible) return true;
  }
  return false;
}

// O(n²) — une boucle imbriquée dans une autre, toutes deux de taille n
bool aDesDoublons(List<int> l) {
  for (int i = 0; i < l.length; i++) {
    for (int j = i + 1; j < l.length; j++) {
      if (l[i] == l[j]) return true;
    }
  }
  return false;
}
```

**Pourquoi ignorer les constantes.** `O(2n)` et `O(n)` sont tous deux notés `O(n)` — la notation Big O s'intéresse à la **tendance de croissance** à grande échelle, pas à la performance exacte sur une taille donnée. Ce qui compte, c'est de savoir si un algorithme va rester praticable ou s'effondrer quand `n` devient très grand (des milliers, millions d'éléments) — un facteur constant devient négligeable face à un changement de catégorie de croissance.

## 27.3 Structures de données — rappel et complexités

| Structure | Accès par index | Recherche | Insertion en fin | Insertion au début |
|---|---|---|---|---|
| `List` (Chapitre 9) | `O(1)` | `O(n)` | `O(1)` amorti (rappel 9.6) | `O(n)` (décale tout) |
| `Set` (table de hachage, rappel 9.2) | N/A | `O(1)` en moyenne | `O(1)` en moyenne | N/A |
| `Map` (table de hachage) | `O(1)` par clé, en moyenne | `O(1)` par clé | `O(1)` en moyenne | N/A |

**Pourquoi un `Set`/`Map` est en `O(1)` alors qu'une `List` est en `O(n)` pour une recherche.** Rappel direct du Chapitre 9.2 : une table de hachage calcule directement l'emplacement probable d'un élément via son `hashCode`, sans parcourir toute la collection — alors qu'une `List` doit, dans le pire cas, examiner chaque élément un par un jusqu'à trouver (ou ne pas trouver) la cible.

## 27.4 Liste chaînée, Pile, File — implémentations simples

```dart
class Noeud<T> {
  T valeur;
  Noeud<T>? suivant;
  Noeud(this.valeur);
}

class ListeChainee<T> {
  Noeud<T>? tete;

  void ajouterEnTete(T valeur) {
    var nouveau = Noeud(valeur);
    nouveau.suivant = tete;
    tete = nouveau;
  }

  void afficher() {
    var courant = tete;
    var elements = <T>[];
    while (courant != null) {
      elements.add(courant.valeur);
      courant = courant.suivant;
    }
    print(elements);
  }
}
```

**Différence avec `List`.** Une `List` (Chapitre 9.6) est soutenue par un **tableau contigu** en mémoire (accès direct par index en `O(1)`, mais insertion au début coûteuse en `O(n)`). Une **liste chaînée** relie ses éléments par des références (`suivant`) éparpillées en mémoire — l'accès par index devient `O(n)` (il faut suivre la chaîne), mais l'insertion en tête devient `O(1)` (il suffit de rebrancher un lien, sans décaler quoi que ce soit).

```dart
// Une File (Queue) : premier entré, premier sorti (FIFO)
import 'dart:collection';

void main() {
  var file = Queue<String>();
  file.addLast('Client 1');
  file.addLast('Client 2');
  print(file.removeFirst());  // Client 1 — le premier arrivé est le premier servi
}
```

`Queue` (de `dart:collection`) est optimisée pour des ajouts/retraits efficaces aux **deux extrémités**, contrairement à une `List` où retirer le premier élément (`removeAt(0)`) coûte `O(n)` (tout le reste doit être décalé).

## 27.5 Tri — bubble sort et aperçu du tri par fusion

```dart
void triABulles(List<int> liste) {
  for (int i = 0; i < liste.length - 1; i++) {
    for (int j = 0; j < liste.length - 1 - i; j++) {
      if (liste[j] > liste[j + 1]) {
        var temp = liste[j];
        liste[j] = liste[j + 1];
        liste[j + 1] = temp;
      }
    }
  }
}
```

**Comment ça marche.** À chaque passage, les paires adjacentes hors d'ordre sont échangées — le plus grand élément restant "remonte" progressivement à sa place correcte, comme une bulle. Complexité : `O(n²)` dans le pire cas (deux boucles imbriquées sur `n`) — **simple à comprendre, mais inefficace** sur de grandes listes.

```dart
List<int> triParFusion(List<int> liste) {
  if (liste.length <= 1) return liste;

  int milieu = liste.length ~/ 2;
  var gauche = triParFusion(liste.sublist(0, milieu));
  var droite = triParFusion(liste.sublist(milieu));

  return fusionner(gauche, droite);
}

List<int> fusionner(List<int> gauche, List<int> droite) {
  var resultat = <int>[];
  int i = 0, j = 0;
  while (i < gauche.length && j < droite.length) {
    if (gauche[i] <= droite[j]) {
      resultat.add(gauche[i++]);
    } else {
      resultat.add(droite[j++]);
    }
  }
  resultat.addAll(gauche.sublist(i));
  resultat.addAll(droite.sublist(j));
  return resultat;
}
```

**L'idée du tri par fusion.** Diviser récursivement la liste en deux moitiés jusqu'à obtenir des listes d'un seul élément (déjà triées par définition), puis **fusionner** ces sous-listes triées deux à deux, en remontant. Complexité : `O(n log n)` — bien plus efficace que le tri à bulles sur de grandes listes (`log n` niveaux de division, chacun coûtant `O(n)` pour fusionner). C'est ce type d'algorithme (ou des variantes comme le tri rapide) que `List.sort()` du SDK Dart utilise en interne — écrire son propre tri en pratique n'est presque jamais nécessaire, mais comprendre le mécanisme aide à raisonner sur la performance d'un code.

## 27.6 Recherche — linéaire vs binaire

```dart
// Recherche linéaire — O(n), fonctionne sur une liste NON triée
int rechercheLineaire(List<int> liste, int cible) {
  for (int i = 0; i < liste.length; i++) {
    if (liste[i] == cible) return i;
  }
  return -1;
}

// Recherche binaire — O(log n), EXIGE une liste déjà triée
int rechercheBinaire(List<int> liste, int cible) {
  int debut = 0, fin = liste.length - 1;
  while (debut <= fin) {
    int milieu = (debut + fin) ~/ 2;
    if (liste[milieu] == cible) return milieu;
    if (liste[milieu] < cible) {
      debut = milieu + 1;
    } else {
      fin = milieu - 1;
    }
  }
  return -1;
}
```

**Pourquoi la recherche binaire est-elle si rapide.** À chaque comparaison, elle **élimine la moitié** des candidats restants (comme deviner un nombre entre 1 et 100 en demandant "plus grand ou plus petit ?" à chaque tentative) — sur un million d'éléments, il ne faut qu'environ 20 comparaisons (`log₂(1 000 000) ≈ 20`) au lieu de potentiellement un million pour la recherche linéaire. **Condition indispensable :** la liste doit être **déjà triée**, sinon l'algorithme donne des résultats incorrects — le coût du tri initial (`O(n log n)`) doit être amorti sur suffisamment de recherches ultérieures pour en valoir la peine.

---

## Exercices — Chapitre 27

### À toi de jouer

**Facile.** Quelle est la complexité (en notation Big O) de cette fonction, et pourquoi ?
```dart
int sommeListe(List<int> l) {
  int total = 0;
  for (var x in l) {
    total += x;
  }
  return total;
}
```

**Intermédiaire.** Implémente une méthode `taille()` sur `ListeChainee<T>` (27.4) qui compte le nombre de nœuds. Quelle est sa complexité ?

**Intermédiaire.** Trace à la main les étapes de `rechercheBinaire([1, 3, 5, 7, 9, 11], 7)` : quelles valeurs de `milieu` sont testées, dans quel ordre ?

**Difficile.** Pourquoi `triParFusion` a-t-il une complexité de `O(n log n)` et non `O(n²)` comme le tri à bulles — explique en te basant sur le nombre de niveaux de récursion et le coût de chaque fusion.

**Réflexion.** Dans quelle situation concrète choisirais-tu délibérément un tri à bulles (`O(n²)`) plutôt qu'un tri par fusion (`O(n log n)`), malgré sa complexité théorique moins bonne ?

### Correction

**Facile.** `O(n)` — la fonction parcourt chaque élément de la liste exactement une fois, sans boucle imbriquée ; le temps d'exécution croît proportionnellement à la taille de `l`.

**Intermédiaire 1.**
```dart
int taille() {
  int compte = 0;
  var courant = tete;
  while (courant != null) {
    compte++;
    courant = courant.suivant;
  }
  return compte;
}
```
Complexité : `O(n)` — il faut suivre la chaîne entière, un nœud n'ayant pas de compteur de taille intégré (contrairement à `List.length`, qui est `O(1)` car maintenu à jour à chaque modification).

**Intermédiaire 2.** `debut=0, fin=5` → `milieu=2` (`liste[2]=5 < 7`) → `debut=3, fin=5` → `milieu=4` (`liste[4]=9 > 7`) → `debut=3, fin=3` → `milieu=3` (`liste[3]=7`, trouvé, retourne l'index 3). Trois comparaisons pour trouver l'élément, au lieu de 4 en recherche linéaire.

**Difficile.** La liste est divisée en deux à chaque niveau de récursion, jusqu'à des sous-listes d'un seul élément — cela crée exactement `log₂(n)` niveaux (puisque diviser par deux répétitivement `n` fois pour atteindre 1 prend `log₂(n)` étapes). À **chaque** niveau, fusionner toutes les sous-listes de ce niveau coûte au total `O(n)` (chaque élément est examiné une fois par la fusion, peu importe la taille des sous-listes à ce niveau). Le coût total est donc `(nombre de niveaux) × (coût par niveau)` = `O(log n) × O(n)` = `O(n log n)` — contre `O(n²)` pour le tri à bulles, qui compare chaque paire possible sans division intelligente du problème.

**Réflexion.** Sur une **très petite** liste (quelques éléments), la différence de performance entre `O(n²)` et `O(n log n)` est négligeable en pratique, et le tri à bulles a l'avantage d'être **plus simple à écrire, lire et déboguer** — dans un contexte où la lisibilité prime et où la taille des données est garantie petite et fixe (ex. trier 5 scores dans un mini-jeu), la complexité théorique supérieure du tri par fusion n'apporte aucun bénéfice réel, seulement de la complexité de code superflue.

---

## Quiz — Niveau 11 (Chapitre 27) — 20 questions

1. Que décrit la notation Big O, en une phrase ?
2. Pourquoi la notation Big O ignore-t-elle les constantes (`O(2n)` devient `O(n)`) ?
3. Quelle est la complexité d'un accès par index sur une `List` ?
4. Quelle est la complexité d'une recherche sur une `List` non triée ?
5. Quelle est la complexité moyenne d'une recherche dans un `Set` ou une `Map`, et pourquoi ?
6. Quelle est la complexité de l'insertion en fin de `List`, en amorti ?
7. Quelle est la complexité de l'insertion en début de `List`, et pourquoi est-elle différente de l'insertion en fin ?
8. Qu'est-ce qu'une liste chaînée, et en quoi diffère-t-elle structurellement d'une `List` ?
9. Quelle est la complexité de l'insertion en tête d'une liste chaînée ? Et de l'accès par index ?
10. Que garantit une structure `Queue` (FIFO) ?
11. Pourquoi `Queue` est-elle plus adaptée qu'une `List` pour retirer efficacement le premier élément ?
12. Quelle est la complexité du tri à bulles dans le pire des cas ?
13. Décris en une phrase le principe du tri par fusion.
14. Quelle est la complexité du tri par fusion, et pourquoi est-elle meilleure que celle du tri à bulles ?
15. Quel algorithme le SDK Dart utilise-t-il en interne pour `List.sort()` (en termes de complexité) ?
16. Quelle est la condition indispensable pour utiliser une recherche binaire ?
17. Quelle est la complexité de la recherche binaire, et pourquoi est-elle si rapide ?
18. Combien de comparaisons environ faut-il pour une recherche binaire sur un million d'éléments ?
19. Pourquoi le coût de tri initial doit-il être "amorti" avant qu'une recherche binaire ne devienne rentable par rapport à une recherche linéaire répétée ?
20. Dans quelle situation un algorithme théoriquement moins bon (`O(n²)`) peut-il rester un choix raisonnable en pratique ?

### Réponses au quiz

1. Comment le temps d'exécution (ou la mémoire) d'un algorithme croît en fonction de la taille de l'entrée, dans le pire des cas.
2. Parce que la notation s'intéresse à la tendance de croissance à grande échelle, où les facteurs constants deviennent négligeables face à un changement de catégorie de croissance.
3. `O(1)` — accès direct, indépendant de la taille de la liste.
4. `O(n)` — il faut potentiellement examiner chaque élément un par un.
5. `O(1)` en moyenne, car une table de hachage calcule directement l'emplacement probable de l'élément via son `hashCode`, sans parcourir toute la collection.
6. `O(1)` amorti.
7. `O(n)`, car tous les éléments existants doivent être décalés d'une position pour faire de la place au début.
8. Une structure où chaque élément (nœud) référence le suivant ; contrairement à une `List`, ses éléments ne sont pas stockés dans un bloc de mémoire contigu.
9. `O(1)` pour l'insertion en tête (il suffit de rebrancher un lien) ; `O(n)` pour l'accès par index (il faut suivre la chaîne).
10. Que le premier élément ajouté est le premier retiré (*first in, first out*).
11. Parce qu'elle est optimisée pour des ajouts/retraits efficaces aux deux extrémités, alors qu'une `List` doit décaler tous les éléments restants en `O(n)` pour retirer le premier.
12. `O(n²)`.
13. Diviser récursivement la liste en deux jusqu'à des éléments uniques, puis fusionner les sous-listes triées deux à deux en remontant.
14. `O(n log n)`, car le problème est divisé en `log n` niveaux, chacun coûtant `O(n)` pour fusionner, contre une comparaison exhaustive de chaque paire pour le tri à bulles.
15. Un algorithme de complexité `O(n log n)` (de la famille tri par fusion/tri rapide).
16. La liste doit être déjà triée.
17. `O(log n)`, car chaque comparaison élimine la moitié des candidats restants.
18. Environ 20 comparaisons (`log₂(1 000 000) ≈ 20`).
19. Parce que trier la liste au préalable coûte `O(n log n)` — ce coût initial doit être compensé par suffisamment de recherches ultérieures bénéficiant du `O(log n)` pour que l'investissement en vaille la peine.
20. Quand la taille des données est garantie petite et fixe, et que la simplicité/lisibilité du code prime sur un gain de performance négligeable en pratique.

## Résumé du Niveau 11

- La notation Big O compare la croissance du temps/mémoire d'un algorithme selon la taille de l'entrée, indépendamment du matériel et des constantes.
- `List` offre un accès `O(1)` mais une recherche `O(n)` ; `Set`/`Map` offrent une recherche `O(1)` en moyenne grâce au hachage ; une liste chaînée offre une insertion en tête `O(1)` au prix d'un accès par index `O(n)`.
- Le tri à bulles (`O(n²)`, simple) et le tri par fusion (`O(n log n)`, diviser pour régner) illustrent deux approches très différentes du même problème, avec un écart de performance qui devient significatif à grande échelle.
- La recherche binaire (`O(log n)`) surpasse largement la recherche linéaire (`O(n)`), mais exige une liste déjà triée — un compromis à évaluer selon le nombre de recherches prévues.
- Choisir un algorithme n'est pas qu'une question de complexité théorique : la taille réelle des données et la lisibilité du code entrent aussi en jeu dans un choix pragmatique.

\newpage

# NIVEAU 12 — PROJETS PRATIQUES

# CHAPITRE 28 — TROIS PROJETS COMPLETS ET LA SUITE

## 28.1 Pourquoi des projets complets maintenant

Chaque chapitre précédent a isolé une notion pour bien la comprendre. Un vrai programme, lui, **combine** ces notions : classes (12-14), collections (9) et generics (15), gestion d'erreurs (20), fichiers et JSON (21-22), et une architecture minimalement propre (25). Ce chapitre construit trois projets complets, en réutilisant explicitement ce qui a été appris, chapitre par chapitre, pour que le lien entre théorie et pratique soit visible.

## 28.2 Projet 1 — Gestionnaire de tâches en ligne de commande

**Objectif.** Un outil CLI qui ajoute, liste, marque comme terminées et supprime des tâches, persistées dans un fichier JSON entre deux exécutions.

**Notions mobilisées.** Classes et `fromJson`/`toJson` (12, 22), collections (9), fichiers asynchrones (21), gestion d'erreurs (20), arguments de ligne de commande (21.5), enums (17.1).

```dart
// bin/gestionnaire_taches.dart
import 'dart:convert';
import 'dart:io';

enum Statut { enCours, terminee }

class Tache {
  final int id;
  final String description;
  Statut statut;

  Tache({required this.id, required this.description, this.statut = Statut.enCours});

  factory Tache.fromJson(Map<String, dynamic> json) => Tache(
        id: json['id'] as int,
        description: json['description'] as String,
        statut: Statut.values.byName(json['statut'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'statut': statut.name,
      };

  @override
  String toString() {
    var coche = statut == Statut.terminee ? '[x]' : '[ ]';
    return '$coche #$id $description';
  }
}

class GestionnaireTaches {
  final File _fichier;
  List<Tache> _taches = [];

  GestionnaireTaches(String cheminFichier) : _fichier = File(cheminFichier);

  Future<void> charger() async {
    if (!await _fichier.exists()) {
      _taches = [];
      return;
    }
    try {
      var contenu = await _fichier.readAsString();
      var liste = jsonDecode(contenu) as List<dynamic>;
      _taches = liste.map((j) => Tache.fromJson(j as Map<String, dynamic>)).toList();
    } on FormatException {
      print('Fichier de tâches corrompu, redémarrage à vide.');
      _taches = [];
    }
  }

  Future<void> sauvegarder() async {
    var liste = _taches.map((t) => t.toJson()).toList();
    await _fichier.writeAsString(jsonEncode(liste));
  }

  void ajouter(String description) {
    int nouvelId = _taches.isEmpty ? 1 : _taches.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
    _taches.add(Tache(id: nouvelId, description: description));
  }

  void marquerTerminee(int id) {
    var tache = _taches.where((t) => t.id == id).firstOrNull;
    if (tache == null) {
      print('Tâche #$id introuvable');
      return;
    }
    tache.statut = Statut.terminee;
  }

  void supprimer(int id) => _taches.removeWhere((t) => t.id == id);

  void afficherTout() {
    if (_taches.isEmpty) {
      print('Aucune tâche.');
      return;
    }
    for (var t in _taches) {
      print(t);
    }
  }
}

Future<void> main(List<String> args) async {
  var gestionnaire = GestionnaireTaches('taches.json');
  await gestionnaire.charger();

  if (args.isEmpty) {
    print('Usage : ajouter <texte> | liste | terminer <id> | supprimer <id>');
    return;
  }

  switch (args[0]) {
    case 'ajouter':
      gestionnaire.ajouter(args.sublist(1).join(' '));
    case 'liste':
      gestionnaire.afficherTout();
    case 'terminer':
      gestionnaire.marquerTerminee(int.parse(args[1]));
    case 'supprimer':
      gestionnaire.supprimer(int.parse(args[1]));
    default:
      print('Commande inconnue : ${args[0]}');
  }

  await gestionnaire.sauvegarder();
}
```

```bash
dart run bin/gestionnaire_taches.dart ajouter "Réviser le cahier des charges CamRide"
dart run bin/gestionnaire_taches.dart liste
dart run bin/gestionnaire_taches.dart terminer 1
```

**Points d'attention pédagogiques.** `Statut.values.byName(...)` (rappel du Chapitre 17.1) reconstruit un enum depuis sa chaîne stockée en JSON. Le `switch` classique sur `args[0]` (rappel du Chapitre 6.2, syntaxe moderne Dart 3 sans `break` nécessaire pour chaque `case` terminé par une instruction simple) route la commande. La gestion de fichier corrompu (`on FormatException`, rappel du Chapitre 22.4) évite qu'une erreur de sauvegarde ne rende l'outil définitivement inutilisable.

## 28.3 Projet 2 — Mini bibliothèque avec recherche et statistiques

**Objectif.** Modéliser une petite bibliothèque de livres, avec ajout, recherche par critères, et statistiques — pour pratiquer POO plus poussée, generics, et les méthodes fonctionnelles sur collections.

**Notions mobilisées.** Héritage et classes abstraites (13), generics (15), extensions (16), records et patterns (17), méthodes fonctionnelles (9.4).

```dart
abstract class Media {
  final String titre;
  final int annee;
  Media(this.titre, this.annee);

  String get typeDescription;
}

class Livre extends Media {
  final String auteur;
  final int pages;
  Livre({required String titre, required int annee, required this.auteur, required this.pages})
      : super(titre, annee);

  @override
  String get typeDescription => 'Livre';
}

class Magazine extends Media {
  final int numero;
  Magazine({required String titre, required int annee, required this.numero}) : super(titre, annee);

  @override
  String get typeDescription => 'Magazine';
}

extension StatistiquesMedia on List<Media> {
  double get anneeMoyenne => isEmpty ? 0 : fold(0, (acc, m) => acc + m.annee) / length;

  List<Media> parAnneeDecroissante() {
    var copie = [...this];
    copie.sort((a, b) => b.annee.compareTo(a.annee));
    return copie;
  }
}

class Bibliotheque {
  final List<Media> _collection = [];

  void ajouter(Media media) => _collection.add(media);

  List<Media> rechercher({String? titre, int? anneeMin}) {
    return _collection.where((m) {
      var correspondTitre = titre == null || m.titre.toLowerCase().contains(titre.toLowerCase());
      var correspondAnnee = anneeMin == null || m.annee >= anneeMin;
      return correspondTitre && correspondAnnee;
    }).toList();
  }

  (int livres, int magazines) compterParType() {
    int livres = _collection.whereType<Livre>().length;
    int magazines = _collection.whereType<Magazine>().length;
    return (livres, magazines);
  }
}

void main() {
  var biblio = Bibliotheque();
  biblio.ajouter(Livre(titre: 'Dart en pratique', annee: 2023, auteur: 'A. Kamga', pages: 320));
  biblio.ajouter(Livre(titre: 'Flutter avancé', annee: 2025, auteur: 'B. Nkeng', pages: 410));
  biblio.ajouter(Magazine(titre: 'Tech Cameroun', annee: 2026, numero: 12));

  var resultats = biblio.rechercher(titre: 'dart');
  for (var m in resultats) {
    print('${m.typeDescription} : ${m.titre} (${m.annee})');
  }

  var (nbLivres, nbMagazines) = biblio.compterParType();
  print('Livres : $nbLivres, Magazines : $nbMagazines');

  print('Année moyenne : ${biblio._collection.anneeMoyenne.toStringAsFixed(1)}');
}
```

**Points d'attention pédagogiques.** `Media` en classe abstraite (13.5) impose `typeDescription` à toute sous-classe sans dupliquer `titre`/`annee`. L'extension `StatistiquesMedia` (16) ajoute des capacités calculées à `List<Media>` sans créer de sous-classe de `List`. `whereType<Livre>()` filtre par type réel à l'exécution (lié au dispatch dynamique du Chapitre 13.6). Le record `(int livres, int magazines)` (17.3) retourne deux valeurs sans classe dédiée pour un usage aussi ponctuel.

## 28.4 Projet 3 — Simulateur de file d'attente (asynchrone)

**Objectif.** Simuler l'arrivée et le traitement asynchrone de "clients" dans une file, pour pratiquer `Future`, `Stream`, et la gestion d'erreurs en contexte asynchrone — un modèle conceptuellement proche d'un système de traitement de commandes comme celui qu'on retrouve dans une app de livraison.

**Notions mobilisées.** `Future`/`async`/`await` (18), `Stream` (19), exceptions (20), classes (12).

```dart
import 'dart:async';
import 'dart:math';

class Client {
  final int id;
  Client(this.id);
}

class ExceptionTraitement implements Exception {
  final String message;
  ExceptionTraitement(this.message);
  @override
  String toString() => 'ExceptionTraitement: $message';
}

Stream<Client> genererArrivees(int nombre) async* {
  var alea = Random();
  for (int i = 1; i <= nombre; i++) {
    await Future.delayed(Duration(milliseconds: 300 + alea.nextInt(400)));
    yield Client(i);
  }
}

Future<String> traiterClient(Client client) async {
  await Future.delayed(Duration(milliseconds: 200));
  if (client.id % 7 == 0) {
    throw ExceptionTraitement('Échec du traitement pour le client #${client.id}');
  }
  return 'Client #${client.id} traité avec succès';
}

Future<void> main() async {
  int succes = 0;
  int echecs = 0;

  await for (var client in genererArrivees(10)) {
    try {
      var resultat = await traiterClient(client);
      print(resultat);
      succes++;
    } on ExceptionTraitement catch (e) {
      print('Erreur : $e');
      echecs++;
    }
  }

  print('--- Bilan : $succes succès, $echecs échecs ---');
}
```

**Points d'attention pédagogiques.** `genererArrivees` (19.2) simule un flux d'événements arrivant à intervalles irréguliers, comme le ferait un vrai flux de commandes en temps réel. `await for` (19.2) consomme ce flux séquentiellement, en attendant chaque traitement asynchrone (`traiterClient`, 18.3) avant de passer au client suivant. L'exception personnalisée `ExceptionTraitement` (20.3) est interceptée **à l'intérieur** de la boucle, ce qui permet au traitement de **continuer** avec le client suivant plutôt que d'arrêter tout le programme au premier échec — une nuance importante par rapport à un `try`/`catch` unique englobant toute la boucle, qui se serait arrêté au premier échec rencontré.

## 28.5 Où aller après ce manuel

Ce manuel s'est volontairement arrêté à la frontière de Flutter (rappel du Chapitre 1.1) : tout ce qui a été pratiqué — classes, generics, async/await, gestion d'erreurs, JSON, architecture — est directement réutilisable dès le premier jour avec Flutter, puisque **Flutter est écrit en Dart et s'appuie sur exactement ces mêmes fondations**.

**Pistes concrètes pour la suite :**

- **Flutter** : les widgets, `StatefulWidget`/`StatelessWidget`, la gestion d'état (`Provider`, `Riverpod`, `Bloc`) s'appuient directement sur les classes, l'héritage, et les `Stream` déjà pratiqués ici.
- **Backend Dart** : `package:shelf` ou `Dart Frog` pour construire une API REST — les notions de JSON (22), d'async (18), et d'architecture (25) s'y appliquent directement.
- **Approfondir les tests** : `mockito`/`mocktail` (aperçu au Chapitre 24.7), tests d'intégration, couverture de code.
- **Isolates** : pour du vrai parallélisme (calcul intensif sur plusieurs cœurs CPU), un sujet volontairement laissé de côté ici car il dépasse le cadre d'un manuel d'initiation — l'event loop mono-thread (18.4) explique pourquoi les isolates existent comme mécanisme séparé pour ce besoin précis.
- **Pratiquer** : reprendre les trois projets de ce chapitre et les enrichir (persistance en base de données réelle, interface graphique Flutter par-dessus la logique déjà écrite, tests unitaires complets avec `package:test`).

---

## Exercices — Chapitre 28

### À toi de jouer

**Intermédiaire.** Ajoute au Projet 1 (gestionnaire de tâches) une commande `stats` qui affiche le nombre de tâches en cours vs terminées.

**Intermédiaire.** Ajoute au Projet 2 (bibliothèque) une méthode `Livre? livreLePlusLong()` qui retourne le livre avec le plus de pages, `null` si la bibliothèque est vide.

**Difficile.** Modifie le Projet 3 (file d'attente) pour que `traiterClient` utilise `Future.wait` afin de traiter deux clients **en parallèle** à chaque itération, plutôt qu'un par un séquentiellement (indice : consomme le stream par paires).

### Correction

**Intermédiaire 1.**
```dart
void afficherStats() {
  int enCours = _taches.where((t) => t.statut == Statut.enCours).length;
  int terminees = _taches.where((t) => t.statut == Statut.terminee).length;
  print('En cours : $enCours, Terminées : $terminees');
}
// Dans le switch de main() :
// case 'stats':
//   gestionnaire.afficherStats();
```

**Intermédiaire 2.**
```dart
Livre? livreLePlusLong() {
  var livres = _collection.whereType<Livre>();
  if (livres.isEmpty) return null;
  return livres.reduce((a, b) => a.pages > b.pages ? a : b);
}
```

**Difficile.**
```dart
Future<void> main() async {
  var clients = await genererArrivees(10).toList();
  for (int i = 0; i < clients.length; i += 2) {
    var lot = clients.skip(i).take(2);
    var resultats = await Future.wait(lot.map((c) => traiterClient(c).catchError((e) => 'Erreur : $e')));
    resultats.forEach(print);
  }
}
```

---

## Quiz final — Niveau 12 (Chapitre 28) — 20 questions

1. Dans le Projet 1, à quoi sert `Statut.values.byName(...)` ?
2. Pourquoi `GestionnaireTaches.charger()` capture-t-elle spécifiquement une `FormatException` ?
3. Pourquoi utiliser un `switch` classique moderne (sans `break` répété) plutôt qu'une série de `if`/`else if` pour router les commandes du Projet 1 ?
4. Dans le Projet 2, pourquoi `Media` est-elle une classe abstraite plutôt qu'une classe normale ?
5. Que permet l'extension `StatistiquesMedia` que l'héritage n'aurait pas permis aussi simplement ?
6. Que fait `whereType<Livre>()` dans le Projet 2 ?
7. Pourquoi le record `(int livres, int magazines)` est-il approprié ici plutôt qu'une classe dédiée ?
8. Dans le Projet 3, pourquoi `genererArrivees` est-elle une fonction `async*` plutôt qu'une simple `List<Client>` générée d'un coup ?
9. Que simule le délai aléatoire dans `genererArrivees` ?
10. Pourquoi le `try`/`catch` du Projet 3 est-il placé **à l'intérieur** de la boucle `await for`, plutôt qu'autour de toute la boucle ?
11. Que se serait-il passé si le `try`/`catch` avait englobé toute la boucle au lieu d'être à l'intérieur ?
12. Pourquoi Flutter est-il directement accessible après ce manuel, sans tout réapprendre depuis zéro ?
13. Quel package a été mentionné pour construire une API REST backend en Dart pur ?
14. Pourquoi les isolates sont-ils mentionnés comme sujet "laissé de côté", plutôt qu'enseignés en détail dans ce manuel ?
15. Quel principe du Chapitre 25 (architecture) est illustré par la séparation entre `Tache` (donnée) et `GestionnaireTaches` (logique) dans le Projet 1 ?
16. Quel chapitre a introduit la syntaxe `factory Tache.fromJson(...)` utilisée dans le Projet 1 ?
17. Pourquoi `Bibliotheque._collection` est-il un champ privé (préfixé `_`) ?
18. Que retourne `rechercher()` dans le Projet 2 si aucun `Media` ne correspond aux critères ?
19. Dans la correction difficile du Projet 3, à quoi sert `.catchError(...)` ajouté à chaque `Future` avant `Future.wait` ?
20. En une phrase, que recommande ce manuel comme prochaine étape concrète après l'avoir terminé ?

### Réponses au quiz

1. Reconstruire une valeur d'`enum` à partir de son nom stocké sous forme de `String` dans le JSON.
2. Parce qu'un fichier JSON corrompu ou mal formé lève ce type d'exception spécifique lors du `jsonDecode`, permettant de redémarrer proprement à vide plutôt que de planter.
3. Pour la lisibilité et l'exhaustivité : chaque commande est un cas clair et isolé, plus facile à parcourir et à étendre qu'une chaîne de conditions `if`/`else if`.
4. Parce qu'elle représente un concept incomplet par elle-même (quel serait le "type" d'un média générique ?), et impose `typeDescription` comme contrat à toute sous-classe concrète.
5. Ajouter des capacités calculées à `List<Media>` (un type qu'on ne contrôle pas) sans devoir créer et utiliser une sous-classe dédiée de `List` partout dans le code.
6. Elle filtre la collection pour ne garder que les éléments dont le type réel à l'exécution est `Livre`, en excluant les autres sous-classes de `Media`.
7. Parce que c'est un regroupement ponctuel de deux valeurs liées, sans besoin de réutilisation ailleurs dans le programme — une classe dédiée serait une lourdeur inutile.
8. Parce qu'elle simule des arrivées **échelonnées dans le temps**, pas une liste déjà entièrement disponible ; un `Stream` reflète cette nature progressive et asynchrone.
9. L'arrivée irrégulière et imprévisible de clients dans un vrai système, comme des commandes reçues à des intervalles variables.
10. Pour que le traitement puisse **continuer** avec le client suivant après un échec, plutôt que d'interrompre tout le programme au premier échec rencontré.
11. La première exception levée aurait terminé la boucle entière (et le programme, sans gestion plus haut), empêchant le traitement de tous les clients suivants.
12. Parce que Flutter est écrit en Dart et repose sur les mêmes fondations (classes, async/await, Stream...) déjà pratiquées tout au long de ce manuel.
13. `package:shelf` (ou Dart Frog, mentionné en alternative).
14. Parce qu'ils concernent le vrai parallélisme multi-cœurs, un sujet avancé qui dépasse le cadre d'un manuel d'initiation, bien que l'event loop mono-thread explique pourquoi ce mécanisme séparé existe.
15. Le principe de responsabilité unique (le "S" de SOLID) : la donnée et la logique de gestion sont séparées en deux classes distinctes.
16. Le Chapitre 22 (JSON), avec le patron `fromJson`/`toJson`.
17. Pour encapsuler l'état interne de la bibliothèque et forcer toute interaction à passer par les méthodes publiques (`ajouter`, `rechercher`...), plutôt que de permettre une modification directe et non contrôlée depuis l'extérieur.
18. Une liste vide (`[]`), pas `null` — `where(...).toList()` retourne toujours une liste, potentiellement vide.
19. Il capture toute exception levée par `traiterClient` pour cette `Future` individuelle, évitant qu'un seul échec dans le lot ne fasse échouer `Future.wait` pour tout le groupe.
20. Continuer vers Flutter (ou un backend Dart), en réutilisant directement les fondations déjà acquises, plutôt que de tout réapprendre depuis zéro.

## Résumé du Niveau 12

- Les trois projets de ce chapitre combinent délibérément des notions de plusieurs niveaux précédents : POO et JSON (Projet 1), héritage/generics/extensions/records (Projet 2), asynchrone et gestion d'erreurs (Projet 3).
- Un programme réel n'utilise (presque) jamais une seule notion isolée — la valeur de ce manuel se révèle pleinement quand ces briques sont combinées avec discernement, comme dans ces trois exemples.
- Flutter, un backend Dart (`shelf`, Dart Frog), et l'approfondissement des tests sont les suites naturelles, toutes bâties sur exactement les fondations pratiquées ici.
- Les isolates (vrai parallélisme) restent volontairement hors du cadre de ce manuel d'initiation, mais leur existence découle logiquement de la nature mono-thread de l'event loop étudiée au Chapitre 18.

---

\newpage

# CONCLUSION GÉNÉRALE DU MANUEL

Ce manuel a couvert, en douze niveaux et vingt-huit chapitres, l'ensemble des fondations de Dart 3.13 : de l'installation du SDK et du fonctionnement JIT/AOT (Niveau 0), en passant par les fondamentaux (variables, opérateurs, conditions, boucles — Niveau 1), la programmation structurée (fonctions, collections, strings, null safety — Niveau 2), la programmation orientée objet complète (classes, héritage, mixins, class modifiers — Niveau 3), les fonctionnalités modernes de Dart 3 (generics, extensions, records, patterns, sealed classes — Niveau 4), la programmation asynchrone (Future, async/await, Stream — Niveau 5), la gestion des erreurs (Niveau 6), les fichiers et JSON (Niveau 7), l'écosystème de packages (Niveau 8), les tests automatisés (Niveau 9), l'architecture et le débogage (Niveau 10), les algorithmes et structures de données (Niveau 11), jusqu'à trois projets pratiques complets qui relient tout cela (Niveau 12).

Chaque notion a été présentée avec le même souci : comprendre **le problème** qu'elle résout avant sa syntaxe, voir **ce qui se passe sous le capot** quand c'est pertinent pour raisonner correctement (mémoire, event loop, dispatch dynamique, complexité), et **pratiquer** activement à travers des exercices corrigés séparément, avec un quiz noté sur 20 à chaque fin de niveau pour consolider les acquis.

La suite naturelle est la pratique : reprendre les projets du Chapitre 28, les enrichir, en construire de nouveaux — et, quand le moment sera venu, franchir le pont vers Flutter en sachant que les fondations acquises ici (classes, async/await, gestion d'état via Stream, architecture propre) seront directement réutilisables dès la première ligne de widget écrite.

**Bon courage pour la suite, HackSam — et bonne continuation avec CamRide et tes futurs projets.**
