# 🐙 Configuration GitHub

Ce dossier contient les configurations et templates pour GitHub.

## 📁 Contenu

### 📋 Templates

#### `pull_request_template.md`
Template standardisé pour les pull requests. GitHub affichera automatiquement ce template quand un contributeur crée une PR.

**Contient:**
- Section description
- Type de changement (bug fix, feature, etc)
- Liens aux issues
- Checklist de tests

#### `ISSUE_TEMPLATE/`
Templates pour les issues

**Fichiers:**
- `bug_report.md` - Pour signaler les bugs
- `feature_request.md` - Pour demander des fonctionnalités

### ⚙️ Workflows

#### `workflows/tests.yml`
GitHub Actions workflow pour :
- 🧪 Exécuter les tests Django
- 🔍 Vérifier la configuration Django
- 🔒 Vérifier les vulnérabilités de sécurité

**Déclenché par:**
- Push sur `main` ou `develop`
- Pull request sur `main` ou `develop`

**Teste Python:** 3.8, 3.9, 3.10, 3.11

---

## 🚀 Comment ça fonctionne?

### Pull Requests
1. Contributeur crée une PR
2. GitHub affiche automatiquement le template `pull_request_template.md`
3. Contributeur remplit le template
4. Workflow CI/CD exécute les tests

### Issues
1. Utilisateur crée une issue
2. GitHub propose de choisir entre:
   - Bug report
   - Feature request
3. Utilisateur remplit le template approprié

---

## 📝 Exemples

### Bug Report
```
## 🐛 Description du Bug
Le panier affiche une erreur 500

## Étapes pour Reproduire
1. Ajouter un produit au panier
2. Cliquer sur "Payer"
3. Erreur 500 s'affiche
```

### Feature Request
```
## 🎯 Description
Ajouter le tri par prix

## Solution Proposée
Ajouter un menu déroulant dans le catalogue
```

### Pull Request
```
## 📝 Description
Correction de la validation du formulaire de contact

## Type de changement
- [x] Bug fix

## Checklist
- [x] Tests passent localement
- [x] Code suit les conventions
```

---

## 🔧 Configuration Locale

Ces templates s'appliquent **automatiquement** quand:
- Vous êtes sur GitHub
- Vous créez une issue ou PR depuis le navigateur web

**Ils ne s'appliquent PAS** si vous créez les issues/PRs depuis:
- Ligne de commande Git
- API GitHub
- Applications tierces

---

## 📚 Ressources

- [GitHub - PR Templates](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests)
- [GitHub - Issue Templates](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/about-issue-and-pull-request-templates)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Workflows Syntax](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions)

---

## 🆘 Besoin d'aide?

- Consultez [CONTRIBUTING.md](../CONTRIBUTING.md)
- Lisez [CODE_OF_CONDUCT.md](../CODE_OF_CONDUCT.md)
- Ouvrez une [Discussion](../../discussions)

---

**Dernière mise à jour:** 11 mai 2026
