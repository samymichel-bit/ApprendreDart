import { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { useProgress } from '../utils/progress';

interface Chapter {
  id: number;
  title: string;
  level: string;
}

const CHAPTERS: Chapter[] = [
  { id: 1, title: 'Introduction à Dart', level: 'NIVEAU 0' },
  { id: 2, title: 'Installation et configuration', level: 'NIVEAU 0' },
  { id: 3, title: 'Premier programme', level: 'NIVEAU 0' },
  { id: 4, title: 'Variables et types', level: 'NIVEAU 1' },
  { id: 5, title: 'Opérateurs', level: 'NIVEAU 1' },
  { id: 6, title: 'Conditions', level: 'NIVEAU 1' },
  { id: 7, title: 'Boucles', level: 'NIVEAU 1' },
  { id: 8, title: 'Fonctions', level: 'NIVEAU 2' },
  { id: 9, title: 'Collections', level: 'NIVEAU 2' },
  { id: 10, title: 'Strings', level: 'NIVEAU 2' },
  { id: 11, title: 'Null Safety', level: 'NIVEAU 2' },
  { id: 12, title: 'Classes et objets', level: 'NIVEAU 3' },
  { id: 13, title: 'Héritage et polymorphisme', level: 'NIVEAU 3' },
  { id: 14, title: 'Interfaces et mixins', level: 'NIVEAU 3' },
  { id: 15, title: 'Generics', level: 'NIVEAU 4' },
  { id: 16, title: 'Extensions', level: 'NIVEAU 4' },
  { id: 17, title: 'Enums, Records et Patterns', level: 'NIVEAU 4' },
  { id: 18, title: 'Future et async/await', level: 'NIVEAU 5' },
  { id: 19, title: 'Stream', level: 'NIVEAU 5' },
  { id: 20, title: 'Exceptions', level: 'NIVEAU 6' },
  { id: 21, title: 'Fichiers', level: 'NIVEAU 7' },
  { id: 22, title: 'JSON', level: 'NIVEAU 8' },
  { id: 23, title: 'Packages', level: 'NIVEAU 9' },
  { id: 24, title: 'Tests', level: 'NIVEAU 10' },
  { id: 25, title: 'Bonnes pratiques', level: 'NIVEAU 11' },
  { id: 26, title: 'Debugging', level: 'NIVEAU 12' },
  { id: 27, title: 'Algorithmes', level: 'NIVEAU 12' },
  { id: 28, title: 'Projets', level: 'NIVEAU 12' }
];

export function CourseList() {
  const { progress } = useProgress();
  const [_courseContent, setCourseContent] = useState<string>('');
  
  useEffect(() => {
    fetch(`${import.meta.env.BASE_URL}cours_dart_complet.md`)
      .then(res => res.text())
      .then(text => setCourseContent(text))
      .catch(err => console.error('Failed to load course:', err));
  }, []);


  const groupedChapters = CHAPTERS.reduce((acc, chapter) => {
    if (!acc[chapter.level]) {
      acc[chapter.level] = [];
    }
    acc[chapter.level].push(chapter);
    return acc;
  }, {} as Record<string, Chapter[]>);

  return (
    <div className="min-h-screen bg-gray-50 dark:bg-gray-900">
      <div className="max-w-4xl mx-auto px-4 py-8">
        <div className="mb-8">
          <Link to="/" className="text-blue-600 dark:text-blue-400 hover:underline">
            ← Retour à l'accueil
          </Link>
          <h1 className="text-3xl font-bold text-gray-900 dark:text-white mt-4">
            Cours Dart Complet
          </h1>
          <p className="text-gray-600 dark:text-gray-400 mt-2">
            {CHAPTERS.length} chapitres pour maîtriser Dart
          </p>
        </div>

        {Object.entries(groupedChapters).map(([level, chapters]) => (
          <div key={level} className="mb-8">
            <h2 className="text-xl font-bold text-gray-800 dark:text-gray-200 mb-4">
              {level}
            </h2>
            <div className="space-y-3">
              {chapters.map(chapter => {
                const isCompleted = progress.completedChapters.includes(chapter.id);
                const isCurrent = progress.currentChapter === chapter.id;
                
                return (
                  <Link
                    key={chapter.id}
                    to={`/course/${chapter.id}`}
                    className={`block p-4 rounded-lg border transition-all ${
                      isCompleted
                        ? 'bg-green-50 dark:bg-green-900/20 border-green-200 dark:border-green-800'
                        : isCurrent
                        ? 'bg-blue-50 dark:bg-blue-900/20 border-blue-200 dark:border-blue-800'
                        : 'bg-white dark:bg-gray-800 border-gray-200 dark:border-gray-700 hover:border-blue-300 dark:hover:border-blue-700'
                    }`}
                  >
                    <div className="flex items-center justify-between">
                      <div>
                        <h3 className="font-semibold text-gray-900 dark:text-white">
                          Chapitre {chapter.id}: {chapter.title}
                        </h3>
                        <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">
                          {chapter.level}
                        </p>
                      </div>
                      {isCompleted && (
                        <span className="text-green-600 dark:text-green-400 text-xl">
                          ✓
                        </span>
                      )}
                      {isCurrent && !isCompleted && (
                        <span className="text-blue-600 dark:text-blue-400 text-sm font-medium">
                          En cours
                        </span>
                      )}
                    </div>
                  </Link>
                );
              })}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
