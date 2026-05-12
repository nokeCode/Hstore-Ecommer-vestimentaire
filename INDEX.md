# 📚 Index de Documentation

Bienvenue! Ce fichier vous aide à naviguer dans la documentation du projet HStore.

---

## 🚀 Démarrage Rapide

**Vous êtes nouveau ?** Commencez ici:

1. **[README.md](README.md)** ⭐ - Vue d'ensemble du projet
2. **[INSTALLATION.md](INSTALLATION.md)** - Guide d'installation pas à pas
3. **[.env.example](.env.example)** - Template de configuration

---

## 📖 Documentation Complète

### 🎯 Vue d'Ensemble
- **[README.md](README.md)** - Présentation générale avec screenshots
- **[CHANGELOG.md](CHANGELOG.md)** - Historique des versions et changements
- **[GITHUB_SETUP.md](GITHUB_SETUP.md)** - Préparation pour GitHub

### 🛠️ Installation & Configuration
- **[INSTALLATION.md](INSTALLATION.md)** - Guide détaillé d'installation
- **[.env.example](.env.example)** - Variables d'environnement requises

### 👥 Contribution & Communauté
- **[CONTRIBUTING.md](CONTRIBUTING.md)** - Comment contribuer au projet
- **[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)** - Code de conduite
- **[SECURITY.md](SECURITY.md)** - Politique de sécurité

### ⚖️ Légal
- **[LICENSE](LICENSE)** - Licence MIT

---

## 📂 Structure du Projet

```
Hstore-Ecommer-vestimentaire/
│
├── 📄 Documentation Racine
│   ├── README.md                    ⭐ Commencer ici
│   ├── INSTALLATION.md              📥 Guide d'installation
│   ├── CONTRIBUTING.md              👥 Guide de contribution
│   ├── CODE_OF_CONDUCT.md           📋 Code de conduite
│   ├── SECURITY.md                  🔒 Sécurité
│   ├── CHANGELOG.md                 📝 Historique des versions
│   ├── LICENSE                      ⚖️ Licence MIT
│   ├── .env.example                 🔧 Template d'environnement
│   ├── .gitignore                   🚫 Fichiers ignorés
│   └── requirements.txt             📦 Dépendances Python
│
├── 🐙 Configuration GitHub
│   └── .github/
│       ├── pull_request_template.md 📋 Template PR
│       └── ISSUE_TEMPLATE/
│           ├── bug_report.md        🐛 Signaler un bug
│           └── feature_request.md   ✨ Demander une feature
│
├── 🖼️ Ressources
│   └── screen/
│       ├── landingPage.jpeg         🏠 Page d'accueil
│       ├── hstore_catalogue.jpeg    📦 Catalogue
│       ├── protui_individuel.jpeg   🔍 Détails produit
│       ├── hstore_Panier.jpeg       🛒 Panier
│       ├── Hstore_profie.jpeg       👤 Profil
│       └── paiement.jpeg            💳 Paiement
│
├── 🎯 Noyau du Projet
│   └── HStore/
│       ├── manage.py
│       ├── settings.py
│       ├── urls.py
│       ├── wsgi.py
│       └── asgi.py
│
└── 📱 Applications Django
    ├── accounts/                    👥 Utilisateurs
    ├── products/                    📦 Produits
    ├── cart/                        🛒 Panier
    ├── orders/                      📋 Commandes
    ├── reviews/                     ⭐ Avis
    ├── core/                        🔧 Core
    └── custumAdmin/                 👨‍💼 Admin
```

---

## 🔍 Trouver les Réponses

### ❓ "Comment installer le projet?"
→ Voir [INSTALLATION.md](INSTALLATION.md)

### ❓ "Comment contribuer?"
→ Voir [CONTRIBUTING.md](CONTRIBUTING.md)

### ❓ "Je veux signaler un bug"
→ Voir le template [bug_report.md](.github/ISSUE_TEMPLATE/bug_report.md)

### ❓ "Je veux proposer une fonctionnalité"
→ Voir le template [feature_request.md](.github/ISSUE_TEMPLATE/feature_request.md)

### ❓ "Comment configurer les variables d'environnement?"
→ Voir [.env.example](.env.example)

### ❓ "Quels sont les prérequis?"
→ Voir la section "Prérequis" dans [INSTALLATION.md](INSTALLATION.md)

### ❓ "Quelles sont les fonctionnalités du projet?"
→ Voir la section "Fonctionnalités Principales" dans [README.md](README.md)

### ❓ "Comment fonctionne le paiement?"
→ Consultez [README.md](README.md#-paiement-sécurisé) et [SECURITY.md](SECURITY.md)

### ❓ "Quelles sont les catégories de produits?"
→ Voir la section "Catégories de Produits Disponibles" dans [README.md](README.md)

### ❓ "Comment est organisée la base de données?"
→ Consultez les modèles dans `HStore/*/models/`

---

## 🚀 Processus Important

### Pour les Contributeurs
1. Lisez [CONTRIBUTING.md](CONTRIBUTING.md)
2. Lisez [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
3. Consultez [SECURITY.md](SECURITY.md) si vous travaillez sur la sécurité
4. Utilisez les templates dans `.github/`

### Pour les Mainteneurs
1. Consultez [GITHUB_SETUP.md](GITHUB_SETUP.md)
2. Mettez à jour [CHANGELOG.md](CHANGELOG.md) à chaque release
3. Appliquez [SECURITY.md](SECURITY.md) pour les review de sécurité

### Pour les Utilisateurs
1. Lisez [README.md](README.md)
2. Suivez [INSTALLATION.md](INSTALLATION.md)
3. Consultez [SECURITY.md](SECURITY.md) pour les meilleures pratiques
4. Ouvrez une issue si vous trouvez un problème

---

## 📞 Support & Contact

- **🐙 Issues GitHub** : [Ouvrir une issue](../../issues)
- **💬 Discussions GitHub** : [Rejoindre la communauté](../../discussions)
- **📧 Email** : support@hstore.com
- **🔒 Sécurité** : security@hstore.com

---

## 🎯 Versions et Releases

Pour voir l'historique complet :
- **[CHANGELOG.md](CHANGELOG.md)** - Tous les changements
- **[Releases GitHub](../../releases)** - Toutes les versions publiées

Version actuelle : **1.0.0**

---

## 🔗 Ressources Utiles

### Externe
- [Django Documentation](https://docs.djangoproject.com/)
- [Python Documentation](https://docs.python.org/3/)
- [Stripe Documentation](https://stripe.com/docs)
- [Git Guide](https://git-scm.com/book)

### Dans le Projet
- Modèles : `HStore/*/models/`
- Vues : `HStore/*/views.py`
- Templates : `HStore/*/templates/`
- Scripts : `HStore/scripts/`

---

## ✅ Checklist pour Nouveaux Contributeurs

- [ ] Lisez le [README.md](README.md)
- [ ] Lisez le [CONTRIBUTING.md](CONTRIBUTING.md)
- [ ] Lisez le [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
- [ ] Installez en suivant [INSTALLATION.md](INSTALLATION.md)
- [ ] Consultez [SECURITY.md](SECURITY.md)
- [ ] Explorez la structure du projet
- [ ] Posez vos questions dans [Discussions](../../discussions)

---

<div align="center">

**Bienvenue dans le projet HStore ! 🎉**

N'hésitez pas à poser des questions et à contribuer !

⭐ N'oubliez pas de mettre en favori le repository !

</div>
