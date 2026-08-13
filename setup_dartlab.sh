#!/bin/bash

# DartLab - Script d'installation et de lancement
# Ce script récupère le projet depuis Git et installe toutes les dépendances

set -e

echo "🚀 Installation de DartLab..."

# Vérifier si Git est installé
if ! command -v git &> /dev/null; then
    echo "❌ Erreur: Git n'est pas installé."
    echo "Installez Git depuis https://git-scm.com/"
    exit 1
fi

# Vérifier si Node.js est installé
if ! command -v node &> /dev/null; then
    echo "❌ Erreur: Node.js n'est pas installé."
    echo "Installez Node.js depuis https://nodejs.org/"
    exit 1
fi

# Vérifier la version de Node.js
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Erreur: Node.js version 18 ou supérieure requise."
    echo "Version actuelle: $(node -v)"
    exit 1
fi

echo "✅ Prérequis vérifiés"

# Cloner le repository si nécessaire
if [ ! -d "dartlab" ]; then
    echo "📦 Clonage du repository..."
    git clone <URL_DU_REPOSITORY> dartlab
    cd dartlab
else
    cd dartlab
    echo "📁 Dossier dartlab déjà existant"
fi

# Installer les dépendances
echo "📦 Installation des dépendances npm..."
npm install

# Copier le cours dans les dossiers public et dist
echo "📚 Copie du cours..."
if [ -f "../cours_dart_complet.md" ]; then
    cp ../cours_dart_complet.md public/cours_dart_complet.md
fi

# Build de production (optionnel)
echo "🔨 Build de production..."
npm run build

# Copier le cours dans dist
if [ -f "../cours_dart_complet.md" ]; then
    cp ../cours_dart_complet.md dist/cours_dart_complet.md
fi

echo ""
echo "✅ Installation terminée !"
echo ""
echo "Pour lancer l'application en mode développement :"
echo "  cd dartlab"
echo "  npm run dev"
echo ""
echo "Pour lancer l'application en mode production :"
echo "  cd dartlab"
echo "  npm run preview"
echo ""
echo "🎉 Bonne apprentissage de Dart avec DartLab !"
