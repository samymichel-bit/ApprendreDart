import { Link } from 'react-router-dom';
import { useProgress } from '../utils/progress';

export function Dashboard() {
  const { progress } = useProgress();

  const stats = {
    totalChapters: 28,
    completedChapters: progress.completedChapters.length,
    completedExercises: progress.completedExercises.length,
    progressPercent: Math.round((progress.completedChapters.length / 28) * 100)
  };

  return (
    <div className="min-h-screen bg-gray-50 dark:bg-gray-900">
      <div className="max-w-7xl mx-auto px-4 py-8">
        {/* Header */}
        <div className="mb-8">
          <h1 className="text-3xl font-bold text-gray-900 dark:text-white mb-2">
            Bienvenue sur DartLab
          </h1>
          <p className="text-gray-600 dark:text-gray-400">
            Apprenez Dart en pratiquant réellement
          </p>
        </div>

        {/* Stats Cards */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6">
            <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Progression</div>
            <div className="text-2xl font-bold text-blue-600 dark:text-blue-400">
              {stats.progressPercent}%
            </div>
          </div>
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6">
            <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Chapitres</div>
            <div className="text-2xl font-bold text-green-600 dark:text-green-400">
              {stats.completedChapters}/{stats.totalChapters}
            </div>
          </div>
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6">
            <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Exercices</div>
            <div className="text-2xl font-bold text-purple-600 dark:text-purple-400">
              {stats.completedExercises}
            </div>
          </div>
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6">
            <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Dernière activité</div>
            <div className="text-lg font-semibold text-gray-900 dark:text-white">
              {progress.lastActivity.toLocaleDateString('fr-FR')}
            </div>
          </div>
        </div>

        {/* Main Actions */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
          <Link
            to="/course"
            className="block bg-gradient-to-r from-blue-500 to-blue-600 hover:from-blue-600 hover:to-blue-700 text-white rounded-lg shadow-lg p-6 transition-all transform hover:scale-105"
          >
            <h2 className="text-xl font-bold mb-2">📚 Continuer le cours</h2>
            <p className="opacity-90">
              Chapitre {progress.currentChapter}: Reprenez où vous vous êtes arrêté
            </p>
          </Link>

          <Link
            to="/exercises"
            className="block bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white rounded-lg shadow-lg p-6 transition-all transform hover:scale-105"
          >
            <h2 className="text-xl font-bold mb-2">💪 S'entraîner</h2>
            <p className="opacity-90">
              Exercices et challenges pour renforcer vos compétences
            </p>
          </Link>
        </div>

        {/* Recent Activity */}
        <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6">
          <h2 className="text-xl font-bold text-gray-900 dark:text-white mb-4">
            Prochaines étapes
          </h2>
          <div className="space-y-3">
            {progress.currentChapter <= 28 ? (
              <div className="flex items-center justify-between p-3 bg-gray-50 dark:bg-gray-700 rounded">
                <span className="text-gray-700 dark:text-gray-300">
                  Chapitre {progress.currentChapter}
                </span>
                <Link
                  to={`/course/${progress.currentChapter}`}
                  className="text-blue-600 dark:text-blue-400 hover:underline"
                >
                  Commencer →
                </Link>
              </div>
            ) : (
              <div className="text-green-600 dark:text-green-400">
                🎉 Félicitations ! Vous avez terminé tous les chapitres !
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
