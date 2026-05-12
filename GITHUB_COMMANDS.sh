#!/bin/bash
# 🚀 SCRIPT - Pousser HStore sur GitHub
# Exécutez ces commandes une par une
# Remplacez YOUR_USERNAME par votre username GitHub

echo "🚀 Préparation HStore pour GitHub"
echo "=================================="

# ÉTAPE 1: Vérifier git
echo ""
echo "✓ Étape 1: Vérifier git"
git --version
git status

# ÉTAPE 2: Configurer git (si première fois)
echo ""
echo "✓ Étape 2: Configuration git (optionnel)"
# git config --global user.name "Votre Nom"
# git config --global user.email "votre@email.com"

# ÉTAPE 3: Initialiser repo local
echo ""
echo "✓ Étape 3: Initialiser git (si pas déjà fait)"
# git init
git status

# ÉTAPE 4: Ajouter tous les fichiers
echo ""
echo "✓ Étape 4: Ajouter les fichiers"
git add .

# ÉTAPE 5: Voir ce qui sera commité
echo ""
echo "✓ Étape 5: Vérifier les fichiers à commiter"
git status

# ÉTAPE 6: Premier commit
echo ""
echo "✓ Étape 6: Créer le commit initial"
git commit -m "Initial commit: HStore e-commerce platform setup"

# ÉTAPE 7: Renommer branche (si nécessaire)
echo ""
echo "✓ Étape 7: Renommer la branche en 'main' (si nécessaire)"
# git branch -M main

# ÉTAPE 8: Ajouter le remote
echo ""
echo "⚠️  ÉTAPE 8: Ajouter le remote GitHub"
echo "Remplacez YOUR_USERNAME par votre username GitHub"
echo "Commande:"
echo "git remote add origin https://github.com/YOUR_USERNAME/Hstore-Ecommer-vestimentaire.git"
echo ""
echo "Exécutez:"
# git remote add origin https://github.com/YOUR_USERNAME/Hstore-Ecommer-vestimentaire.git

# ÉTAPE 9: Vérifier les remotes
echo ""
echo "✓ Étape 9: Vérifier la configuration"
# git remote -v

# ÉTAPE 10: POUSSER!
echo ""
echo "⚠️  ÉTAPE 10: POUSSER LE CODE"
echo "Commande:"
echo "git push -u origin main"
echo ""
echo "Exécutez:"
# git push -u origin main

echo ""
echo "🎉 TERMINÉ!"
echo "Visitez: https://github.com/YOUR_USERNAME/Hstore-Ecommer-vestimentaire"
