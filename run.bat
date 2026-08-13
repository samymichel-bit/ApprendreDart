@echo off
REM Script de lancement rapide de DartLab pour Windows
REM Ce script lance directement le serveur de développement

echo ==========================================
echo    🚀 Lancement de DartLab
echo ==========================================
echo.

if exist "dartlab" (
    cd dartlab
    call npm run dev
) else (
    echo [ERREUR] Répertoire dartlab non trouvé.
    pause
    exit /b 1
)
