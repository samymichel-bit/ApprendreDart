#!/bin/bash

# Script d'installation et de lancement de DartLab
# Ce script installe les dépendances et lance l'application

set -e  # Arrêter en cas d'erreur

echo "=========================================="
echo "   🚀 Installation de DartLab"
echo "=========================================="
echo ""

# Couleurs pour les messages
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Fonction pour afficher les messages
info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

success() {
    echo -e "${GREEN}✅ $1${NC}"
}

warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

error() {
    echo -e "${RED}❌ $1${NC}"
    exit 1
}

# Vérifier Node.js
info "Vérification de Node.js..."
if ! command -v node &> /dev/null; then
    error "Node.js n'est pas installé. Veuillez installer Node.js (v18+ recommandé)."
    echo "Téléchargement: https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node -v)
info "Node.js version: $NODE_VERSION"

# Vérifier npm
if ! command -v npm &> /dev/null; then
    error "npm n'est pas installé."
    exit 1
fi

NPM_VERSION=$(npm -v)
info "npm version: $NPM_VERSION"

# Vérifier Dart SDK (optionnel mais recommandé)
info "Vérification de Dart SDK..."
if command -v dart &> /dev/null; then
    DART_VERSION=$(dart --version)
    success "Dart SDK détecté: $DART_VERSION"
else
    warning "Dart SDK non détecté. Certaines fonctionnalités pourraient être limitées."
    echo "Pour une expérience complète, installez Dart SDK:"
    echo "  macOS: brew install dart"
    echo "  Windows: choco install dart-sdk"
    echo "  Linux: sudo apt-get install dart"
    echo "  Ou téléchargez depuis: https://dart.dev/get-dart"
    echo ""
fi

# Installer les dépendances frontend
info "Installation des dépendances frontend..."
cd dartlab
npm install
success "Dépendances frontend installées avec succès"
cd ..

# Vérifier la structure du projet
echo ""
info "Structure du projet:"
echo "----------------------------------------"
echo "📁 dartlab/ - Application React"
echo "   ├── src/ - Code source"
echo "   ├── public/ - Fichiers statiques"
echo "   └── package.json - Dépendances"
if [ -f "cours_dart_complet.md" ]; then
    echo "📄 cours_dart_complet.md - Cours complet Dart"
fi
if [ -f "README.md" ]; then
    echo "📄 README.md - Documentation"
fi
echo "----------------------------------------"

# Lancer l'application
echo ""
echo "=========================================="
echo "   🎯 Prêt à lancer DartLab !"
echo "=========================================="
echo ""
echo "Commandes disponibles:"
echo ""
echo "  ./run.sh ou npm run dev          - Lancer le serveur de développement"
echo "  npm run build                    - Construire pour la production"
echo "  npm run preview                  - Prévisualiser la build production"
echo "  npm run lint                     - Vérifier le code avec ESLint"
echo ""
echo "Pour lancer l'application maintenant:"
echo ""
echo "  cd dartlab && npm run dev"
echo ""
echo "Ou utilisez le script run.sh:"
echo ""
echo "  ./run.sh"
echo ""

success "Installation terminée !"
echo ""
echo "📖 Pour plus d'informations, consultez README.md"
echo "🌐 Ouvrez votre navigateur sur http://localhost:5173 (après lancement)"
echo ""
