# APPRENDRE DART DE ZÉRO À UN NIVEAU SOLIDE

> Cours complet et progressif pour maîtriser le langage Dart  
> Auteur : DartLab  
> Version : 1.0

---

## TABLE DES MATIÈRES

### NIVEAU 0 — Environnement et fonctionnement
1. [Introduction à Dart](#chapitre-1---introduction-à-dart)
2. [Installation et configuration](#chapitre-2---installation-et-configuration)
3. [Premier programme](#chapitre-3---premier-programme)

### NIVEAU 1 — Fondamentaux
4. [Variables et types](#chapitre-4---variables-et-types)
5. [Opérateurs](#chapitre-5---opérateurs)
6. [Conditions](#chapitre-6---conditions)
7. [Boucles](#chapitre-7---boucles)

### NIVEAU 2 — Programmation structurée
8. [Fonctions](#chapitre-8---fonctions)
9. [Collections](#chapitre-9---collections)
10. [Strings](#chapitre-10---strings)
11. [Null Safety](#chapitre-11---null-safety)

### NIVEAU 3 — Programmation orientée objet
12. [Classes et objets](#chapitre-12---classes-et-objets)
13. [Héritage et polymorphisme](#chapitre-13---héritage-et-polymorphisme)
14. [Interfaces et mixins](#chapitre-14---interfaces-et-mixins)

### NIVEAU 4 — Fonctionnalités modernes de Dart
15. [Generics](#chapitre-15---generics)
16. [Extensions](#chapitre-16---extensions)
17. [Enums, Records et Patterns](#chapitre-17---enums-records-et-patterns)

### NIVEAU 5 — Programmation asynchrone
18. [Future et async/await](#chapitre-18---future-et-asyncawait)
19. [Stream](#chapitre-19---stream)

### NIVEAU 6 — Gestion des erreurs
20. [Exceptions et gestion d'erreurs](#chapitre-20---exceptions-et-gestion-derreurs)

### NIVEAU 7 — Fichiers et système
21. [Fichiers et système de fichiers](#chapitre-21---fichiers-et-système-de-fichiers)
22. [JSON et sérialisation](#chapitre-22---json-et-sérialisation)

### NIVEAU 8 — Packages et dépendances
23. [Packages et pub](#chapitre-23---packages-et-pub)

### NIVEAU 9 — Tests
24. [Tests unitaires](#chapitre-24---tests-unitaires)

### NIVEAU 10 — Architecture et bonnes pratiques
25. [Bonnes pratiques et architecture](#chapitre-25---bonnes-pratiques-et-architecture)
26. [Debugging](#chapitre-26---debugging)

### NIVEAU 11 — Algorithmes et structures de données
27. [Algorithmes et structures de données](#chapitre-27---algorithmes-et-structures-de-données)

### NIVEAU 12 — Projets pratiques
28. [Projets pratiques](#chapitre-28---projets-pratiques)

---

## ANNEXES

- [Réponses des exercices](#annexe-a---réponses-des-exercices)
- [Solutions des quiz](#annexe-b---solutions-des-quiz)
- [Glossaire](#annexe-c---glossaire)
- [Ressources](#annexe-d---ressources)

---


# CHAPITRE 1 — INTRODUCTION À DART

## 1.1 Qu'est-ce que Dart ?

### Le problème que Dart cherche à résoudre

Dans les années 2010, Google faisait face à un problème : développer des applications web rapides et maintenables était difficile. JavaScript, bien qu'omniprésent, présentait plusieurs limitations :

- **Performance** : JavaScript peut être lent sur certaines opérations
- **Typage faible** : les erreurs de type ne sont détectées qu'à l'exécution
- **Maintenabilité** : les grosses bases de code deviennent difficiles à gérer
- **Outils** : l'autocomplétion et la refactorisation sont limitées

### La solution Dart

Dart est un langage de programmation développé par Google, annoncé en 2011. C'est un langage :

- **Orienté objet** : tout est objet (même les nombres)
- **Typé statiquement** : les types sont vérifiés à la compilation
- **Compilable** : peut être compilé en code natif ou en JavaScript
- **Moderne** : syntaxe claire et fonctionnalités récentes

### À quoi sert Dart aujourd'hui ?

Dart est principalement connu pour **Flutter**, le framework UI de Google qui permet de créer des applications :

- Mobile (iOS, Android)
- Web
- Desktop (Windows, macOS, Linux)

Mais Dart peut aussi être utilisé seul pour :

- Scripts côté serveur
- Outils en ligne de commande (CLI)
- Applications backend
- Automatisation

### Différence entre Dart et Flutter

```
Dart     = Le langage de programmation
Flutter  = Le framework pour créer des interfaces utilisateur
```

Flutter utilise Dart comme langage, mais Dart existe indépendamment de Flutter.

---

## 1.2 Pourquoi apprendre Dart ?

1. **Pour Flutter** : si tu veux développer des applications multiplateformes
2. **Pour le web** : Dart peut être compilé en JavaScript optimisé
3. **Pour le backend** : avec des frameworks comme Shelf ou Angel
4. **Pour les scripts** : Dart est excellent pour automatiser des tâches
5. **Pour la pédagogie** : Dart est un langage clair pour apprendre la POO

---

## 1.3 Architecture de Dart

### SOUS LE CAPOT : Comment Dart fonctionne-t-il ?

Dart utilise deux modes de compilation :

#### JIT (Just-In-Time)

- Compilation **pendant l'exécution**
- Utilisé en **développement**
- Permet le **hot reload** (rechargement à chaud)
- Plus lent à l'exécution mais plus flexible

```
Code source → Compilateur JIT → Code machine → Exécution
                    ↑
              Pendant l'exécution
```

#### AOT (Ahead-Of-Time)

- Compilation **avant l'exécution**
- Utilisé en **production**
- Crée un exécutable natif
- Plus rapide à l'exécution

```
Code source → Compilateur AOT → Exécutable natif → Distribution
     ↓
  Avant l'exécution
```

### Que se passe-t-il quand tu exécutes `dart run main.dart` ?

1. Le Dart SDK lit ton fichier `main.dart`
2. Le compilateur JIT traduit le code en code machine
3. La Dart VM (Virtual Machine) exécute le code
4. Le résultat s'affiche dans le terminal

### Que se passe-t-il quand tu exécutes `dart compile exe main.dart` ?

1. Le compilateur AOT analyse tout le code
2. Il optimise le code pour la performance
3. Il génère un exécutable natif (.exe sur Windows, binaire sur Linux/Mac)
4. Tu obtiens un fichier autonome qui peut être distribué

---

## EXERCICES DU CHAPITRE 1

### Exercice 1.1 — Compréhension

**Question** : Quelle est la différence principale entre JIT et AOT ?

<details>
<summary>Voir la réponse</summary>

**Réponse** : 
- JIT (Just-In-Time) compile pendant l'exécution, idéal pour le développement
- AOT (Ahead-Of-Time) compile avant l'exécution, idéal pour la production
</details>

### Exercice 1.2 — Réflexion

**Question** : Pourquoi Dart utilise-t-il les deux modes de compilation ?

<details>
<summary>Voir la réponse</summary>

**Réponse** : 
Le JIT permet un développement rapide avec hot reload, tandis que l'AOT produit des exécutables optimisés pour la distribution finale.
</details>

---

## QUIZ DU CHAPITRE 1

**Q1** : Dart a été créé par quelle entreprise ?
- [ ] Microsoft
- [ ] Google
- [ ] Apple
- [ ] Amazon

**Q2** : Quel mode de compilation est utilisé pour le hot reload ?
- [ ] AOT
- [ ] JIT
- [ ] Les deux
- [ ] Aucun

**Q3** : Vrai ou Faux : Flutter et Dart sont la même chose.
- [ ] Vrai
- [ ] Faux

<details>
<summary>Voir les réponses du quiz</summary>

**Réponses** :
- Q1 : Google
- Q2 : JIT
- Q3 : Faux (Flutter est un framework qui utilise Dart)
</details>

---


# CHAPITRE 2 — INSTALLATION ET CONFIGURATION

## 2.1 Installer le Dart SDK

### Sur Linux

```bash
# Méthode recommandée : utiliser apt
sudo apt-get update
sudo apt-get install apt-transport-https
wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg
echo 'deb [signed-by=/usr/share/keyrings/dart.gpg arch=amd64] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main' | sudo tee /etc/apt/sources.list.d/dart_stable.list
sudo apt-get update
sudo apt-get install dart
```

### Vérifier l'installation

```bash
dart --version
```

Tu devrais voir quelque chose comme :
```
Dart SDK version: 3.x.x
```

---

## 2.2 Les commandes essentielles

### `dart --version`

**Ce qu'elle fait** : Affiche la version du Dart SDK installée.

**Quand l'utiliser** : Pour vérifier que Dart est correctement installé.

### `dart --help`

**Ce qu'elle fait** : Affiche toutes les commandes disponibles.

**Exemple de sortie** :
```
Dart SDK version: 3.x.x

Usage: dart <command|dart-file> [arguments]

Global options:
-h, --help                 Print this usage information.
-v, --verbose              Show additional command output.

Available commands:
  analyze    Analyze Dart code in a directory.
  compile    Compile Dart to various formats.
  create     Create a new Dart project.
  fix        Apply automated fixes to Dart source code.
  format     Idiomatically format Dart source code.
  pub        Work with packages.
  run        Run a Dart program.
  test       Run tests for a project.
```

### `dart run <fichier>`

**Ce qu'elle fait** : Exécute un fichier Dart.

**Pourquoi elle existe** : C'est la commande principale pour lancer ton code.

**Exemple** :
```bash
dart run main.dart
```

**Résultat attendu** : Le programme s'exécute et affiche sa sortie dans le terminal.

**Erreurs fréquentes** :
- Oublier l'extension `.dart`
- Être dans le mauvais dossier
- Avoir des erreurs de compilation

### `dart create <nom_projet>`

**Ce qu'elle fait** : Crée un nouveau projet Dart avec une structure standard.

**Exemple** :
```bash
dart create mon_projet
cd mon_projet
dart run
```

**Structure créée** :
```
mon_projet/
├── bin/
│   └── mon_projet.dart
├── lib/
│   └── mon_projet.dart
├── test/
│   └── mon_projet_test.dart
├── analysis_options.yaml
├── CHANGELOG.md
├── pubspec.yaml
└── README.md
```

### `dart analyze`

**Ce qu'elle fait** : Analyse statique du code pour détecter erreurs et warnings.

**Pourquoi elle existe** : Trouver les problèmes avant l'exécution.

**Exemple** :
```bash
dart analyze
```

**Sortie possible** :
```
Analyzing mon_projet...

  error • main.dart:5:7 • Undefined name 'x'. Try correcting the name.

1 error found.
```

### `dart format <fichier>`

**Ce qu'elle fait** : Formate automatiquement le code selon les standards Dart.

**Pourquoi elle existe** : Garder un code propre et cohérent.

**Exemple** :
```bash
dart format main.dart
```

### `dart compile exe <fichier>`

**Ce qu'elle fait** : Compile en exécutable natif.

**Exemple** :
```bash
dart compile exe main.dart -o mon_app
./mon_app
```

### `dart pub get`

**Ce qu'elle fait** : Installe les dépendances du projet.

**Quand l'utiliser** : Après avoir créé un projet ou ajouté une dépendance.

### `dart pub add <package>`

**Ce qu'elle fait** : Ajoute une dépendance au projet.

**Exemple** :
```bash
dart pub add http
```

### `dart pub remove <package>`

**Ce qu'elle fait** : Supprime une dépendance.

### `dart pub outdated`

**Ce qu'elle fait** : Montre les dépendances obsolètes.

---

## 2.3 Configurer VS Code

### Extensions recommandées

1. **Dart** (par Dart Code) — Obligatoire
2. **Flutter** (optionnel si tu fais du Flutter)

### Configuration utile

Dans `settings.json` :
```json
{
  "dart.lineLength": 80,
  "editor.formatOnSave": true,
  "dart.checkForSdkUpdates": true
}
```

---

## EXERCICES DU CHAPITRE 2

### Exercice 2.1 — Installation

**Objectif** : Installer Dart et vérifier qu'il fonctionne.

**Étapes** :
1. Installe Dart SDK
2. Ouvre un terminal
3. Tape `dart --version`
4. Prends une capture d'écran du résultat

### Exercice 2.2 — Premier projet

**Objectif** : Créer et exécuter un projet.

**Étapes** :
```bash
dart create hello_dart
cd hello_dart
dart run
```

**Question** : Qu'affiche le programme par défaut ?

<details>
<summary>Voir la réponse</summary>

Le programme affiche généralement :
```
Hello world!
```
</details>

### Exercice 2.3 — Analyse de code

**Objectif** : Comprendre l'analyseur statique.

**Étapes** :
1. Crée un fichier `test.dart` avec du code erroné :
```dart
void main() {
  print(x);
}
```
2. Exécute `dart analyze test.dart`
3. Lis l'erreur

**Question** : Quel type d'erreur l'analyseur détecte-t-il ?

<details>
<summary>Voir la réponse</summary>

L'analyseur détecte que `x` n'est pas défini (undefined name).
</details>

---

## QUIZ DU CHAPITRE 2

**Q1** : Quelle commande crée un nouveau projet ?
- [ ] `dart new`
- [ ] `dart create`
- [ ] `dart init`
- [ ] `dart make`

**Q2** : Quelle commande formate le code ?
- [ ] `dart style`
- [ ] `dart format`
- [ ] `dart clean`
- [ ] `dart beautify`

**Q3** : Vrai ou Faux : `dart analyze` exécute le programme.
- [ ] Vrai
- [ ] Faux

**Q4** : Quelle commande installe les dépendances ?
- [ ] `dart install`
- [ ] `dart pub get`
- [ ] `dart download`
- [ ] `dart fetch`

<details>
<summary>Voir les réponses</summary>

**Réponses** :
- Q1 : `dart create`
- Q2 : `dart format`
- Q3 : Faux (il analyse seulement)
- Q4 : `dart pub get`
</details>

---


# CHAPITRE 3 — PREMIER PROGRAMME

## 3.1 Structure d'un programme Dart

Un programme Dart minimal :

```dart
void main() {
  print('Bonjour Dart !');
}
```

### Explication ligne par ligne

**Ligne 1** : `void main()`
- `void` signifie que la fonction ne retourne rien
- `main` est le point d'entrée obligatoire de tout programme Dart
- Les parenthèses `()` contiennent les paramètres (vides ici)

**Ligne 2** : `{`
- Ouvre le bloc de code de la fonction

**Ligne 3** : `print('Bonjour Dart !');`
- `print()` affiche du texte dans la console
- Le texte doit être entre guillemets
- Le point-virgule `;` termine l'instruction

**Ligne 4** : `}`
- Ferme le bloc de code

---

## 3.2 Exécuter ton programme

### Depuis le terminal

```bash
dart run main.dart
```

Résultat :
```
Bonjour Dart !
```

### Depuis VS Code

1. Ouvre `main.dart`
2. Appuie sur `F5` ou clique sur "Run"
3. La sortie apparaît dans le terminal intégré

---

## 3.3 Compiler en exécutable

```bash
dart compile exe main.dart -o mon_app
./mon_app
```

**Différence avec `dart run`** :
- `dart run` : interprète le code à chaque fois
- `dart compile exe` : crée un fichier autonome

---

## 3.4 Les commentaires

```dart
// Commentaire sur une ligne

/*
  Commentaire
  sur plusieurs
  lignes
*/

/// Documentation pour une fonction
/// (apparaît dans la documentation générée)
void maFonction() {}
```

---

## EXERCICES DU CHAPITRE 3

### Exercice 3.1 — Hello World

**Objectif** : Créer et exécuter ton premier programme.

**Consigne** : 
1. Crée un fichier `hello.dart`
2. Écris un programme qui affiche "Hello, [ton prénom] !"
3. Exécute-le

### Exercice 3.2 — Multiplier les prints

**Objectif** : Comprendre l'exécution séquentielle.

**Consigne** : Affiche ceci :
```
Ligne 1
Ligne 2
Ligne 3
```

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  print('Ligne 1');
  print('Ligne 2');
  print('Ligne 3');
}
```
</details>

### Exercice 3.3 — Art ASCII

**Objectif** : S'amuser avec print.

**Consigne** : Dessine un carré avec des caractères :
```
****
*  *
*  *
****
```

---

# CHAPITRE 4 — VARIABLES ET TYPES

## 4.1 Le problème que les variables résolvent

En programmation, tu as besoin de stocker des données pour les utiliser plus tard. Une **variable** est comme une boîte avec une étiquette.

```
+-----------+
|  "age"    |  ← nom de la variable
+-----------+
|    25     |  ← valeur stockée
+-----------+
```

---

## 4.2 Déclarer une variable

### Avec `var` (inférence de type)

```dart
var age = 25;
var nom = 'Alice';
```

Dart devine automatiquement le type :
- `age` est un `int`
- `nom` est un `String`

### Avec annotation de type explicite

```dart
int age = 25;
String nom = 'Alice';
double prix = 19.99;
bool estActif = true;
```

**Quand utiliser l'annotation explicite ?**
- Quand le type n'est pas évident
- Pour documenter le code
- Quand tu veux forcer un type spécifique

---

## 4.3 Les types fondamentaux

### `int` — Nombres entiers

```dart
int age = 25;
int negatif = -10;
int zero = 0;
```

### `double` — Nombres décimaux

```dart
double prix = 19.99;
double pi = 3.14159;
double scientifique = 1.5e3; // 1500.0
```

### `num` — Nombre (int OU double)

```dart
num a = 10;      // int
num b = 3.14;    // double
num c = a + b;   // double
```

### `String` — Chaîne de caractères

```dart
String prenom = 'Alice';
String nom = "Dupont";  // guillemets doubles aussi OK
String multiline = '''
Ligne 1
Ligne 2
''';
```

### `bool` — Booléen

```dart
bool estVrai = true;
bool estFaux = false;
```

### `dynamic` — Type dynamique

```dart
dynamic variable = 10;
variable = 'maintenant une string';  // OK mais déconseillé
```

**Attention** : Évite `dynamic` sauf cas particulier. Tu perds la sécurité du typage.

---

## 4.4 `final` et `const`

### `final` — Constante runtime

```dart
final now = DateTime.now();  // Valeur fixée à l'exécution
// now = DateTime.now();     // ERREUR : ne peut pas être réassigné
```

### `const` — Constante compile-time

```dart
const pi = 3.14159;  // Valeur connue à la compilation
const deuxPi = 2 * pi;
```

**Différence clé** :
- `final` : valeur déterminée à l'exécution
- `const` : valeur déterminée à la compilation (plus strict)

---

## 4.5 Null Safety

### Le problème avec null

Dans beaucoup de langages, accéder à une propriété null plante :
```
NullPointerException (Java)
TypeError: Cannot read property of null (JavaScript)
```

### La solution Dart : Null Safety

Par défaut, les variables **ne peuvent pas** être null :

```dart
int age = 25;
age = null;  // ERREUR de compilation !
```

### Rendre une variable nullable

Ajoute `?` après le type :

```dart
int? ageNullable = 25;
ageNullable = null;  // OK
```

### Opérateurs null-safe

```dart
int? age;

// ?? : valeur par défaut si null
int ageOuZero = age ?? 0;

// ?. : accès conditionnel
String? nom;
int? longueur = nom?.length;  // null si nom est null

// ! : affirmer non-null (dangeroux !)
int longueurSure = nom!.length;  // Plante si nom est null
```

---

## 4.6 Conversions de types

### String → int

```dart
String texte = '42';
int nombre = int.parse(texte);  // 42

String invalide = 'abc';
// int erreur = int.parse(invalide);  // Exception !

int? safe = int.tryParse(invalide);  // null au lieu de planter
```

### String → double

```dart
String texte = '3.14';
double nombre = double.parse(texte);
```

### int → String

```dart
int nombre = 42;
String texte = nombre.toString();  // '42'
```

### int → double

```dart
int entier = 5;
double decimal = entier.toDouble();  // 5.0
```

### double → int

```dart
double decimal = 3.7;
int tronque = decimal.toInt();  // 3 (tronque, n'arrondit pas)
```

---

## SOUS LE CAPOT : Mémoire et types

Quand tu écris :
```dart
int age = 25;
```

Voici ce qui se passe :

1. Dart réserve un espace mémoire pour stocker `25`
2. L'étiquette `age` pointe vers cet espace
3. Le type `int` indique comment interpréter les bits

Pour les objets (String, etc.) :
```dart
String nom = 'Alice';
```

1. L'objet `'Alice'` est créé sur le **heap** (mémoire dynamique)
2. La variable `nom` contient une **référence** vers cet objet
3. Plusieurs variables peuvent référencer le même objet

---

## EXERCICES DU CHAPITRE 4

### Exercice 4.1 — Déclarations

**Objectif** : Pratiquer les déclarations.

**Consigne** : Déclare :
1. Une variable `age` valant 30
2. Une variable `taille` valant 1.75
3. Une variable `nom` valant "Bob"
4. Une variable `estEtudiant` valant false

### Exercice 4.2 — Calculs

**Objectif** : Utiliser des variables numériques.

**Consigne** : Calcule l'aire d'un rectangle de largeur 5 et hauteur 3.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  double largeur = 5;
  double hauteur = 3;
  double aire = largeur * hauteur;
  print('Aire : $aire');
}
```
</details>

### Exercice 4.3 — Conversions

**Objectif** : Maîtriser les conversions.

**Consigne** : 
1. Parse la string `'123'` en int
2. Ajoute 7
3. Convertis le résultat en String
4. Affiche le résultat

### Exercice 4.4 — Null Safety

**Objectif** : Comprendre nullable.

**Consigne** : Que fait ce code ?
```dart
int? valeur;
print(valeur ?? 0);
```

<details>
<summary>Voir la réponse</summary>

Affiche `0` car `valeur` est null, donc `??` utilise la valeur par défaut.
</details>

### Exercice 4.5 — Erreurs fréquentes

**Question** : Pourquoi ce code ne compile pas ?
```dart
int age = null;
```

<details>
<summary>Voir la réponse</summary>

`int` ne peut pas être null. Il faut écrire `int? age = null;`
</details>

---

## QUIZ DU CHAPITRE 4

**Q1** : Quel mot-clé pour une constante compile-time ?
- [ ] final
- [ ] const
- [ ] static
- [ ] immutable

**Q2** : Comment rendre un type nullable ?
- [ ] `int!`
- [ ] `int?`
- [ ] `int|null`
- [ ] `nullable int`

**Q3** : Que vaut `x` ?
```dart
String? texte;
int x = texte?.length ?? 0;
```
- [ ] 0
- [ ] null
- [ ] Erreur
- [ ] undefined

**Q4** : Vrai ou Faux : `var` et `dynamic` sont identiques.
- [ ] Vrai
- [ ] Faux

<details>
<summary>Réponses du quiz</summary>

- Q1 : const
- Q2 : `int?`
- Q3 : 0
- Q4 : Faux (`var` infère un type fixe, `dynamic` change à runtime)
</details>

---


# CHAPITRE 5 — OPÉRATEURS

## 5.1 Opérateurs arithmétiques

```dart
int a = 10;
int b = 3;

print(a + b);  // 13 - Addition
print(a - b);  // 7  - Soustraction
print(a * b);  // 30 - Multiplication
print(a / b);  // 3.333... - Division (toujours double)
print(a ~/ b); // 3  - Division entière
print(a % b);  // 1  - Modulo (reste)
print(-a);     // -10 - Négation
```

**Attention** : `/` retourne toujours un `double`, même si le résultat est entier.

---

## 5.2 Opérateurs de comparaison

```dart
print(5 == 5);   // true - Égalité
print(5 != 3);   // true - Différent
print(5 > 3);    // true - Supérieur
print(5 < 3);    // false - Inférieur
print(5 >= 5);   // true - Supérieur ou égal
print(5 <= 3);   // false - Inférieur ou égal
```

---

## 5.3 Opérateurs logiques

```dart
bool a = true;
bool b = false;

print(a && b);  // false - ET logique
print(a || b);  // true  - OU logique
print(!a);      // false - NON logique
```

### Short-circuit evaluation

```dart
// Avec &&, si le premier est faux, le second n'est pas évalué
false && someFunction();  // someFunction() n'est JAMAIS appelé

// Avec ||, si le premier est vrai, le second n'est pas évalué
true || someFunction();   // someFunction() n'est JAMAIS appelé
```

---

## 5.4 Opérateurs d'affectation

```dart
int x = 10;
x += 5;  // x = x + 5 → 15
x -= 3;  // x = x - 3 → 12
x *= 2;  // x = x * 2 → 24
x /= 4;  // x = x / 4 → 6.0
x ~/= 2; // x = x ~/ 2 → 3
x %= 2;  // x = x % 2 → 1
```

---

## 5.5 Incrémentation et décrémentation

```dart
int i = 5;
i++;  // Post-incrément : retourne 5, puis i devient 6
++i;  // Pré-incrément : i devient 7, retourne 7

int j = 5;
j--;  // Post-décrément
--j;  // Pré-décrément
```

**Différence pré/post** :
```dart
int a = 5;
int b = a++;  // b = 5, a = 6

int c = 5;
int d = ++c;  // d = 6, c = 6
```

---

## 5.6 Opérateurs conditionnels

### Opérateur ternaire

```dart
int age = 20;
String statut = age >= 18 ? 'Majeur' : 'Mineur';
```

Équivalent à :
```dart
String statut;
if (age >= 18) {
  statut = 'Majeur';
} else {
  statut = 'Mineur';
}
```

---

## 5.7 Opérateurs null-safe

### `??` — Valeur par défaut

```dart
int? valeur;
int resultat = valeur ?? 0;  // 0 car valeur est null

int? autre = 5;
int resultat2 = autre ?? 0;  // 5 car autre n'est pas null
```

### `??=` — Affectation si null

```dart
int? compteur;
compteur ??= 10;  // compteur devient 10

compteur ??= 20;  // Rien ne change (compteur n'est plus null)
print(compteur);  // 10
```

### `?.` — Accès conditionnel

```dart
String? texte;
int? longueur = texte?.length;  // null, pas d'erreur

texte = 'Hello';
longueur = texte?.length;  // 5
```

### `!` — Assertion non-null

```dart
String? texte = 'Hello';
int longueur = texte!.length;  // 5

texte = null;
// int erreur = texte!.length;  // EXCEPTION !
```

**Attention** : N'utilise `!` que si tu es CERTAIN que la valeur n'est pas null.

---

## 5.8 Cascade notation `..`

Permet d'appeler plusieurs méthodes sur le même objet :

```dart
// Sans cascade
var list = <int>[];
list.add(1);
list.add(2);
list.add(3);

// Avec cascade
var list = <int>[]
  ..add(1)
  ..add(2)
  ..add(3);
```

Exemple avec StringBuilder :
```dart
var buffer = StringBuffer()
  ..write('Hello')
  ..write(' ')
  ..write('World');
  
print(buffer.toString());  // Hello World
```

---

## EXERCICES DU CHAPITRE 5

### Exercice 5.1 — Calculs

**Objectif** : Utiliser les opérateurs arithmétiques.

**Consigne** : Calcule le reste de la division de 100 par 7.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  print(100 % 7);  // 2
}
```
</details>

### Exercice 5.2 — Comparaisons

**Objectif** : Comprendre les comparaisons.

**Question** : Que vaut cette expression ?
```dart
5 + 3 > 2 * 4
```

<details>
<summary>Voir la réponse</summary>

`false` car `8 > 8` est faux.
</details>

### Exercice 5.3 — Null-safe

**Objectif** : Maîtriser `??`.

**Consigne** : Que fait ce code ?
```dart
int? x;
int y = x ?? 10;
print(y);
```

<details>
<summary>Voir la réponse</summary>

Affiche `10` car `x` est null.
</details>

---

# CHAPITRE 6 — CONDITIONS

## 6.1 if / else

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

### Conditions booléennes directes

```dart
bool estConnecte = true;

if (estConnecte) {  // Pas besoin de : if (estConnecte == true)
  print('Connecté');
}
```

---

## 6.2 switch

Utile quand tu as beaucoup de cas :

```dart
String jour = 'Lundi';

switch (jour) {
  case 'Lundi':
    print('Début de semaine');
    break;
  case 'Vendredi':
    print('Bientôt le week-end');
    break;
  case 'Samedi':
  case 'Dimanche':
    print('Week-end !');
    break;
  default:
    print('Jour de travail');
}
```

**Important** : Le `break` est obligatoire pour éviter le fall-through.

---

## 6.3 Switch moderne (Dart 3+)

Avec les patterns, le switch devient plus puissant :

```dart
int nombre = 2;

String description = switch (nombre) {
  0 => 'Zéro',
  1 => 'Un',
  2 || 3 || 4 => 'Petit nombre',
  >= 5 && < 10 => 'Nombre moyen',
  _ => 'Grand nombre',  // Cas par défaut
};
```

---

## 6.4 Expression conditionnelle dans une déclaration

```dart
// Au lieu de :
String categorie;
if (prix > 100) {
  categorie = 'Cher';
} else {
  categorie = 'Abordable';
}

// Tu peux écrire :
String categorie = prix > 100 ? 'Cher' : 'Abordable';
```

---

## EXERCICES DU CHAPITRE 6

### Exercice 6.1 — Pair ou impair

**Objectif** : Utiliser if/else.

**Consigne** : Écris un programme qui dit si un nombre est pair ou impair.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  int nombre = 7;
  if (nombre % 2 == 0) {
    print('Pair');
  } else {
    print('Impair');
  }
}
```
</details>

### Exercice 6.2 — Maximum

**Objectif** : Utiliser le ternaire.

**Consigne** : Trouve le maximum de deux nombres avec un ternaire.

<details>
<summary>Voir la solution</summary>

```dart
int a = 10, b = 20;
int max = a > b ? a : b;
```
</details>

---

# CHAPITRE 7 — BOUCLES

## 7.1 for classique

```dart
for (int i = 0; i < 5; i++) {
  print('Itération $i');
}
```

Sortie :
```
Itération 0
Itération 1
Itération 2
Itération 3
Itération 4
```

---

## 7.2 for-in (pour les collections)

```dart
var fruits = ['Pomme', 'Banane', 'Orange'];

for (var fruit in fruits) {
  print(fruit);
}
```

---

## 7.3 while

```dart
int compteur = 0;
while (compteur < 5) {
  print(compteur);
  compteur++;
}
```

---

## 7.4 do-while

Exécute au moins UNE fois :

```dart
int i = 0;
do {
  print(i);
  i++;
} while (i < 5);
```

---

## 7.5 break et continue

### break — Sortir de la boucle

```dart
for (int i = 0; i < 10; i++) {
  if (i == 5) {
    break;  // Sort immédiatement
  }
  print(i);  // Affiche 0, 1, 2, 3, 4
}
```

### continue — Passer à l'itération suivante

```dart
for (int i = 0; i < 5; i++) {
  if (i == 2) {
    continue;  // Saute cette itération
  }
  print(i);  // Affiche 0, 1, 3, 4 (pas 2)
}
```

---

## 7.6 Boucles imbriquées

```dart
for (int i = 1; i <= 3; i++) {
  for (int j = 1; j <= 3; j++) {
    print('($i, $j)');
  }
}
```

---

## EXERCICES DU CHAPITRE 7

### Exercice 7.1 — Somme

**Objectif** : Utiliser une boucle for.

**Consigne** : Calcule la somme des nombres de 1 à 10.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  int somme = 0;
  for (int i = 1; i <= 10; i++) {
    somme += i;
  }
  print(somme);  // 55
}
```
</details>

### Exercice 7.2 — Table de multiplication

**Objectif** : Boucles imbriquées.

**Consigne** : Affiche la table de multiplication de 1 à 5.

<details>
<summary>Voir la solution</summary>

```dart
for (int i = 1; i <= 5; i++) {
  for (int j = 1; j <= 5; j++) {
    print('$i x $j = ${i * j}');
  }
}
```
</details>

### Exercice 7.3 — FizzBuzz

**Objectif** : Combiner conditions et boucles.

**Consigne** : Pour les nombres de 1 à 20 :
- Si divisible par 3 : affiche "Fizz"
- Si divisible par 5 : affiche "Buzz"
- Si divisible par 3 et 5 : affiche "FizzBuzz"
- Sinon : affiche le nombre

<details>
<summary>Voir la solution</summary>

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
</details>

---

## QUIZ DU CHAPITRE 7

**Q1** : Quelle boucle est la plus adaptée quand on connaît le nombre d'itérations à l'avance ?

<details>
<summary>Réponse</summary>
La boucle `for`.
</details>

**Q2** : Que fait `break` dans une boucle ?

<details>
<summary>Réponse</summary>
Il sort immédiatement de la boucle.
</details>

**Q3** : Combien de fois cette boucle s'exécute-t-elle ?
```dart
for (int i = 0; i < 10; i += 2) { ... }
```

<details>
<summary>Réponse</summary>
5 fois (i = 0, 2, 4, 6, 8).
</details>

---

# CHAPITRE 8 — FONCTIONS

## 8.1 Pourquoi utiliser des fonctions ?

### Le problème

Sans fonctions, le code devient rapidement répétitif et difficile à maintenir :

```dart
void main() {
  print('Bonjour Alice');
  print('Comment vas-tu Alice ?');
  
  print('Bonjour Bob');
  print('Comment vas-tu Bob ?');
  
  print('Bonjour Charlie');
  print('Comment vas-tu Charlie ?');
}
```

### La solution : les fonctions

Une fonction permet de regrouper du code réutilisable :

```dart
void saluer(String nom) {
  print('Bonjour $nom');
  print('Comment vas-tu $nom ?');
}

void main() {
  saluer('Alice');
  saluer('Bob');
  saluer('Charlie');
}
```

---

## 8.2 Syntaxe de base

```dart
// Déclaration
TypeRetour nomFonction(TypeParam param1, TypeParam param2) {
  // Corps de la fonction
  return valeur;  // si TypeRetour n'est pas void
}

// Exemple
int additionner(int a, int b) {
  return a + b;
}

void main() {
  int resultat = additionner(5, 3);
  print(resultat);  // 8
}
```

---

## 8.3 Paramètres positionnels

Les paramètres sont passés dans l'ordre :

```dart
String presenter(String nom, int age, String ville) {
  return '$nom, $age ans, habite à $ville';
}

void main() {
  print(presenter('Alice', 25, 'Paris'));  // Ordre important !
}
```

---

## 8.4 Paramètres optionnels

### Paramètres optionnels entre crochets

```dart
String creerMessage(String texte, [String signature]) {
  if (signature != null) {
    return '$texte - $signature';
  }
  return texte;
}

void main() {
  print(creerMessage('Bonjour'));           // "Bonjour"
  print(creerMessage('Bonjour', 'Alice'));  // "Bonjour - Alice"
}
```

### Paramètres nommés (recommandé)

```dart
String creerProfil({required String nom, int age = 18, String ville = 'Inconnue'}) {
  return '$nom, $age ans, $ville';
}

void main() {
  print(creerProfil(nom: 'Alice'));                    // "Alice, 18 ans, Inconnue"
  print(creerProfil(nom: 'Bob', age: 30));             // "Bob, 30 ans, Inconnue"
  print(creerProfil(nom: 'Charlie', age: 25, ville: 'Lyon'));  // "Charlie, 25 ans, Lyon"
}
```

**Avantages des paramètres nommés :**
- Plus lisibles
- Ordre non important
- Valeurs par défaut faciles

---

## 8.5 Fonction arrow (=>)

Pour les fonctions en une ligne :

```dart
// Version classique
int carre(int x) {
  return x * x;
}

// Version arrow (équivalente)
int carre(int x) => x * x;

void main() {
  print(carre(5));  // 25
}
```

---

## 8.6 Fonctions d'ordre supérieur

Une fonction peut :
- Recevoir une fonction en paramètre
- Retourner une fonction

```dart
// Fonction qui reçoit une fonction en paramètre
void appliquer(List<int> nombres, int Function(int) operation) {
  for (var n in nombres) {
    print(operation(n));
  }
}

int doubler(int x) => x * 2;

void main() {
  appliquer([1, 2, 3], doubler);  // Affiche 2, 4, 6
}
```

---

## 8.7 Fonctions anonymes (lambdas)

```dart
void main() {
  var nombres = [1, 2, 3, 4, 5];
  
  // Fonction anonyme avec map
  var doubles = nombres.map((n) => n * 2);
  
  print(doubles.toList());  // [2, 4, 6, 8, 10]
}
```

---

## 8.8 Portée des variables (scope)

```dart
void exempleScope() {
  var externe = 'Je suis visible partout dans la fonction';
  
  if (true) {
    var interne = 'Je suis visible seulement dans ce bloc';
    print(externe);  // OK
    print(interne);  // OK
  }
  
  print(externe);  // OK
  // print(interne);  // ERREUR : variable non définie ici
}
```

---

## SOUS LE CAPOT : Comment Dart gère les appels de fonctions

Quand tu appelles une fonction :

1. **Empilement** : Dart crée une nouvelle frame dans la pile d'exécution
2. **Copie des paramètres** : Les valeurs sont copiées (pour les types primitifs) ou la référence est copiée (pour les objets)
3. **Exécution** : Le corps de la fonction s'exécute
4. **Retour** : La valeur de retour est renvoyée et la frame est retirée de la pile

C'est pourquoi modifier un paramètre primitif dans une fonction n'affecte pas la variable originale :

```dart
void modifier(int x) {
  x = 100;  // Ne modifie que la copie locale
}

void main() {
  int a = 5;
  modifier(a);
  print(a);  // Toujours 5 !
}
```

Mais pour les objets (comme List), la référence est copiée, donc les modifications persistent :

```dart
void ajouterElement(List<int> liste) {
  liste.add(100);  // Modifie l'objet original
}

void main() {
  var maListe = [1, 2, 3];
  ajouterElement(maListe);
  print(maListe);  // [1, 2, 3, 100]
}
```

---

## EXERCICES DU CHAPITRE 8

### Exercice 8.1 — Fonction simple

**Objectif** : Créer une fonction basique.

**Consigne** : Crée une fonction `multiplier` qui prend deux `int` et retourne leur produit.

<details>
<summary>Voir la solution</summary>

```dart
int multiplier(int a, int b) => a * b;

void main() {
  print(multiplier(4, 5));  // 20
}
```
</details>

### Exercice 8.2 — Paramètres nommés

**Objectif** : Utiliser des paramètres nommés avec valeurs par défaut.

**Consigne** : Crée une fonction `calculerAire` qui calcule l'aire d'un rectangle. Paramètres : `largeur`, `hauteur` (valeur par défaut = largeur pour un carré).

<details>
<summary>Voir la solution</summary>

```dart
int calculerAire({required int largeur, int? hauteur}) {
  hauteur ??= largeur;  // Si hauteur est null, utilise largeur
  return largeur * hauteur;
}

void main() {
  print(calculerAire(largeur: 5));        // 25 (carré)
  print(calculerAire(largeur: 5, hauteur: 3));  // 15 (rectangle)
}
```
</details>

### Exercice 8.3 — Fonction d'ordre supérieur

**Objectif** : Comprendre les fonctions comme paramètres.

**Consigne** : Crée une fonction `repeter` qui prend une fonction `void Function()` et un nombre `n`, et exécute la fonction `n` fois.

<details>
<summary>Voir la solution</summary>

```dart
void repeter(void Function() action, int n) {
  for (int i = 0; i < n; i++) {
    action();
  }
}

void main() {
  repeter(() => print('Hello'), 3);
  // Affiche "Hello" trois fois
}
```
</details>

### Exercice 8.4 — Closure

**Objectif** : Manipuler les closures.

**Consigne** : Crée une fonction `creerCompteur` qui retourne une fonction. Chaque appel à la fonction retournée incrémente et retourne un compteur.

<details>
<summary>Voir la solution</summary>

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
</details>

---

## QUIZ DU CHAPITRE 8

**Q1** : Quel mot-clé indique qu'une fonction ne retourne rien ?

<details>
<summary>Réponse</summary>
`void`
</details>

**Q2** : Quelle est la différence entre paramètres positionnels et nommés ?

<details>
<summary>Réponse</summary>
Les positionnels doivent être dans l'ordre, les nommés utilisent `nom: valeur` et l'ordre n'importe pas.
</details>

**Q3** : Que signifie `required` pour un paramètre nommé ?

<details>
<summary>Réponse</summary>
Le paramètre doit obligatoirement être fourni lors de l'appel.
</details>

---

# CHAPITRE 9 — COLLECTIONS

## 9.1 Les List

### Création

```dart
// Méthode 1 : Littéral
List<int> nombres = [1, 2, 3, 4, 5];

// Méthode 2 : Constructeur
var fruits = List<String>.empty();
fruits.add('Pomme');
fruits.add('Banane');

// Méthode 3 : Avec remplissage
var zeros = List.filled(5, 0);  // [0, 0, 0, 0, 0]
```

### Opérations courantes

```dart
void main() {
  var nombres = [1, 2, 3, 4, 5];
  
  // Accès
  print(nombres[0]);      // 1
  print(nombres.last);    // 5
  
  // Modification
  nombres[0] = 10;
  nombres.add(6);
  
  // Longueur
  print(nombres.length);  // 6
  
  // Suppression
  nombres.remove(3);      // Supprime la valeur 3
  nombres.removeAt(0);    // Supprime l'élément à l'index 0
  
  // Vérification
  print(nombres.contains(2));  // true
  
  // Itération
  for (var n in nombres) {
    print(n);
  }
}
```

### Méthodes fonctionnelles

```dart
void main() {
  var nombres = [1, 2, 3, 4, 5];
  
  // map : transformer chaque élément
  var doubles = nombres.map((n) => n * 2).toList();  // [2, 4, 6, 8, 10]
  
  // where : filtrer
  var pairs = nombres.where((n) => n % 2 == 0).toList();  // [2, 4]
  
  // reduce : réduire à une valeur
  var somme = nombres.reduce((a, b) => a + b);  // 15
  
  // forEach : itérer avec une fonction
  nombres.forEach(print);
  
  // any / every
  print(nombres.any((n) => n > 3));   // true (au moins un > 3)
  print(nombres.every((n) => n > 0)); // true (tous > 0)
}
```

---

## 9.2 Les Set

Un Set est une collection non ordonnée d'éléments uniques.

```dart
void main() {
  var couleurs = {'Rouge', 'Vert', 'Bleu'};
  
  // Ajout (doublons ignorés)
  couleurs.add('Rouge');  // Ignoré, existe déjà
  couleurs.add('Jaune');
  
  print(couleurs.length);  // 4
  
  // Vérification
  print(couleurs.contains('Vert'));  // true
  
  // Suppression
  couleurs.remove('Bleu');
  
  // Itération
  for (var c in couleurs) {
    print(c);  // Ordre non garanti
  }
}
```

---

## 9.3 Les Map

Une Map associe des clés à des valeurs.

```dart
void main() {
  // Création
  Map<String, int> ages = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 35,
  };
  
  // Accès
  print(ages['Alice']);  // 25
  
  // Modification
  ages['Alice'] = 26;
  ages['David'] = 40;  // Ajoute une nouvelle entrée
  
  // Vérification
  print(ages.containsKey('Bob'));     // true
  print(ages.containsValue(35));      // true (Charlie)
  
  // Suppression
  ages.remove('Charlie');
  
  // Itération
  ages.forEach((nom, age) {
    print('$nom a $age ans');
  });
  
  // Clés et valeurs
  print(ages.keys);    // Iterable<String>
  print(ages.values);  // Iterable<int>
}
```

---

## SOUS LE CAPOT : List vs Array

En Dart, `List` est une interface. L'implémentation réelle dépend de comment tu crées la liste :

- **Liste fixe** : `List.filled()` ou littéral avec `const`
- **Liste dynamique** : `[]` ou `List()` — peut changer de taille

Sous le capot, Dart utilise un tableau dynamique qui peut se redimensionner automatiquement. Quand la capacité est atteinte, Dart alloue un nouveau tableau plus grand et copie les éléments.

---

## EXERCICES DU CHAPITRE 9

### Exercice 9.1 — Manipulation de List

**Objectif** : Utiliser les méthodes de List.

**Consigne** : À partir de `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]` :
1. Garde seulement les nombres pairs
2. Multiplie chaque élément par 2
3. Calcule la somme totale

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  var nombres = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  
  var resultat = nombres
      .where((n) => n % 2 == 0)      // Pairs seulement
      .map((n) => n * 2)             // Double chaque élément
      .reduce((a, b) => a + b);      // Somme totale
  
  print(resultat);  // 60 (2+4+6+8+10 = 30, ×2 = 60)
}
```
</details>

### Exercice 9.2 — Compter les occurrences

**Objectif** : Utiliser une Map pour compter.

**Consigne** : Compte le nombre d'occurrences de chaque lettre dans une liste.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  var lettres = ['a', 'b', 'a', 'c', 'b', 'a'];
  Map<String, int> compteur = {};
  
  for (var lettre in lettres) {
    compteur[lettre] = (compteur[lettre] ?? 0) + 1;
  }
  
  print(compteur);  // {a: 3, b: 2, c: 1}
}
```
</details>

### Exercice 9.3 — Doublons

**Objectif** : Utiliser un Set.

**Consigne** : Élimine les doublons d'une liste.

<details>
<summary>Voir la solution</summary>

```dart
void main() {
  var avecDoublons = [1, 2, 2, 3, 3, 3, 4];
  var sansDoublons = avecDoublons.toSet().toList();
  
  print(sansDoublons);  // [1, 2, 3, 4]
}
```
</details>

---

## QUIZ DU CHAPITRE 9

**Q1** : Quelle collection garantit l'unicité des éléments ?

<details>
<summary>Réponse</summary>
Le Set.
</details>

**Q2** : Comment accéder à la valeur associée à la clé 'nom' dans une Map ?

<details>
<summary>Réponse</summary>
`map['nom']`
</details>

**Q3** : Que retourne `where()` ?

<details>
<summary>Réponse</summary>
Un Iterable (qu'il faut souvent convertir avec `.toList()`).
</details>

---

# CHAPITRE 10 — STRINGS

## 10.1 Création de strings

```dart
void main() {
  String simple = 'Hello';
  String double = "World";
  
  // Multiligne
  String multiligne = '''
  Ligne 1
  Ligne 2
  Ligne 3
  ''';
  
  // Raw string (ignore les échappements)
  String chemin = r'C:\Users\Nom';
}
```

## 10.2 Interpolation

```dart
void main() {
  String nom = 'Alice';
  int age = 25;
  
  // Interpolation simple
  print('Je m\'appelle $nom');  // Je m'appelle Alice
  
  // Interpolation avec expression
  print('Dans 10 ans, j\'aurai ${age + 10} ans');  // Dans 10 ans, j'aurai 35 ans
}
```

## 10.3 Méthodes courantes

```dart
void main() {
  String texte = '  Hello World  ';
  
  print(texte.trim());           // 'Hello World' (sans espaces)
  print(texte.toUpperCase());    // '  HELLO WORLD  '
  print(texte.toLowerCase());    // '  hello world  '
  
  print(texte.contains('World')); // true
  print(texte.startsWith('  H')); // true
  print(texte.endsWith('  '));    // true
  
  print(texte.split(' '));        // ['', '', 'Hello', 'World', '', '']
  
  print(texte.replaceAll('o', '0')); // '  Hell0 W0rld  '
  
  print(texte.substring(2, 7));   // 'Hello'
}
```

## 10.4 Parsing

```dart
void main() {
  String nombre = '42';
  int n = int.parse(nombre);
  print(n + 1);  // 43
  
  String decimal = '3.14';
  double pi = double.parse(decimal);
  
  // Avec gestion d'erreur
  try {
    int invalide = int.parse('abc');
  } catch (e) {
    print('Erreur de parsing');
  }
  
  // Alternative sûre
  int? resultat = int.tryParse('abc');  // null si échec
}
```

---

## EXERCICES DU CHAPITRE 10

### Exercice 10.1 — Palindrome

**Objectif** : Manipuler les strings.

**Consigne** : Vérifie si un string est un palindrome (se lit pareil dans les deux sens).

<details>
<summary>Voir la solution</summary>

```dart
bool estPalindrome(String texte) {
  var normalise = texte.toLowerCase().replaceAll(RegExp(r'\W'), '');
  return normalise == normalise.split('').reversed.join('');
}

void main() {
  print(estPalindrome('radar'));  // true
  print(estPalindrome('hello'));  // false
}
```
</details>

---

# CHAPITRE 11 — NULL SAFETY

## 11.1 Le problème du null

Avant Dart 2.12, n'importe quelle variable pouvait contenir `null`, causant des erreurs à l'exécution :

```dart
// Avant null safety
String? nom;  // Peut être null
print(nom.length);  // CRASH : NoSuchMethodError
```

## 11.2 Types nullable vs non-nullable

```dart
void main() {
  // Type non-nullable (ne peut PAS être null)
  String nom = 'Alice';
  nom = null;  // ERREUR DE COMPILATION
  
  // Type nullable (peut être null)
  String? prenom;  // OK, contient null par défaut
  prenom = 'Bob';  // OK
  prenom = null;   // OK
  
  // Pour accéder aux propriétés, il faut vérifier
  if (prenom != null) {
    print(prenom.length);  // OK
  }
  
  // Ou utiliser l'opérateur !
  print(prenom!.length);  // OK si prenom n'est pas null, sinon crash
}
```

## 11.3 Opérateurs null-safe

```dart
void main() {
  String? nom;
  
  // ?? : opérateur de coalescence null
  String resultat = nom ?? 'Inconnu';  // 'Inconnu' si nom est null
  
  // ?. : accès conditionnel
  int? longueur = nom?.length;  // null si nom est null
  
  // late : initialisation tardive
  late String description;
  // Initialisé plus tard, avant utilisation
  description = 'Produit';
}
```

---

## EXERCICES DU CHAPITRE 11

### Exercice 11.1 — Conversion safe

**Objectif** : Utiliser int.tryParse.

**Consigne** : Crée une fonction qui convertit un String en Int, retournant 0 si impossible.

<details>
<summary>Voir la solution</summary>

```dart
int convertirEnInt(String texte) {
  return int.tryParse(texte) ?? 0;
}

void main() {
  print(convertirEnInt('42'));    // 42
  print(convertirEnInt('abc'));   // 0
}
```
</details>

---

# CHAPITRE 12 — CLASSES ET OBJETS

## 12.1 Pourquoi la POO ?

La Programmation Orientée Objet permet de :
- Organiser le code autour d'objets (données + comportements)
- Réutiliser du code via l'héritage
- Modulariser les programmes complexes
- Modéliser des concepts du monde réel

## 12.2 Définition d'une classe

```dart
class Personne {
  // Propriétés (attributs)
  String nom;
  int age;
  
  // Constructeur
  Personne(this.nom, this.age);
  
  // Méthode
  void sePresenter() {
    print('Je suis $nom, $age ans');
  }
}

void main() {
  // Instanciation
  Personne alice = Personne('Alice', 25);
  alice.sePresenter();  // Je suis Alice, 25 ans
}
```

## 12.3 Constructeurs

### Constructeur classique

```dart
class Rectangle {
  double largeur;
  double hauteur;
  
  Rectangle(double l, double h) {
    largeur = l;
    hauteur = h;
  }
  
  double aire() => largeur * hauteur;
}
```

### Constructeur avec syntaxe raccourcie

```dart
class Rectangle {
  double largeur;
  double hauteur;
  
  Rectangle(this.largeur, this.hauteur);
  
  double aire() => largeur * hauteur;
}
```

### Constructeur nommé

```dart
class Rectangle {
  double largeur;
  double hauteur;
  
  Rectangle(this.largeur, this.hauteur);
  
  Rectangle.carre(double cote) 
      : largeur = cote, hauteur = cote;
  
  Rectangle.zero() 
      : largeur = 0, hauteur = 0;
}

void main() {
  var r1 = Rectangle(5, 3);
  var r2 = Rectangle.carre(4);
  var r3 = Rectangle.zero();
}
```

### Initialiseurs de champ

```dart
class Produit {
  final String nom;
  final double prix;
  final DateTime dateCreation = DateTime.now();
  
  Produit(this.nom, this.prix);
}
```

## 12.4 Getters et Setters

```dart
class Temperature {
  double _celsius = 0;
  
  // Getter
  double get celsius => _celsius;
  
  // Setter
  set celsius(double value) {
    if (value < -273.15) {
      throw ArgumentError('Température trop basse');
    }
    _celsius = value;
  }
  
  // Getter calculé
  double get fahrenheit => _celsius * 9/5 + 32;
}

void main() {
  var t = Temperature();
  t.celsius = 20;
  print(t.fahrenheit);  // 68.0
}
```

---

## EXERCICES DU CHAPITRE 12

### Exercice 12.1 — Classe simple

**Objectif** : Créer une classe avec constructeur et méthode.

**Consigne** : Crée une classe `Voiture` avec marque, modele, annee, et une methode `afficherInfos()`.

<details>
<summary>Voir la solution</summary>

```dart
class Voiture {
  String marque;
  String modele;
  int annee;
  
  Voiture(this.marque, this.modele, this.annee);
  
  void afficherInfos() {
    print('$marque $modele ($annee)');
  }
}

void main() {
  var v = Voiture('Toyota', 'Corolla', 2020);
  v.afficherInfos();  // Toyota Corolla (2020)
}
```
</details>

### Exercice 12.2 — Getters calculés

**Objectif** : Créer un getter calculé.

**Consigne** : Ajoute un getter `age` à la classe `Personne` qui calcule l'âge à partir de l'année de naissance.

<details>
<summary>Voir la solution</summary>

```dart
class Personne {
  String nom;
  int anneeNaissance;
  
  Personne(this.nom, this.anneeNaissance);
  
  int get age {
    return DateTime.now().year - anneeNaissance;
  }
}

void main() {
  var p = Personne('Alice', 1995);
  print('${p.nom} a ${p.age} ans');
}
```
</details>

---

## QUIZ DU CHAPITRE 12

**Q1** : Comment définir un constructeur nommé ?

<details>
<summary>Réponse</summary>
`Classe.nomConstructeur(...)`
</details>

**Q2** : Quel mot-clé rend une propriété immuable après initialisation ?

<details>
<summary>Réponse</summary>
`final`
</details>

---

# CHAPITRE 13 — HÉRITAGE ET POLYMORPHISME

## 13.1 Héritage de base

```dart
class Animal {
  String nom;
  
  Animal(this.nom);
  
  void parler() {
    print('...');
  }
}

class Chien extends Animal {
  Chien(super.nom);
  
  @override
  void parler() {
    print('Woof !');
  }
}

void main() {
  Animal a = Animal('Generic');
  Chien c = Chien('Rex');
  
  a.parler();  // ...
  c.parler();  // Woof !
}
```

## 13.2 Polymorphisme

```dart
void faireParler(Animal animal) {
  animal.parler();  // Appelle la méthode appropriée
}

void main() {
  faireParler(Chien('Rex'));  // Woof !
}
```

## 13.3 Classes abstraites

```dart
abstract class Forme {
  double aire();  // Méthode abstraite (pas de corps)
  
  void afficher() {
    print('Je suis une forme');
  }
}

class Carre extends Forme {
  double cote;
  
  Carre(this.cote);
  
  @override
  double aire() => cote * cote;
}
```

---

# CHAPITRE 14 — INTERFACES ET MIXINS

## 14.1 Interfaces (implements)

En Dart, toute classe est implicitement une interface.

```dart
class Volant {
  void voler() => print('Je vole');
}

class Avion implements Volant {
  @override
  void voler() => print('L\'avion vole haut');
}
```

## 14.2 Mixins

Un mixin permet de partager du code entre classes sans héritage.

```dart
mixin Nageur {
  void nager() => print('Je nage');
}

mixin Voleur {
  void voler() => print('Je vole dans les airs');
}

class Canard with Nageur, Voleur {
  void cancanner() => print('Coin coin');
}

void main() {
  var d = Canard();
  d.cancanner();  // Coin coin
  d.nager();      // Je nage
  d.voler();      // Je vole dans les airs
}
```

---

# CHAPITRE 15 — GENERICS

## 15.1 Pourquoi les generics ?

Éviter de dupliquer du code pour différents types.

```dart
// Sans generic
class BoiteInt {
  int contenu;
  BoiteInt(this.contenu);
}

class BoiteString {
  String contenu;
  BoiteString(this.contenu);
}

// Avec generic
class Boite<T> {
  T contenu;
  Boite(this.contenu);
}

void main() {
  var boiteInt = Boite<int>(42);
  var boiteString = Boite<String>('Hello');
}
```

## 15.2 Generics avec contraintes

```dart
class NombreCollection<T extends num> {
  List<T> elements = [];
  
  void ajouter(T element) {
    elements.add(element);
  }
  
  T somme() {
    return elements.reduce((a, b) => a + b);
  }
}
```

---

# CHAPITRE 16 — EXTENSIONS

## 16.1 Étendre des classes existantes

```dart
extension StringExtension on String {
  bool get estVide => this.isEmpty;
  
  String inverser() => split('').reversed.join('');
  
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}

void main() {
  print('hello'.capitalize());  // Hello
  print('radar'.inverser());    // radar
}
```

---

# CHAPITRE 17 — ENUMS, RECORDS ET PATTERNS

## 17.1 Enums modernes

```dart
enum Couleur { rouge, vert, bleu }

void main() {
  var c = Couleur.rouge;
  print(c.name);        // rouge
  print(c.index);       // 0
  print(Couleur.values); // Liste de tous les enums
}
```

## 17.2 Records (Dart 3+)

```dart
void main() {
  // Création
  (String, int) personne = ('Alice', 25);
  
  // Accès
  print(personne.$1);  // Alice
  print(personne.$2);  // 25
  
  // Named fields
  var point = (x: 10, y: 20);
  print(point.x);  // 10
  print(point.y);  // 20
  
  // Retour multiple
  (int, int) echanger(int a, int b) => (b, a);
}
```

## 17.3 Pattern matching

```dart
void main() {
  var point = (x: 10, y: 20);
  
  // Pattern dans switch
  switch (point) {
    (x: 0, y: 0) => print('Origine'),
    (x: var x, y: var y) when x == y => print('Diagonale'),
    (x: var x, y: var y) => print('($x, $y)'),
  }
  
  // Pattern dans if
  if (point case (x: > 0, y: > 0)) {
    print('Premier quadrant');
  }
}
```

---

# CHAPITRE 18 — FUTURE ET ASYNC/AWAIT

## 18.1 Qu'est-ce qu'un Future ?

Un `Future<T>` représente un résultat qui sera disponible dans le futur.

```dart
Future<String> recupererNom() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Alice';
}

void main() async {
  print('Début');
  var nom = await recupererNom();
  print('Nom : $nom');  // Après 2 secondes
}
```

## 18.2 Async/Await

```dart
Future<void> chargerDonnees() async {
  print('Chargement...');
  
  var utilisateur = await fetchUser();
  var posts = await fetchPosts(utilisateur.id);
  
  print('${utilisateur.nom} a ${posts.length} posts');
}
```

## 18.3 Gérer plusieurs Futures

```dart
void main() async {
  // Attendre tous les résultats
  var resultats = await Future.wait([
    Future.delayed(Duration(seconds: 1), () => 'A'),
    Future.delayed(Duration(seconds: 2), () => 'B'),
  ]);
  print(resultats);  // [A, B] après ~2s
  
  // Premier résultat qui complète
  var premier = await Future.any([
    Future.delayed(Duration(seconds: 3), () => 'Lent'),
    Future.delayed(Duration(milliseconds: 100), () => 'Rapide'),
  ]);
  print(premier);  // Rapide
}
```

---

## EXERCICES DU CHAPITRE 18

### Exercice 18.1 — Future simple

**Objectif** : Créer et attendre un Future.

**Consigne** : Crée une fonction qui retourne un Future complété après 1 seconde avec la valeur 42.

<details>
<summary>Voir la solution</summary>

```dart
Future<int> attendreEtRetourner() async {
  await Future.delayed(Duration(seconds: 1));
  return 42;
}

void main() async {
  var resultat = await attendreEtRetourner();
  print(resultat);  // 42
}
```
</details>

---

# CHAPITRE 19 — STREAM

## 19.1 Qu'est-ce qu'un Stream ?

Un Stream est une séquence d'événements asynchrones.

```dart
Stream<int> compterJusqua(int max) async* {
  for (int i = 1; i <= max; i++) {
    yield i;
    await Future.delayed(Duration(milliseconds: 500));
  }
}

void main() async {
  await for (var nombre in compterJusqua(5)) {
    print(nombre);  // 1, 2, 3, 4, 5 (toutes les 500ms)
  }
}
```

## 19.2 StreamController

```dart
import 'dart:async';

void main() {
  var controller = StreamController<String>();
  
  controller.stream.listen(
    (data) => print('Reçu : $data'),
    onError: (e) => print('Erreur : $e'),
    onDone: () => print('Terminé'),
  );
  
  controller.add('Hello');
  controller.add('World');
  controller.close();
}
```

---

# CHAPITRE 20 — EXCEPTIONS ET GESTION D'ERREURS

## 20.1 Lancer une exception

```dart
void diviser(int a, int b) {
  if (b == 0) {
    throw ArgumentError('Division par zéro');
  }
  print(a / b);
}
```

## 20.2 Catcher une exception

```dart
try {
  diviser(10, 0);
} catch (e) {
  print('Erreur : $e');
} finally {
  print('Toujours exécuté');
}
```

## 20.3 Catch spécifique

```dart
try {
  // Code risqué
} on FormatException catch (e) {
  print('Erreur de format : $e');
} on RangeError catch (e) {
  print('Hors limites : $e');
} catch (e) {
  print('Autre erreur : $e');
}
```

---

# CHAPITRE 21 — FICHIERS ET SYSTÈME DE FICHIERS

## 21.1 Lire un fichier

```dart
import 'dart:io';

void main() async {
  var fichier = File('donnees.txt');
  
  // Lire tout le contenu
  var contenu = await fichier.readAsString();
  print(contenu);
  
  // Lire ligne par ligne
  await for (var ligne in fichier.openRead().transform(utf8.decoder)) {
    print(ligne);
  }
}
```

## 21.2 Écrire dans un fichier

```dart
import 'dart:io';

void main() async {
  var fichier = File('sortie.txt');
  
  // Écrire (écrase)
  await fichier.writeAsString('Hello World');
  
  // Écrire (ajoute)
  await fichier.writeAsString('\nNouvelle ligne', mode: FileMode.append);
}
```

---

# CHAPITRE 22 — JSON ET SÉRIALISATION

## 22.1 Parser du JSON

```dart
import 'dart:convert';

void main() {
  String jsonString = '{"nom": "Alice", "age": 25}';
  
  // Parser
  Map<String, dynamic> data = jsonDecode(jsonString);
  print(data['nom']);  // Alice
  
  // Encoder
  String encoded = jsonEncode(data);
}
```

## 22.2 Modèle avec fromJson/toJson

```dart
class Utilisateur {
  final String nom;
  final int age;
  
  Utilisateur(this.nom, this.age);
  
  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      json['nom'] as String,
      json['age'] as int,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'age': age,
    };
  }
}
```

---

# CHAPITRE 23 — PACKAGES ET PUB

## 23.1 Ajouter une dépendance

Dans `pubspec.yaml` :

```yaml
dependencies:
  http: ^1.1.0
  uuid: ^4.0.0
```

Puis :
```bash
dart pub get
```

## 23.2 Utiliser un package

```dart
import 'package:http/http.dart' as http;

void main() async {
  var response = await http.get(Uri.parse('https://api.example.com/data'));
  print(response.body);
}
```

---

# CHAPITRE 24 — TESTS UNITAIRES

## 24.1 Écrire un test

```dart
import 'package:test/test.dart';

int additionner(int a, int b) => a + b;

void main() {
  test('additionne deux nombres', () {
    expect(additionner(2, 3), equals(5));
  });
  
  test('gère les négatifs', () {
    expect(additionner(-1, 1), equals(0));
  });
}
```

## 24.2 Exécuter les tests

```bash
dart test
```

---

# CHAPITRE 25 — BONNES PRATIQUES ET ARCHITECTURE

## 25.1 Conventions de nommage

- **Classes** : PascalCase (`MaClasse`)
- **Variables/fonctions** : camelCase (`maVariable`, `maFonction`)
- **Constantes** : lower_case_with_underscores (`ma_constante`)
- **Fichiers** : snake_case (`mon_fichier.dart`)

## 25.2 Principes SOLID (simplifiés)

- **Single Responsibility** : Une classe = une responsabilité
- **Open/Closed** : Ouvert à l'extension, fermé à la modification
- **Dependency Injection** : Injecter les dépendances plutôt que les créer

## 25.3 Gestion des erreurs

- Utiliser des exceptions pour les erreurs exceptionnelles
- Valider les entrées tôt
- Documenter les exceptions possibles

---

# CHAPITRE 26 — DEBUGGING

## 26.1 Utiliser print (simple mais efficace)

```dart
print('Valeur de x : $x');
print('État : ${objet.etat}');
```

## 26.2 Debugger avec breakpoints

Dans VS Code ou IntelliJ :
1. Cliquer à gauche du numéro de ligne
2. Lancer en mode debug (F5)
3. Inspecter les variables

## 26.3 Assert

```dart
void verifierAge(int age) {
  assert(age >= 0 && age < 150, 'Âge invalide');
}
```

---

# CHAPITRE 27 — ALGORITHMES ET STRUCTURES DE DONNÉES

## 27.1 Recherche linéaire

```dart
int? rechercheLineaire(List<int> liste, int cible) {
  for (int i = 0; i < liste.length; i++) {
    if (liste[i] == cible) return i;
  }
  return null;
}
```

## 27.2 Tri bulle

```dart
void triBulle(List<int> liste) {
  for (int i = 0; i < liste.length; i++) {
    for (int j = 0; j < liste.length - i - 1; j++) {
      if (liste[j] > liste[j + 1]) {
        var temp = liste[j];
        liste[j] = liste[j + 1];
        liste[j + 1] = temp;
      }
    }
  }
}
```

---

# CHAPITRE 28 — PROJETS PRATIQUES

## Projet 1 : Gestionnaire de tâches

Créer une application console pour gérer des tâches (ajouter, supprimer, lister, marquer comme terminé).

## Projet 2 : API REST simple

Utiliser `shelf` pour créer une API REST qui gère des utilisateurs.

## Projet 3 : Scraper web

Utiliser `http` et `html` pour extraire des données d'un site web.

---

# ANNEXE A — RÉPONSES DES EXERCICES

Les solutions sont incluses dans chaque chapitre avec les balises `<details>`.

---

# ANNEXE B — SOLUTIONS DES QUIZ

Les réponses des quiz sont incluses dans chaque chapitre.

---

# ANNEXE C — GLOSSAIRE

- **Async** : Asynchrone, exécution non bloquante
- **Await** : Attendre la complétion d'un Future
- **Closure** : Fonction avec son environnement lexical
- **Future** : Résultat asynchrone à venir
- **Generic** : Type paramétrable
- **Mixin** : Partage de code sans héritage
- **Null Safety** : Système de sécurité contre les null
- **Stream** : Flux d'événements asynchrones

---

# ANNEXE D — RESSOURCES

- [Documentation officielle Dart](https://dart.dev/guides)
- [DartPad (éditeur en ligne)](https://dartpad.dev)
- [Pub.dev (packages)](https://pub.dev)
- [Flutter.dev (framework UI)](https://flutter.dev)

---

**FIN DU COURS**

