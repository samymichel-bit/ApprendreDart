@echo off
REM Script d'installation et de lancement de DartLab pour Windows
REM Ce script installe les dépendances et lance l'application

echo ==========================================
echo    🚀 Installation de DartLab
echo ==========================================
echo.

REM Vérifier Node.js
echo [INFO] Vérification de Node.js...
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Node.js n'est pas installé. Veuillez installer Node.js (v18+ recommandé).
    echo Téléchargement: https://nodejs.org/
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo [INFO] Node.js version: %NODE_VERSION%

REM Vérifier npm
where npm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] npm n'est pas installé.
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('npm -v') do set NPM_VERSION=%%i
echo [INFO] npm version: %NPM_VERSION%

REM Vérifier Dart SDK
echo [INFO] Vérification de Dart SDK...
where dart >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    for /f "tokens=*" %%i in ('dart --version') do set DART_VERSION=%%i
    echo [SUCCESS] Dart SDK détecté: %DART_VERSION%
) else (
    echo [WARNING] Dart SDK non détecté. Certaines fonctionnalités pourraient être limitées.
    echo Pour une expérience complète, installez Dart SDK:
    echo   Téléchargez depuis: https://dart.dev/get-dart
    echo.
)

REM Installer les dépendances frontend
if exist "dartlab" (
    echo [INFO] Installation des dépendances frontend...
    cd dartlab
    call npm install
    if %ERRORLEVEL% EQU 0 (
        echo [SUCCESS] Dépendances frontend installées avec succès
    ) else (
        echo [ERREUR] Échec de l'installation des dépendances
        cd ..
        pause
        exit /b 1
    )
    cd ..
) else (
    echo [ERREUR] Répertoire dartlab non trouvé.
    pause
    exit /b 1
)

REM Vérifier la structure du projet
echo.
echo [INFO] Structure du projet:
echo ----------------------------------------
if exist "dartlab" echo 📁 dartlab/ - Application React
if exist "cours_dart_complet.md" echo 📄 cours_dart_complet.md - Cours complet Dart
if exist "README.md" echo 📄 README.md - Documentation
echo ----------------------------------------

echo.
echo ==========================================
echo    🎯 Prêt à lancer DartLab !
echo ==========================================
echo.
echo Commandes disponibles:
echo.
echo   setup.bat          - Installer les dépendances
echo   run.bat            - Lancer le serveur de développement
echo   npm run build      - Construire pour la production
echo.
echo Pour lancer l'application maintenant:
echo.
echo   run.bat
echo.
echo Ou manuellement:
echo   cd dartlab ^&^& npm run dev
echo.

echo [SUCCESS] Installation terminée !
echo.
echo 📖 Pour plus d'informations, consultez README.md
echo 🌐 Ouvrez votre navigateur sur http://localhost:5173 (après lancement)
echo.
pause
