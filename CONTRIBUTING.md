# 📋 Guide de Contribution

Merci de votre intérêt pour le projet HStore ! Ce guide explique comment contribuer.

## 🚀 Comment Contribuer

### 1. Forker le Repository
Cliquez sur le bouton "Fork" en haut à droite de la page.

### 2. Cloner Votre Fork
```bash
git clone https://github.com/your-username/Hstore-Ecommer-vestimentaire.git
cd Hstore-Ecommer-vestimentaire
git remote add upstream https://github.com/original-owner/Hstore-Ecommer-vestimentaire.git
```

### 3. Créer une Branche Feature
```bash
git checkout -b feature/ma-super-fonctionnalite
```

### 4. Faire Vos Changements
- Suivez les conventions de code Python PEP 8
- Écrivez des tests pour vos fonctionnalités
- Mettez à jour la documentation si nécessaire

### 5. Commit et Push
```bash
git add .
git commit -m "Add: description de la fonctionnalité"
git push origin feature/ma-super-fonctionnalite
```

### 6. Créer une Pull Request
- Allez sur votre fork sur GitHub
- Cliquez sur "Pull Request"
- Décrivez vos changements clairement
- Attendez la revue

## 📝 Conventions de Code

### Commits
```
[Type]: Description courte

- Détail 1
- Détail 2

Fix: bug corrigé
Feature: nouvelle fonctionnalité
Docs: documentation
Refactor: refactorisation
Style: formatage/style
Test: tests
```

### Python/Django
- Suivez [PEP 8](https://www.python.org/dev/peps/pep-0008/)
- Maximum 79 caractères par ligne
- Utilisez des docstrings pour les fonctions
- Nommez les variables de manière explicite

Exemple :
```python
def calculate_product_total(product_price, quantity, tax_rate=0.20):
    """
    Calcule le total d'un produit incluant les taxes.
    
    Args:
        product_price (float): Prix unitaire du produit
        quantity (int): Quantité commandée
        tax_rate (float): Taux de TVA (par défaut 20%)
        
    Returns:
        float: Prix total TTC
    """
    subtotal = product_price * quantity
    tax = subtotal * tax_rate
    return subtotal + tax
```

## 🧪 Tests

Avant de soumettre votre PR, assurez-vous que vos tests passent :

```bash
# Lancer tous les tests
python HStore/manage.py test

# Lancer les tests d'une application spécifique
python HStore/manage.py test accounts
python HStore/manage.py test products
```

## 📚 Structure des Pull Requests

Votre PR doit inclure :

```markdown
## Description
Brève description du changement

## Type de changement
- [ ] Bug fix (non-breaking change qui corrige un problème)
- [ ] Nouvelle fonctionnalité (non-breaking change qui ajoute une fonction)
- [ ] Breaking change (fix ou feature qui changerait la fonctionnalité existante)

## Lié à
Closes #issue-number

## Comment testés
Décrivez les tests effectués

## Checklist
- [ ] Mon code suit les conventions de style du projet
- [ ] J'ai effectué un self-review de mon code
- [ ] J'ai commenté mon code, particulièrement les parts complexes
- [ ] J'ai mis à jour la documentation correspondante
- [ ] Mes changements ne génèrent aucun nouveau warning
- [ ] J'ai ajouté des tests pour mes changements
- [ ] Les tests nouveaux et existants passent localement
```

## 🐛 Signaler des Bugs

### Avant de signaler
1. Vérifiez qu'il n'existe pas déjà un issue pour ce bug
2. Testez avec la dernière version du code

### Comment signaler
Ouvrez un [nouvelle issue](../../issues/new) avec :

1. **Titre clair et descriptif**
2. **Description détaillée du problème**
3. **Étapes pour reproduire**
4. **Comportement attendu vs réel**
5. **Environnement** (OS, version Python, Django, etc.)
6. **Logs/Screenshots** si applicable

Exemple :
```markdown
## Description
Le bouton de paiement ne répond pas après l'ajout du produit

## Étapes pour reproduire
1. Aller sur la page produit
2. Ajouter un produit au panier
3. Cliquer sur le bouton "Paiement"
4. Le bouton ne fait rien

## Attendu
La page de paiement Stripe devrait s'ouvrir

## Réel
Rien ne se passe, console JS vide

## Environment
- OS: Windows 10
- Python: 3.8.10
- Django: 4.0
```

## ✨ Suggestions de Fonctionnalités

Ouvrez une issue avec le label `enhancement` :

1. **Décrivez le problème** que cette fonctionnalité résout
2. **Proposez une solution**
3. **Cas d'usage** et bénéfices

## 📞 Questions ?

- Ouvrez une [Discussion](../../discussions)
- Consultez la [Documentation](README.md)
- Envoyez un email à support@hstore.com

## 📋 Code de Conduite

Ce projet adhère au [Contributor Covenant](CODE_OF_CONDUCT.md). En participant, vous acceptez de respecter ce code.

---

Merci de contribuer à HStore ! 🎉
