import { useState } from 'react';
import Editor from '@monaco-editor/react';
import { useDartRunner } from '../utils/dartRunner';

interface ExerciseProps {
  id: string;
  title: string;
  description: string;
  starterCode: string;
  hints?: string[];
  solution?: string;
}

export function Exercise({ title, description, starterCode, hints, solution }: ExerciseProps) {
  const [code, setCode] = useState(starterCode);
  const [currentHint, setCurrentHint] = useState(0);
  const [showSolution, setShowSolution] = useState(false);
  const { isRunning, result, runCode, reset } = useDartRunner();

  const handleRun = async () => {
    await runCode(code);
  };

  return (
    <div className="bg-white dark:bg-gray-800 rounded-lg shadow p-6 mb-6">
      <h3 className="text-xl font-bold text-gray-900 dark:text-white mb-4">
        {title}
      </h3>

      <div className="prose dark:prose-invert max-w-none mb-6">
        <p>{description}</p>
      </div>

      {/* Code Editor */}
      <div className="mb-4 border border-gray-200 dark:border-gray-700 rounded-lg overflow-hidden">
        <Editor
          height="300px"
          language="dart"
          value={code}
          onChange={(value) => setCode(value || '')}
          theme="vs-dark"
          options={{
            minimap: { enabled: false },
            fontSize: 14,
            lineNumbers: 'on',
            scrollBeyondLastLine: false,
            automaticLayout: true,
          }}
        />
      </div>

      {/* Actions */}
      <div className="flex gap-3 mb-6">
        <button
          onClick={handleRun}
          disabled={isRunning}
          className="px-4 py-2 bg-blue-600 hover:bg-blue-700 disabled:bg-blue-400 text-white rounded-lg font-medium transition-colors"
        >
          {isRunning ? 'Exécution...' : '▶ Exécuter'}
        </button>
        <button
          onClick={reset}
          className="px-4 py-2 bg-gray-600 hover:bg-gray-700 text-white rounded-lg font-medium transition-colors"
        >
          ↺ Réinitialiser
        </button>
      </div>

      {/* Results */}
      {result && (
        <div className={`mb-6 p-4 rounded-lg ${
          result.success 
            ? 'bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800' 
            : 'bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800'
        }`}>
          <h4 className="font-bold mb-2">
            {result.success ? '✓ Succès' : '✗ Erreur'}
          </h4>
          {result.output && (
            <pre className="bg-gray-100 dark:bg-gray-900 p-3 rounded text-sm overflow-auto">
              {result.output}
            </pre>
          )}
          {result.error && (
            <pre className="bg-red-100 dark:bg-red-900/30 p-3 rounded text-sm text-red-700 dark:text-red-400 overflow-auto">
              {result.error}
            </pre>
          )}
          {result.duration && (
            <p className="text-xs text-gray-500 mt-2">
              Temps d'exécution: {result.duration.toFixed(2)}ms
            </p>
          )}
        </div>
      )}

      {/* Hints */}
      {hints && hints.length > 0 && !showSolution && (
        <div className="mb-6">
          <button
            onClick={() => setCurrentHint(Math.min(currentHint + 1, hints.length))}
            className="text-yellow-600 dark:text-yellow-400 hover:underline text-sm font-medium"
          >
            💡 Besoin d'aide ? (Indice {currentHint + 1}/{hints.length})
          </button>
          {currentHint < hints.length && (
            <div className="mt-2 p-3 bg-yellow-50 dark:bg-yellow-900/20 border border-yellow-200 dark:border-yellow-800 rounded text-sm">
              {hints[currentHint]}
            </div>
          )}
        </div>
      )}

      {/* Solution */}
      <div>
        {!showSolution ? (
          <button
            onClick={() => setShowSolution(true)}
            className="text-gray-600 dark:text-gray-400 hover:text-blue-600 dark:hover:text-blue-400 text-sm"
          >
            Voir la solution
          </button>
        ) : (
          <div className="p-4 bg-gray-50 dark:bg-gray-900 rounded-lg border border-gray-200 dark:border-gray-700">
            <h4 className="font-bold text-gray-900 dark:text-white mb-2">Solution</h4>
            <pre className="bg-gray-100 dark:bg-gray-800 p-3 rounded text-sm overflow-auto">
              <code className="language-dart">{solution || '// Solution non disponible'}</code>
            </pre>
          </div>
        )}
      </div>
    </div>
  );
}
