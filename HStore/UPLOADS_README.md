# 📦 Gestion des uploads d'images - HStore E-commerce

## 🎯 Vue d'ensemble

Ce système automatise l'organisation des images uploadées par catégorie, marque et utilisateur.

### Structure finale

```
media/
├── image/
│   ├── electronique/
│   │   ├── samsung/
│   │   │   ├── phone1.jpg
│   │   │   └── phone2.jpg
│   │   └── apple/
│   │       └── iphone15.jpg
│   ├── vetements/
│   │   ├── zara/
│   │   └── nike/
│   └── profile/
│       ├── john_doe/
│       │   └── avatar.jpg
│       └── jane_smith/
│           └── profile.png
```

## 🔧 Composants

### 1. **Fonctions utilitaires** (`products/utils.py`)

| Fonction | Rôle |
|----------|------|
| `get_product_image_upload_path()` | Génère le chemin pour les images de produit |
| `get_profile_image_upload_path()` | Génère le chemin pour les photos de profil |
| `ensure_category_image_folder()` | Crée les dossiers de catégorie |

### 2. **Signals** (`products/signals.py`)

- Reçoit: Signal `post_save` quand une catégorie est créée
- Action: Crée automatiquement le dossier `media/image/{category_slug}/`
- Déclenché: À chaque création de catégorie via admin ou code

### 3. **Configuration Django** (`HStore/settings.py`)

```python
MEDIA_URL = 'media/'
MEDIA_ROOT = BASE_DIR / 'media'
```

### 4. **Routes URL** (`HStore/urls.py`)

```python
if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
```

## 🚀 Utilisation

### Créer automatiquement les dossiers pour toutes les catégories

```bash
python manage.py init_image_folders
```

Output:
```
✓ Dossier créé pour: Électronique (electronique)
✓ Dossier créé pour: Vêtements (vetements)
✓ Dossier créé pour: Accessoires (accessoires)
✨ 3 dossier(s) initialisé(s) avec succès!
```

### Ajouter un produit avec image via admin

1. Aller à: `http://localhost:8000/dj-admin/products/product/`
2. Créer un nouveau produit:
   - Nom: "Samsung Galaxy S24"
   - Catégorie: "Électronique"
   - Marque: "Samsung"
   - Prix: "999"
3. Uploader l'image → Sauvegardée dans: `media/image/electronique/samsung/`

### Ajouter une photo de profil

1. Aller au profil utilisateur
2. Uploader une photo
3. Sauvegardée dans: `media/image/profile/{username}/`

## 📋 Chemins d'accès

### Dans le code Python

```python
# Images de produit
from products.models import ProductImage
img = ProductImage.objects.first()
img.image.url  # /media/image/electronique/samsung/phone.jpg

# Photos de profil
from accounts.models import CustomerProfile
profile = CustomerProfile.objects.first()
profile.photo.url  # /media/image/profile/john_doe/avatar.jpg
```

### Dans les templates HTML

```html
<!-- Images de produit -->
<img src="{{ product.productimage_set.first.image.url }}" alt="Product">

<!-- Photos de profil -->
<img src="{{ user.customerprofile.photo.url }}" alt="Profile">
```

## ⚙️ Configuration avancée

### Utiliser STATIC_ROOT au lieu de MEDIA_ROOT

Modifier `products/utils.py`:

```python
USE_MEDIA_ROOT = False  # Changer à False
```

Cela placera les images dans `static/image/` au lieu de `media/image/`

### Ajouter un préfixe personnalisé

Pour ajouter un préfixe de date:

```python
def get_product_image_upload_path(instance, filename):
    from datetime import datetime
    date_prefix = datetime.now().strftime('%Y/%m')
    category_slug = instance.product.category.slug or 'uncategorized'
    brand_slug = instance.product.brand.slug or 'no-brand'
    upload_path = f"image/{date_prefix}/{category_slug}/{brand_slug}/{filename}"
    ...
```

## 🔍 Dépannage

### Les images ne s'affichent pas

**Problème:** `404 Not Found` pour les images

**Solutions:**
1. Vérifier que `MEDIA_ROOT` existe: `ls media/`
2. Vérifier la route dans `urls.py`
3. Relancer le serveur: `python manage.py runserver`
4. Vérifier les permissions: `ls -l media/`

### Les dossiers ne sont pas créés

**Problème:** Dossiers manquants en créant une catégorie

**Solutions:**
1. Vérifier que `products/signals.py` existe
2. Vérifier que `products/apps.py` a `ready()`
3. Vérifier que `ProductsConfig` est dans `INSTALLED_APPS`
4. Relancer le serveur
5. Créer une catégorie manuellement pour tester

### Erreur de permissions

**Problème:** `PermissionError: [Errno 13] Permission denied`

**Solutions:**

```bash
# Linux/Mac
chmod -R 755 media/

# Windows (PowerShell)
icacls media /grant:r "%USERNAME%:(OI)(CI)F" /T
```

## 📊 Statistiques et maintenance

### Voir la taille des uploads

```bash
# Linux/Mac
du -sh media/

# Windows (PowerShell)
Get-ChildItem -Path media -Recurse | Measure-Object -Property Length -Sum
```

### Nettoyer les images orphelines

```python
# Django shell
python manage.py shell

from products.models import ProductImage
import os
from django.conf import settings

# Trouver et supprimer les images dont le produit n'existe plus
for img in ProductImage.objects.all():
    if not img.product:
        img.delete()  # Supprime le fichier aussi
```

## ✅ Vérification

Après la configuration, vérifier:

- [ ] Dossier `media/` créé
- [ ] Dossiers `media/image/` pour chaque catégorie
- [ ] Images accessibles via `http://localhost:8000/media/image/...`
- [ ] Signal fonctionnel (test en créant une catégorie)
- [ ] Commande `python manage.py init_image_folders` exécutable

## 📚 Ressources

- [Django Media Files](https://docs.djangoproject.com/en/5.2/topics/files/)
- [Django Signals](https://docs.djangoproject.com/en/5.2/topics/signals/)
- [ImageField Documentation](https://docs.djangoproject.com/en/5.2/ref/models/fields/#imagefield)
