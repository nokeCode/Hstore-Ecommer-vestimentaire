# Configuration des Images et Uploads

## 📁 Arborescence recommandée

```
HStore/
├── static/
│   └── image/
│       ├── categorie1/          # Dossier auto-créé à la création d'une catégorie
│       │   ├── brand1/          # Produits de brand1 dans categorie1
│       │   │   ├── product1.jpg
│       │   │   └── product2.jpg
│       │   └── brand2/
│       │       └── product3.jpg
│       ├── categorie2/
│       │   └── brand1/
│       │       └── product4.jpg
│       └── profile/             # Images de profil des utilisateurs
│           ├── username1/
│           │   └── avatar.jpg
│           └── username2/
│               └── profile.png
│
├── media/                        # Uploads alternatif
│   └── image/
│       ├── categorie1/
│       └── profile/
│
└── db.sqlite3
```

## 🔧 Configuration

### Variables d'upload automatiques

**Produits:**
- Chemin: `{CATEGORY_SLUG}/{BRAND_SLUG}/{FILENAME}`
- Exemple: `static/image/electro/samsung/galaxyA15.jpg`

**Profils utilisateurs:**
- Chemin: `profile/{USERNAME}/{FILENAME}`
- Exemple: `static/image/profile/john_doe/avatar.jpg`

## 📝 Utilisation

### Créer une nouvelle catégorie
Quand vous créez une catégorie depuis l'admin:
1. Entrez le nom (ex: "Électronique")
2. Le slug sera auto-généré (ex: "electronique")
3. **Le dossier `static/image/electronique/` sera créé automatiquement**

### Ajouter des produits
1. Créez un produit avec une catégorie et une marque
2. Uploadez une image
3. **L'image sera placée automatiquement dans**: `static/image/{category_slug}/{brand_slug}/filename`

### Ajouter une photo de profil
1. Éditez votre profil utilisateur
2. Uploadez votre photo
3. **La photo sera placée automatiquement dans**: `static/image/profile/{username}/filename`

## 🚀 Initialisation des dossiers

Exécutez ces commandes pour initialiser tous les dossiers:

```bash
python manage.py shell
>>> from products.utils import ensure_category_image_folder
>>> from products.models import Category
>>> for cat in Category.objects.all():
...     ensure_category_image_folder(cat.slug)
```

Ou utilisez le script:
```bash
python manage.py init_image_folders
```

## ✨ Fonctionnalités automatiques

- ✅ Création automatique des dossiers à la création d'une catégorie
- ✅ Génération automatique des chemins d'upload basés sur catégorie/marque
- ✅ Organisation claire et hiérarchisée des images
- ✅ Support des images de profil par utilisateur
