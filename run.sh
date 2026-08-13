#!/bin/bash

# Script de lancement rapide de DartLab
# Ce script lance directement le serveur de développement

set -e

echo "=========================================="
echo "   🚀 Lancement de DartLab"
echo "=========================================="
echo ""

cd dartlab
npm run dev
