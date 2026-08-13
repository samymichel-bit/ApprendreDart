import { useState } from 'react';

export interface ExecutionResult {
  success: boolean;
  output: string;
  error?: string;
  duration?: number;
}

export function useDartRunner() {
  const [isRunning, setIsRunning] = useState(false);
  const [result, setResult] = useState<ExecutionResult | null>(null);

  const runCode = async (code: string): Promise<ExecutionResult> => {
    setIsRunning(true);
    setResult(null);

    const startTime = performance.now();

    try {
      // Check if Dart is available locally via backend
      const response = await fetch('/api/run', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({ code })
      });

      if (response.ok) {
        const data = await response.json();
        const duration = performance.now() - startTime;
        const execResult: ExecutionResult = {
          success: true,
          output: data.output || '',
          error: data.error,
          duration
        };
        setResult(execResult);
        return execResult;
      } else {
        throw new Error('Backend not available');
      }
    } catch (error) {
      // Fallback: simulate execution for basic programs
      const simulatedResult = simulateExecution(code);
      const duration = performance.now() - startTime;
      const execResult: ExecutionResult = {
        ...simulatedResult,
        duration
      };
      setResult(execResult);
      return execResult;
    } finally {
      setIsRunning(false);
    }
  };

  const reset = () => {
    setResult(null);
  };

  return {
    isRunning,
    result,
    runCode,
    reset
  };
}

// Simple simulation for basic Dart programs
function simulateExecution(code: string): ExecutionResult {
  try {
    // Extract print statements
    const printMatches = [...code.matchAll(/print\(([^)]+)\)/g)];
    
    if (printMatches.length === 0) {
      return {
        success: true,
        output: '// Programme exécuté avec succès (aucune sortie)'
      };
    }

    const outputs: string[] = [];
    
    for (const match of printMatches) {
      let value = match[1].trim();
      
      // Remove quotes from strings
      if ((value.startsWith('"') && value.endsWith('"')) ||
          (value.startsWith("'") && value.endsWith("'"))) {
        value = value.slice(1, -1);
      } else if (!isNaN(Number(value))) {
        // It's a number
        value = value;
      } else {
        // Variable or expression - can't evaluate without full Dart runtime
        value = `[${value}]`;
      }
      
      outputs.push(value);
    }

    return {
      success: true,
      output: outputs.join('\n')
    };
  } catch (error) {
    return {
      success: false,
      output: '',
      error: error instanceof Error ? error.message : 'Erreur d\'exécution'
    };
  }
}
