import { marked } from 'marked';

export interface Chapter {
  id: number;
  title: string;
  level: string;
  content: string;
  exercises?: Exercise[];
  quiz?: QuizQuestion[];
}

export interface Exercise {
  id: string;
  title: string;
  difficulty: 'facile' | 'moyen' | 'difficile';
  description: string;
  starterCode: string;
  solution?: string;
  hints?: string[];
  tests?: Test[];
}

export interface Test {
  name: string;
  input?: string;
  expectedOutput?: string;
  expectedValue?: any;
}

export interface QuizQuestion {
  id: string;
  question: string;
  type: 'qcm' | 'vrai-faux' | 'prediction';
  options?: string[];
  correctAnswer: string | string[];
  explanation: string;
}

export function parseCourse(markdown: string): Chapter[] {
  const chapters: Chapter[] = [];
  
  // Split by "## Chapitre X:" pattern
  const chapterRegex = /## (Chapitre \d+): ([^\n]+)\n/g;
  const levelRegex = /### (NIVEAU \d+)/g;
  
  let currentLevel = '';
  let matches = [...markdown.matchAll(chapterRegex)];
  let levelMatches = [...markdown.matchAll(levelRegex)];
  
  // Process each chapter
  for (let i = 0; i < matches.length; i++) {
    const match = matches[i];
    const nextMatch = matches[i + 1];
    
    // Find the level for this chapter
    for (const levelMatch of levelMatches) {
      if (levelMatch.index! < match.index!) {
        currentLevel = levelMatch[1];
      }
    }
    
    const chapterId = parseInt(match[1].replace('Chapitre ', ''));
    const chapterTitle = match[2].trim();
    
    // Extract content between this chapter and the next
    const startIdx = match.index!;
    const endIdx = nextMatch ? nextMatch.index! : markdown.length;
    const content = markdown.slice(startIdx, endIdx);
    
    // Parse exercises from content
    const exercises = parseExercises(content, chapterId);
    
    // Parse quiz from content
    const quiz = parseQuiz(content, chapterId);
    
    chapters.push({
      id: chapterId,
      title: chapterTitle,
      level: currentLevel,
      content: content,
      exercises,
      quiz
    });
  }
  
  return chapters;
}

function parseExercises(content: string, chapterId: number): Exercise[] {
  const exercises: Exercise[] = [];
  const exerciseRegex = /### Exercice (\d+): ([^\n]+)\n([\s\S]*?)(?=### Exercice \d+:|##|$)/g;
  
  let match;
  while ((match = exerciseRegex.exec(content)) !== null) {
    const exId = match[1];
    const title = match[2].trim();
    const exContent = match[3];
    
    // Extract description
    const description = exContent.split('\n').filter(line => 
      !line.startsWith('```') && 
      !line.includes('void main') &&
      line.trim().length > 0
    ).slice(0, 5).join('\n');
    
    // Extract starter code
    const codeMatch = exContent.match(/```dart\n([\s\S]*?)\n```/);
    const starterCode = codeMatch ? codeMatch[1].trim() : '// Écrivez votre code ici\nvoid main() {\n  // TODO\n}';
    
    // Extract hints
    const hints: string[] = [];
    const hintsMatch = exContent.match(/Indice \d+: ([^\n]+)/g);
    if (hintsMatch) {
      hints.push(...hintsMatch.map(h => h.replace('Indice \\d+: ', '')));
    }
    
    exercises.push({
      id: `ch${chapterId}-ex${exId}`,
      title,
      difficulty: 'moyen',
      description,
      starterCode,
      hints: hints.length > 0 ? hints : undefined
    });
  }
  
  return exercises;
}

function parseQuiz(_content: string, _chapterId: number): QuizQuestion[] {
  const questions: QuizQuestion[] = [];
  // Simple quiz parser - can be enhanced
  return questions;
}

export function getRenderedContent(markdown: string): string {
  return marked.parse(markdown) as string;
}
