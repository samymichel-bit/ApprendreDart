import { useState } from 'react';

export interface ExecutionResult {
  success: boolean;
  output: string;
  error?: string;
  duration?: number;
  instructions?: string;
}

export function useDartRunner() {
  const [isRunning, setIsRunning] = useState(false);
  const [result, setResult] = useState<ExecutionResult | null>(null);

  const runCode = async (code: string): Promise<ExecutionResult> => {
    setIsRunning(true);
    setResult(null);

    const startTime = performance.now();

    try {
      // Try to execute via local backend first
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
      }
    } catch (error) {
      console.log('Backend not available, using simulation');
    }
    
    // Fallback: simulate execution with enhanced Dart-like behavior
    const simulatedResult = simulateExecution(code);
    const duration = performance.now() - startTime;
    const execResult: ExecutionResult = {
      ...simulatedResult,
      duration,
      instructions: !simulatedResult.error 
        ? `Pour exécuter ce code réellement:\n\n` +
          `1. Installez Dart SDK: https://dart.dev/get-dart\n` +
          `2. Créez un fichier main.dart\n` +
          `3. Collez votre code\n` +
          `4. Exécutez: dart run main.dart\n\n` +
          `Ou utilisez DartPad: https://dartpad.dev/`
        : undefined
    };
    setResult(execResult);
    return execResult;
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

// Enhanced simulation for Dart programs
function simulateExecution(code: string): ExecutionResult {
  try {
    // Check for basic syntax errors
    if (!code.includes('void main()')) {
      return {
        success: false,
        output: '',
        error: "Erreur: Le programme doit contenir une fonction 'void main()'"
      };
    }

    // Check for unmatched braces
    const openBraces = (code.match(/{/g) || []).length;
    const closeBraces = (code.match(/}/g) || []).length;
    if (openBraces !== closeBraces) {
      return {
        success: false,
        output: '',
        error: `Erreur de syntaxe: ${openBraces} '{' mais ${closeBraces} '}'`
      };
    }

    // Extract and evaluate print statements
    const printMatches = [...code.matchAll(/print\s*\(\s*([^)]+)\s*\)/g)];
    
    if (printMatches.length === 0) {
      return {
        success: true,
        output: '// Programme exécuté avec succès (aucune sortie)'
      };
    }

    const outputs: string[] = [];
    
    for (const match of printMatches) {
      let value = match[1].trim();
      
      // Handle string literals
      if ((value.startsWith('"') && value.endsWith('"')) ||
          (value.startsWith("'") && value.endsWith("'"))) {
        value = value.slice(1, -1);
      } 
      // Handle string interpolation
      else if (value.includes('$')) {
        value = value.replace(/\$\{?(\w+)\}?/g, '[variable: $1]');
      }
      // Handle numbers
      else if (!isNaN(Number(value))) {
        value = value;
      }
      // Handle simple arithmetic
      else if (/^\d+\s*[\+\-\*\/]\s*\d+$/.test(value)) {
        try {
          // Safe evaluation of simple arithmetic
          const result = Function('"use strict";return (' + value + ')')();
          value = String(result);
        } catch {
          value = `[${value}]`;
        }
      }
      // Handle boolean expressions
      else if (['true', 'false'].includes(value.toLowerCase())) {
        value = value.toLowerCase();
      }
      // Handle variables - try to extract from code
      else {
        const varMatch = code.match(new RegExp(`var\\s+${value}\\s*=\\s*([^;]+)`));
        if (varMatch) {
          let varValue = varMatch[1].trim();
          if ((varValue.startsWith('"') && varValue.endsWith('"')) ||
              (varValue.startsWith("'") && varValue.endsWith("'"))) {
            value = varValue.slice(1, -1);
          } else if (!isNaN(Number(varValue))) {
            value = varValue;
          } else {
            value = `[${value} = ${varValue}]`;
          }
        } else {
          value = `[${value}]`;
        }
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
      error: `Erreur d'exécution: ${(error as Error).message}`
    };
  }
}
