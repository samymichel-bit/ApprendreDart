import { useState, useEffect } from 'react';
import { useParams, Link } from 'react-router-dom';
import { marked } from 'marked';
import { useProgress } from '../utils/progress';

const CHAPTERS = [
  { id: 1, title: 'Introduction à Dart' },
  { id: 2, title: 'Installation et configuration' },
  { id: 3, title: 'Premier programme' },
  { id: 4, title: 'Variables et types' },
  { id: 5, title: 'Opérateurs' },
  { id: 6, title: 'Conditions' },
  { id: 7, title: 'Boucles' },
  { id: 8, title: 'Fonctions' },
  { id: 9, title: 'Collections' },
  { id: 10, title: 'Strings' },
  { id: 11, title: 'Null Safety' },
  { id: 12, title: 'Classes et objets' },
  { id: 13, title: 'Héritage et polymorphisme' },
  { id: 14, title: 'Interfaces et mixins' },
  { id: 15, title: 'Generics' },
  { id: 16, title: 'Extensions' },
  { id: 17, title: 'Enums, Records et Patterns' },
  { id: 18, title: 'Future et async/await' },
  { id: 19, title: 'Stream' },
  { id: 20, title: 'Exceptions' },
  { id: 21, title: 'Fichiers' },
  { id: 22, title: 'JSON' },
  { id: 23, title: 'Packages' },
  { id: 24, title: 'Tests' },
  { id: 25, title: 'Bonnes pratiques' },
  { id: 26, title: 'Debugging' },
  { id: 27, title: 'Algorithmes' },
  { id: 28, title: 'Projets' }
];

export function ChapterView() {
  const { chapterId } = useParams<{ chapterId: string }>();
  const { completeChapter, progress } = useProgress();
  const [_content, setContent] = useState<string>('');
  const [htmlContent, setHtmlContent] = useState<string>('');
  const id = chapterId ? parseInt(chapterId) : 1;

  useEffect(() => {
    fetch(`${import.meta.env.BASE_URL}cours_dart_complet.md`)
      .then(res => res.text())
      .then(text => {
        // Extract chapter content
        const chapterRegex = new RegExp(
          `(## Chapitre ${id}: [^\\n]+\\n[\\s\\S]*?)(?=## Chapitre \\d+:|$)`,
          'g'
        );
        const match = chapterRegex.exec(text);
        if (match) {
          setContent(match[1]);
          setHtmlContent(marked.parse(match[1]) as string);
        }
      })
      .catch(err => console.error('Failed to load chapter:', err));
  }, [id]);

  const handleComplete = () => {
    completeChapter(id);
    alert('Chapitre marqué comme terminé !');
  };

  const currentChapter = CHAPTERS.find(c => c.id === id);

  return (
    <div className="min-h-screen bg-gray-50 dark:bg-gray-900">
      <div className="max-w-4xl mx-auto px-4 py-8">
        {/* Navigation */}
        <div className="mb-6 flex items-center justify-between">
          <Link to="/course" className="text-blue-600 dark:text-blue-400 hover:underline">
            ← Tous les chapitres
          </Link>
          <div className="flex gap-4">
            {id > 1 && (
              <Link
                to={`/course/${id - 1}`}
                className="text-gray-600 dark:text-gray-400 hover:text-blue-600 dark:hover:text-blue-400"
              >
                ← Précédent
              </Link>
            )}
            {id < 28 && (
              <Link
                to={`/course/${id + 1}`}
                className="text-gray-600 dark:text-gray-400 hover:text-blue-600 dark:hover:text-blue-400"
              >
                Suivant →
              </Link>
            )}
          </div>
        </div>

        {/* Chapter Header */}
        <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6 mb-6">
          <h1 className="text-2xl font-bold text-gray-900 dark:text-white">
            Chapitre {id}: {currentChapter?.title}
          </h1>
          {progress.completedChapters.includes(id) && (
            <span className="inline-block mt-2 px-3 py-1 bg-green-100 dark:bg-green-900/30 text-green-700 dark:text-green-400 rounded-full text-sm font-medium">
              ✓ Terminé
            </span>
          )}
        </div>

        {/* Chapter Content */}
        <div
          className="bg-white dark:bg-gray-800 rounded-lg shadow p-6 mb-6 prose dark:prose-invert max-w-none"
          dangerouslySetInnerHTML={{ __html: htmlContent }}
        />

        {/* Actions */}
        <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6 mb-6">
          <h2 className="text-xl font-bold text-gray-900 dark:text-white mb-4">
            Actions
          </h2>
          <div className="flex gap-4">
            {!progress.completedChapters.includes(id) && (
              <button
                onClick={handleComplete}
                className="px-6 py-3 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors"
              >
                ✓ Marquer comme terminé
              </button>
            )}
            <Link
              to={`/exercises?chapter=${id}`}
              className="px-6 py-3 bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-medium transition-colors"
            >
              💪 Faire les exercices
            </Link>
          </div>
        </div>

        {/* Navigation bas de page */}
        <div className="flex justify-between">
          {id > 1 ? (
            <Link
              to={`/course/${id - 1}`}
              className="px-4 py-2 text-gray-600 dark:text-gray-400 hover:text-blue-600 dark:hover:text-blue-400"
            >
              ← Chapitre précédent
            </Link>
          ) : (
            <div />
          )}
          {id < 28 && (
            <Link
              to={`/course/${id + 1}`}
              className="px-4 py-2 text-gray-600 dark:text-gray-400 hover:text-blue-600 dark:hover:text-blue-400"
            >
              Chapitre suivant →
            </Link>
          )}
        </div>
      </div>

      <style>{`
        .prose h1 { font-size: 1.5em; font-weight: bold; margin: 1em 0 0.5em; }
        .prose h2 { font-size: 1.25em; font-weight: bold; margin: 1em 0 0.5em; }
        .prose h3 { font-size: 1.1em; font-weight: bold; margin: 1em 0 0.5em; }
        .prose p { margin: 0.75em 0; line-height: 1.7; }
        .prose code { background: #f3f4f6; padding: 0.2em 0.4em; border-radius: 0.25em; font-size: 0.9em; }
        .dark .prose code { background: #374151; }
        .prose pre { background: #1f2937; color: #f9fafb; padding: 1em; border-radius: 0.5em; overflow-x: auto; margin: 1em 0; }
        .prose pre code { background: transparent; padding: 0; }
        .prose ul, .prose ol { margin: 0.75em 0; padding-left: 1.5em; }
        .prose li { margin: 0.5em 0; }
        .prose blockquote { border-left: 4px solid #3b82f6; padding-left: 1em; margin: 1em 0; color: #6b7280; }
        .dark .prose blockquote { color: #9ca3af; }
        .prose a { color: #3b82f6; text-decoration: underline; }
        .prose table { border-collapse: collapse; width: 100%; margin: 1em 0; }
        .prose th, .prose td { border: 1px solid #e5e7eb; padding: 0.5em; text-align: left; }
        .dark .prose th, .dark .prose td { border-color: #4b5563; }
        .prose th { background: #f9fafb; font-weight: bold; }
        .dark .prose th { background: #374151; }
      `}</style>
    </div>
  );
}
