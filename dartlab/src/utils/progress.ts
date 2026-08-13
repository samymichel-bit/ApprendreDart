import { useState, useEffect } from 'react';

export interface Progress {
  completedChapters: number[];
  completedExercises: string[];
  currentChapter: number;
  lastActivity: Date;
}

const PROGRESS_KEY = 'dartlab_progress';

export function useProgress() {
  const [progress, setProgress] = useState<Progress>({
    completedChapters: [],
    completedExercises: [],
    currentChapter: 1,
    lastActivity: new Date()
  });

  useEffect(() => {
    const saved = localStorage.getItem(PROGRESS_KEY);
    if (saved) {
      try {
        const parsed = JSON.parse(saved);
        setProgress({
          ...parsed,
          lastActivity: new Date(parsed.lastActivity)
        });
      } catch (e) {
        console.error('Failed to load progress:', e);
      }
    }
  }, []);

  const updateProgress = (updates: Partial<Progress>) => {
    const newProgress = {
      ...progress,
      ...updates,
      lastActivity: new Date()
    };
    setProgress(newProgress);
    localStorage.setItem(PROGRESS_KEY, JSON.stringify(newProgress));
  };

  const completeExercise = (exerciseId: string) => {
    if (!progress.completedExercises.includes(exerciseId)) {
      updateProgress({
        completedExercises: [...progress.completedExercises, exerciseId]
      });
    }
  };

  const completeChapter = (chapterId: number) => {
    if (!progress.completedChapters.includes(chapterId)) {
      updateProgress({
        completedChapters: [...progress.completedChapters, chapterId],
        currentChapter: Math.max(progress.currentChapter, chapterId + 1)
      });
    }
  };

  const resetProgress = () => {
    const initial: Progress = {
      completedChapters: [],
      completedExercises: [],
      currentChapter: 1,
      lastActivity: new Date()
    };
    setProgress(initial);
    localStorage.setItem(PROGRESS_KEY, JSON.stringify(initial));
  };

  return {
    progress,
    updateProgress,
    completeExercise,
    completeChapter,
    resetProgress
  };
}
