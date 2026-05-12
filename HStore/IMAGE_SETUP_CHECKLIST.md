"""
Checklist pour la configuration des uploads d'images
"""

# ✅ Configuration complétée:
# 1. django.conf.settings.py
#    - STATIC_ROOT = BASE_DIR / 'staticfiles'
#    - MEDIA_URL = 'media/'
#    - MEDIA_ROOT = BASE_DIR / 'media'
#
# 2. HStore/urls.py
#    - Configuration pour servir les fichiers media en développement
#    - if settings.DEBUG: urlpatterns += static(settings.MEDIA_URL, ...)
#
# 3. products/utils.py
#    - get_product_image_upload_path() - génère les chemins
#    - get_profile_image_upload_path() - chemins des profils
#    - ensure_category_image_folder() - crée les dossiers
#
# 4. products/signals.py
#    - Signal post_save pour Category
#    - Auto-création des dossiers à la création d'une catégorie
#
# 5. products/apps.py
#    - ready() method pour importer les signals
#
# 6. Modèles mis à jour:
#    - products/models/ProductImage.py: upload_to=get_product_image_upload_path
#    - accounts/models/CustomerProfile.py: upload_to=get_profile_image_upload_path
#
# 7. Management command:
#    - products/management/commands/init_image_folders.py
#    - Pour initialiser tous les dossiers en une seule commande

# 📝 Prochaines étapes:

print("""
📋 Checklist d'exécution:

1️⃣  Exécuter les migrations:
   python manage.py makemigrations
   python manage.py migrate

2️⃣  Initialiser les dossiers d'images:
   python manage.py init_image_folders

3️⃣  Tester l'upload d'images:
   - Aller à l'admin: http://localhost:8000/dj-admin/
   - Créer une nouvelle catégorie (le dossier sera créé automatiquement)
   - Créer une nouvelle produit avec image
   - Vérifier que l'image est dans media/image/{category}/{brand}/

4️⃣  Test des images de profil:
   - Aller au profil utilisateur
   - Uploader une photo
   - Vérifier media/image/profile/{username}/

5️⃣  Lancer le serveur de développement:
   python manage.py runserver

6️⃣  Vérifier les images:
   - http://localhost:8000/media/image/...

✅ Dépannage:

Si les images ne s'affichent pas:
1. Vérifier que MEDIA_ROOT est correct dans settings.py
2. Vérifier que MEDIA_URL est correct
3. Relancer le serveur Django
4. Vérifier que les fichiers existent dans le dossier media/

Si les dossiers ne sont pas créés:
1. Vérifier que products/signals.py est bien importé dans apps.py
2. Vérifier que ready() est bien défini dans products/apps.py
3. Relancer le serveur Django
4. Essayer de créer une catégorie manuellement

Si ensure_category_image_folder() échoue:
1. Vérifier que MEDIA_ROOT existe
2. Vérifier les permissions de fichier/dossier
3. Vérifier que le chemin ne contient pas de caractères spéciaux
""")
