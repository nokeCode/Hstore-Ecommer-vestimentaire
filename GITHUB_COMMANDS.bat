@echo off
REM 🚀 SCRIPT - Pousser HStore sur GitHub (Windows)
REM Exécutez ce fichier avec: github_commands.bat
REM Remplacez YOUR_USERNAME par votre username GitHub

echo.
echo 🚀 Préparation HStore pour GitHub
echo ==================================

REM ÉTAPE 1: Vérifier git
echo.
echo ✓ Étape 1: Vérifier git
git --version
git status

REM ÉTAPE 2: Initialiser repo local (si pas déjà fait)
echo.
echo ✓ Étape 2: Initialiser git (si pas déjà fait)
REM git init
git status

REM ÉTAPE 3: Ajouter tous les fichiers
echo.
echo ✓ Étape 3: Ajouter les fichiers
git add .

REM ÉTAPE 4: Voir ce qui sera commité
echo.
echo ✓ Étape 4: Vérifier les fichiers à commiter
git status

REM ÉTAPE 5: Premier commit
echo.
echo ✓ Étape 5: Créer le commit initial
git commit -m "Initial commit: HStore e-commerce platform setup"

REM ÉTAPE 6: Renommer branche (si nécessaire)
echo.
echo ✓ Étape 6: Renommer la branche en 'main' (si nécessaire)
REM git branch -M main

REM ÉTAPE 7: Ajouter le remote
echo.
echo ⚠️  ÉTAPE 7: Ajouter le remote GitHub
echo Remplacez YOUR_USERNAME par votre username GitHub
echo.
echo COMMANDE À EXÉCUTER DANS PowerShell:
echo git remote add origin https://github.com/YOUR_USERNAME/Hstore-Ecommer-vestimentaire.git
echo.
pause

REM ÉTAPE 8: Vérifier les remotes
echo.
echo ✓ Étape 8: Vérifier la configuration
git remote -v

REM ÉTAPE 9: POUSSER!
echo.
echo ⚠️  ÉTAPE 9: POUSSER LE CODE
echo.
echo COMMANDE À EXÉCUTER DANS PowerShell:
echo git push -u origin main
echo.
pause

echo.
echo 🎉 TERMINÉ!
echo Visitez: https://github.com/YOUR_USERNAME/Hstore-Ecommer-vestimentaire
echo.
pause
