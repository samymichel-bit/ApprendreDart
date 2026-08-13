import { useSearchParams } from 'react-router-dom';
import { Link } from 'react-router-dom';
import { Exercise } from '../components/Exercise';

const EXERCISES = [
  {
    id: 'ex1',
    chapter: 1,
    title: 'Premier programme Dart',
    description: 'Écrivez un programme qui affiche "Bonjour Dart!" dans la console.',
    starterCode: 'void main() {\n  // Écrivez votre code ici\n}',
    hints: [
      'Utilisez la fonction print()',
      'Les chaînes de caractères doivent être entre guillemets'
    ],
    solution: 'void main() {\n  print("Bonjour Dart!");\n}'
  },
  {
    id: 'ex2',
    chapter: 4,
    title: 'Déclarer une variable',
    description: 'Déclarez une variable nommée "age" avec la valeur 25, puis affichez-la.',
    starterCode: 'void main() {\n  // Déclarez une variable age\n  // Affichez sa valeur\n}',
    hints: [
      'Utilisez var ou int pour déclarer la variable',
      'Utilisez print() pour afficher la valeur'
    ],
    solution: 'void main() {\n  var age = 25;\n  print(age);\n}'
  },
  {
    id: 'ex3',
    chapter: 6,
    title: 'Condition if-else',
    description: 'Créez une variable "note" avec la valeur 15. Si la note est supérieure ou égale à 10, affichez "Reçu", sinon affichez "Échoué".',
    starterCode: 'void main() {\n  var note = 15;\n  // Ajoutez votre condition if-else\n}',
    hints: [
      'Utilisez if (condition) { ... } else { ... }',
      'La comparaison se fait avec >= pour "supérieur ou égal"'
    ],
    solution: 'void main() {\n  var note = 15;\n  if (note >= 10) {\n    print("Reçu");\n  } else {\n    print("Échoué");\n  }\n}'
  },
  {
    id: 'ex4',
    chapter: 7,
    title: 'Boucle for',
    description: 'Utilisez une boucle for pour afficher les nombres de 1 à 5.',
    starterCode: 'void main() {\n  // Créez une boucle for pour afficher 1 à 5\n}',
    hints: [
      'La syntaxe est: for (var i = 1; i <= 5; i++)',
      'Utilisez print(i) dans la boucle'
    ],
    solution: 'void main() {\n  for (var i = 1; i <= 5; i++) {\n    print(i);\n  }\n}'
  },
  {
    id: 'ex5',
    chapter: 8,
    title: 'Créer une fonction',
    description: 'Créez une fonction nommée "saluer" qui prend un paramètre "nom" et affiche "Bonjour [nom]!". Appelez ensuite cette fonction avec votre prénom.',
    starterCode: 'void main() {\n  // Créez la fonction saluer\n  // Appelez la fonction\n}',
    hints: [
      'Une fonction se déclare avec: void nomFonction(type param) { ... }',
      'Appelez la fonction avec: saluer("VotrePrénom");'
    ],
    solution: 'void saluer(String nom) {\n  print("Bonjour $nom!");\n}\n\nvoid main() {\n  saluer("Alice");\n}'
  }
];

export function ExercisesPage() {
  const [searchParams] = useSearchParams();
  const chapterFilter = searchParams.get('chapter');

  const filteredExercises = chapterFilter
    ? EXERCISES.filter(ex => ex.chapter === parseInt(chapterFilter))
    : EXERCISES;

  return (
    <div className="min-h-screen bg-gray-50 dark:bg-gray-900">
      <div className="max-w-5xl mx-auto px-4 py-8">
        {/* Header */}
        <div className="mb-8">
          <Link to="/" className="text-blue-600 dark:text-blue-400 hover:underline">
            ← Retour à l'accueil
          </Link>
          <h1 className="text-3xl font-bold text-gray-900 dark:text-white mt-4">
            Exercices
          </h1>
          <p className="text-gray-600 dark:text-gray-400 mt-2">
            {filteredExercises.length} exercice{filteredExercises.length > 1 ? 's' : ''} disponible{filteredExercises.length > 1 ? 's' : ''}
            {chapterFilter && ` pour le chapitre ${chapterFilter}`}
          </p>
        </div>

        {/* Exercises List */}
        <div className="space-y-6">
          {filteredExercises.map(exercise => (
            <Exercise
              key={exercise.id}
              id={exercise.id}
              title={exercise.title}
              description={exercise.description}
              starterCode={exercise.starterCode}
              hints={exercise.hints}
              solution={exercise.solution}
            />
          ))}
        </div>

        {filteredExercises.length === 0 && (
          <div className="text-center py-12">
            <p className="text-gray-600 dark:text-gray-400">
              Aucun exercice trouvé pour ce chapitre.
            </p>
            <Link
              to="/exercises"
              className="text-blue-600 dark:text-blue-400 hover:underline mt-2 inline-block"
            >
              Voir tous les exercices
            </Link>
          </div>
        )}
      </div>
    </div>
  );
}
