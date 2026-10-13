/*
Function(int) creerMultiplicateur(int facteur) {
  return (int x) => x * facteur;
}

void main() {
  var doubler = creerMultiplicateur(2);
  var tripler = creerMultiplicateur(3);
  print(doubler(5)); // 10
  print(tripler(5)); // 15
}*/

// === DÉCLARATION D'UNE CLASSE ===

// Mot-clé class + nom en PascalCase
// === DIFFÉRENTS TYPES DE CONSTRUCTEURS ===

// === CONSTRUCTEURS FACTORY ===

// Exemple 1 : Singleton
class Animal {
  String nom;
  Animal(this.nom);

  void marcher() => print("toutes les animaux marchent mais le :");
  void faireDuBruit() => print('$nom fait un bruit');
}

class Chien extends Animal {
  Chien(super.nom);
  void bruit() => print("le $nom aboie et ");
  @override
}

class Chat extends Animal {
  Chat(super.nom);

  @override
  void faireDuBruit() => print('$nom miaule');
}

void fairesDuBruitPourTous(List<Animal> animaux) {
  for (var animal in animaux) {
    animal.faireDuBruit(); // appelle la BONNE version selon le type réel
  }
}

void main() {
  var animaux = [Chien('Rex'), Chat('Félix'), Animal('Créature')];
  fairesDuBruitPourTous(animaux);
  // Rex fait un bruit (pas redéfini dans Chien)
  // Félix miaule
  // Créature fait un bruit
}
