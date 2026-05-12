# 🛍️ HStore - Plateforme E-Commerce de Mode Vestimentaire

<div align="center">
  
[![Django](https://img.shields.io/badge/Django-4.x-green.svg)](https://www.djangoproject.com/)
[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen.svg)](#)

**Une plateforme e-commerce moderne pour l'achat et la vente de vêtements pour toute la famille**

</div>

---

## 📸 Aperçu du Projet

### Page d'Accueil
![Landing Page](../screen/landingPage.webp)

### Catalogue des Produits
![Catalogue](../screen/hstore_catalogue.webp)

### Détails du Produit
![Produit Individuel](../screen/protui_individuel.webp)

### Panier d'Achat
![Panier](../screen/hstore_Panier.webp)

### Profil Utilisateur
![Profil](../screen/Hstore_profie.webp)

### Paiement
![Paiement](../screen/paiement.webp)

---

## ✨ Fonctionnalités Principales

### 👥 Gestion des Comptes Utilisateurs
- ✅ Inscription et authentification sécurisée
- ✅ Profil utilisateur personnalisé
- ✅ Gestion des informations personnelles
- ✅ Historique des commandes
- ✅ Notifications utilisateur

### 🛒 Panier d'Achat & Commandes
- ✅ Ajout/suppression de produits au panier
- ✅ Calcul automatique du total avec TVA
- ✅ Processus de commande fluide
- ✅ Suivi des commandes en temps réel
- ✅ Historique complet des transactions

### 📦 Gestion des Produits
- ✅ Catalogue complet avec filtrage avancé
- ✅ Catégories variées (Hommes, Femmes, Enfants, Bébés, etc.)
- ✅ Images haute qualité pour chaque produit
- ✅ Description détaillée des articles
- ✅ Gestion des stocks en temps réel
- ✅ Système de marques (Brands)

### ⭐ Avis & Critiques
- ✅ Système d'avis client
- ✅ Notation par étoiles (1-5)
- ✅ Commentaires détaillés
- ✅ Affichage de la note moyenne

### 💳 Paiement Sécurisé
- ✅ Intégration Stripe pour les paiements
- ✅ Transactions 100% sécurisées
- ✅ Support de plusieurs méthodes de paiement

### 📍 Localisation & Géolocalisation
- ✅ Base de données GeoIP (GeoLite2)
- ✅ Détection automatique de la région
- ✅ Support multilingue (EN, FR)

### 👨‍💼 Admin Personnalisé
- ✅ Interface d'administration sur mesure
- ✅ Gestion complète des produits, utilisateurs et commandes
- ✅ Contrôle des permissions (RBAC)
- ✅ Tableaux de bord d'analyse

---

## 📁 Structure du Projet

```
Hstore-Ecommer-vestimentaire/
│
├── HStore/                    # Configuration Django principale
│   ├── settings.py           # Configuration Django
│   ├── urls.py               # URLs principales
│   ├── wsgi.py               # Configuration WSGI
│   └── asgi.py               # Configuration ASGI
│
├── accounts/                 # Gestion des utilisateurs
│   ├── models/
│   │   ├── Users.py         # Modèle utilisateur personnalisé
│   │   ├── CustomerProfile.py
│   │   ├── Notification.py
│   │   └── Session.py
│   ├── views.py
│   ├── urls.py
│   └── forms/
│
├── products/                # Gestion des produits
│   ├── models.py
│   ├── views.py
│   ├── urls.py
│   └── templates/
│
├── cart/                    # Gestion du panier
│   ├── models/
│   │   ├── Cart.py
│   │   └── CartItem.py
│   ├── views.py
│   ├── utils.py
│   └── templates/
│
├── orders/                  # Gestion des commandes
│   ├── models.py
│   ├── views.py
│   └── templates/
│
├── reviews/                 # Système d'avis
│   ├── models.py
│   ├── views.py
│   └── templates/
│
├── custumAdmin/            # Admin personnalisé
│   ├── views.py
│   ├── decorators.py
│   └── templates/
│
├── core/                   # Fonctionnalités principales
│   ├── views.py
│   ├── middleware.py
│   └── templates/
│
├── geoip/                  # Données géolocalisation
│   ├── GeoLite2-City.mmdb
│   └── GeoLite2-ASN.mmdb
│
├── media/                  # Fichiers téléchargés
│   └── image/             # Images des produits par catégorie
│
├── static/                # Fichiers statiques (CSS, JS)
│
├── locale/                # Fichiers de traduction
│
└── scripts/               # Scripts d'aide
    ├── Brand.json
    ├── categories.json
    ├── product.json
    └── loader.py
```

---

## 🚀 Démarrage Rapide

### Prérequis
- **Python** 3.8 ou supérieur
- **pip** (gestionnaire de paquets Python)
- **Git**
- **Stripe** (compte créé pour les paiements)

### Installation

#### 1. Cloner le repository
```bash
git clone https://github.com/username/Hstore-Ecommer-vestimentaire.git
cd Hstore-Ecommer-vestimentaire
```

#### 2. Créer un environnement virtuel
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# macOS/Linux
python3 -m venv venv
source venv/bin/activate
```

#### 3. Installer les dépendances
```bash
pip install -r requirements.txt
```

#### 4. Configurer les variables d'environnement
Créez un fichier `.env` à la racine du projet :
```bash
SECRET_KEY=your-secret-key-here
DEBUG=True
STRIPE_PUBLIC_KEY=your-stripe-public-key
STRIPE_SECRET_KEY=your-stripe-secret-key
```

#### 5. Effectuer les migrations
```bash
python HStore/manage.py makemigrations
python HStore/manage.py migrate
```

#### 6. Créer un superutilisateur
```bash
python HStore/manage.py createsuperuser
```

#### 7. Charger les données de base (optionnel)
```bash
python HStore/scripts/loader.py
```

#### 8. Lancer le serveur de développement
```bash
python HStore/manage.py runserver
```

Accédez à l'application sur http://localhost:8000

---

## 🔧 Configuration

### Variables d'Environnement
```env
# Django Settings
SECRET_KEY=your-secret-key
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Database (si utilisation de PostgreSQL)
DB_NAME=hstore_db
DB_USER=hstore_user
DB_PASSWORD=your-password
DB_HOST=localhost
DB_PORT=5432

# Stripe Payment
STRIPE_PUBLIC_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...

# Email Configuration (optionnel)
EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=your-email@gmail.com
EMAIL_HOST_PASSWORD=your-password
```

---

## 📊 Technologie Stack

| Couche | Technologie |
|--------|------------|
| **Backend** | Django 4.x, Python 3.8+ |
| **Base de Données** | SQLite (dev) / PostgreSQL (prod) |
| **Authentification** | Django Auth + Custom User Model |
| **Paiements** | Stripe API |
| **Géolocalisation** | GeoIP2 (MaxMind) |
| **Frontend** | HTML5, CSS3, JavaScript |
| **Templating** | Django Templates |
| **API** | RESTful endpoints |

---

## 🌐 Catégories de Produits Disponibles

- 👔 **Mode Homme** - Chemises, pantalons, accessoires
- 👗 **Mode Femme** - Robes, jupes, shorts, hauts, pantalons
- 👶 **Bébé (0-3 ans)** - Vêtements spécialisés
- 🧒 **Enfants (4-14 ans)** - Mode garçon et fille
- 🕶️ **Accessoires Unisexe** - Chapeaux, ceintures, etc.
- 🩱 **Maillots de Bain** - Collections unisexe

---

## 📝 Gestion des Commandes

Le flux de commande complet :
1. 🛒 Client ajoute les produits au panier
2. 🔍 Révision du panier et des prix
3. 👤 Connexion/Création du compte
4. 📮 Saisie de l'adresse de livraison
5. 💳 Sélection du mode de paiement
6. ✅ Confirmation et traitement du paiement
7. 📧 Réception de la confirmation par email
8. 📦 Suivi de la livraison

---

## 🔒 Sécurité

- ✅ Authentification sécurisée avec Django
- ✅ Mots de passe hachés (PBKDF2 par défaut)
- ✅ Protection CSRF
- ✅ Protection XSS
- ✅ Intégration Stripe certifiée PCI-DSS
- ✅ HTTPS recommandé en production

---

## 📞 Support & Contact

- 📧 Email : support@hstore.com
- 🐙 GitHub Issues : [Signaler un problème](../../issues)
- 💬 Discussions : [Rejoindre la communauté](../../discussions)

---

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## 🙏 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Forker le repository
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Commiter vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Pousser vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

---

<div align="center">

### ⭐ Si vous aimez ce projet, n'oubliez pas de le mettre en favori !

**Fait avec ❤️ pour la communauté e-commerce**

</div>