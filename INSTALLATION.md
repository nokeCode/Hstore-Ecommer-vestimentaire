# 🚀 Guide d'Installation Détaillé

Ce guide fournit des instructions étape par étape pour installer HStore localement.

## 📋 Prérequis

### Système d'exploitation
- Windows 10+, macOS 10.14+, ou Linux (Ubuntu 18.04+)

### Logiciels Requis
- **Python 3.8+** - [Télécharger](https://www.python.org/downloads/)
- **Git** - [Télécharger](https://git-scm.com/downloads)
- **pip** - Généralement installé avec Python
- **Stripe Account** - [Créer un compte](https://dashboard.stripe.com/register)

### Installation des Prérequis

#### Windows
1. Téléchargez Python depuis [python.org](https://www.python.org)
2. Pendant l'installation, **cochez "Add Python to PATH"**
3. Vérifiez l'installation :
```bash
python --version
pip --version
```

#### macOS
```bash
# Installer Homebrew (si non installé)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Installer Python
brew install python

# Vérifier l'installation
python3 --version
pip3 --version
```

#### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install python3 python3-pip python3-venv git

# Vérifier l'installation
python3 --version
pip3 --version
```

---

## 📥 Installation Étape par Étape

### Étape 1 : Cloner le Repository

```bash
# Avec HTTPS
git clone https://github.com/username/Hstore-Ecommer-vestimentaire.git

# Ou avec SSH (si configuré)
git clone git@github.com:username/Hstore-Ecommer-vestimentaire.git

# Naviguer dans le dossier
cd Hstore-Ecommer-vestimentaire
```

### Étape 2 : Créer un Environnement Virtuel

Un environnement virtuel isole les dépendances du projet.

#### Windows
```bash
python -m venv venv
venv\Scripts\activate
```

#### macOS/Linux
```bash
python3 -m venv venv
source venv/bin/activate
```

Vous devriez voir `(venv)` au début de votre ligne de commande.

### Étape 3 : Installer les Dépendances

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

**Note :** Si vous rencontrez des erreurs, essayez :
```bash
pip install --upgrade setuptools wheel
pip install -r requirements.txt
```

### Étape 4 : Configurer les Variables d'Environnement

Créez un fichier `.env` à la racine du projet :

```bash
# Windows
copy .env.example .env

# macOS/Linux
cp .env.example .env
```

Éditez le fichier `.env` avec vos valeurs :

```env
SECRET_KEY=your-generated-secret-key-here
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Stripe Keys (obtenir depuis https://dashboard.stripe.com/apikeys)
STRIPE_PUBLIC_KEY=pk_test_YOUR_KEY_HERE
STRIPE_SECRET_KEY=sk_test_YOUR_KEY_HERE
```

**⚠️ IMPORTANT :** Ne commitez jamais le fichier `.env` réel sur GitHub !

### Étape 5 : Générer une SECRET_KEY

```bash
# Python
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

Copiez la clé générée dans votre `.env`.

### Étape 6 : Effectuer les Migrations

Les migrations créent les tables de la base de données.

```bash
# Naviguer vers le dossier HStore
cd HStore

# Créer les migrations
python manage.py makemigrations

# Appliquer les migrations
python manage.py migrate

# Revenir au dossier racine
cd ..
```

### Étape 7 : Créer un Superutilisateur (Admin)

```bash
cd HStore
python manage.py createsuperuser
```

Suivez les prompts pour créer votre compte administrateur :
```
Username: admin
Email: admin@example.com
Password: ••••••••
Password (again): ••••••••
```

### Étape 8 : Charger les Données Initiales (Optionnel)

Si vous avez des données initiales à charger :

```bash
# Charger les produits depuis JSON
python scripts/loader.py

# Ou charger fixture Django
python manage.py loaddata scripts/fixtures/initial_data.json
```

### Étape 9 : Lancer le Serveur de Développement

```bash
python manage.py runserver
```

Vous devriez voir :
```
Starting development server at http://127.0.0.1:8000/
```

### Étape 10 : Accéder à l'Application

- **Application** : http://localhost:8000
- **Admin** : http://localhost:8000/admin
- **Authentification Admin** : Utilisez les identifiants créés à l'étape 7

---

## 🔧 Étapes Supplémentaires

### Créer un Super Utilisateur depuis Django Shell

```bash
cd HStore
python manage.py shell
```

```python
from accounts.models import Users
Users.objects.create_superuser(
    username='admin',
    email='admin@example.com',
    password='secure_password123'
)
exit()
```

### Créer un Utilisateur Normal

```bash
cd HStore
python manage.py shell
```

```python
from accounts.models import Users
Users.objects.create_user(
    username='user123',
    email='user@example.com',
    password='password123',
    first_name='Jean',
    last_name='Dupont'
)
exit()
```

### Collecter les Fichiers Statiques

```bash
python manage.py collectstatic --noinput
```

### Vérifier la Configuration Django

```bash
python manage.py check
```

Pour un check plus approfondi (type production) :
```bash
python manage.py check --deploy
```

---

## 🐛 Dépannage

### Erreur : "Module not found"

```bash
# Vérifiez que l'environnement virtuel est activé
# Windows : venv\Scripts\activate
# Linux/Mac : source venv/bin/activate

# Réinstallez les dépendances
pip install -r requirements.txt
```

### Erreur : "No module named 'django'"

```bash
# Assurez-vous d'être dans le dossier racine du projet
pip install -r requirements.txt
```

### Erreur : "Can't connect to PostgreSQL"

Si vous utilisez PostgreSQL en développement :

```bash
# Installer le driver PostgreSQL
pip install psycopg2-binary

# Vérifier que PostgreSQL tourne
# Windows : services.msc (recherchez PostgreSQL)
# macOS : brew services list
# Linux : sudo systemctl status postgresql
```

### Erreur : "ModuleNotFoundError: No module named 'HStore'"

```bash
# Assurez-vous d'être dans le dossier racine, pas dans HStore/
cd Hstore-Ecommer-vestimentaire
python manage.py runserver
```

### Les migrations échouent

```bash
# Réinitialiser les migrations (DÉVELOPPEMENT SEULEMENT)
rm HStore/*/migrations/0*.py
python manage.py makemigrations
python manage.py migrate

# Ou supprimer la base de données SQLite
rm HStore/db.sqlite3
python manage.py migrate
```

---

## ✅ Vérification de l'Installation

Pour vérifier que tout fonctionne correctement :

```bash
cd HStore

# 1. Vérifier la configuration Django
python manage.py check

# 2. Lancer les tests
python manage.py test

# 3. Vérifier les migrations
python manage.py showmigrations

# 4. Vérifier les utilisateurs
python manage.py shell
# Dans le shell :
from accounts.models import Users
print(Users.objects.all())
```

---

## 🚀 Prochaines Étapes

Après l'installation réussie :

1. **Consulter le README** - Pour une vue d'ensemble du projet
2. **Explorer l'Admin** - Créer des produits, catégories, etc.
3. **Lire la Documentation** - Dans les fichiers du projet
4. **Développer** - Créer une branche et commencer à développer
5. **Tester** - Écrire et exécuter des tests

---

## 📚 Ressources Utiles

- [Django Documentation](https://docs.djangoproject.com/)
- [Python Documentation](https://docs.python.org/3/)
- [Stripe Documentation](https://stripe.com/docs)
- [Git Guide](https://git-scm.com/book)

---

## ❓ Besoin d'Aide ?

- Vérifiez les [Issues Existantes](../../issues)
- Ouvrez une [Nouvelle Discussion](../../discussions)
- Consultez le [Guide de Contribution](CONTRIBUTING.md)

Bonne chance ! 🎉
