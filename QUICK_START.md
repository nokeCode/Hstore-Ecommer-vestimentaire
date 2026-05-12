# ⚡ Démarrage Ultra-Rapide

Vous êtes pressé? Voici le minimum vital pour lancer le projet en 5 minutes.

---

## 📥 Installation (5 min)

```bash
# 1. Cloner
git clone https://github.com/username/Hstore-Ecommer-vestimentaire.git
cd Hstore-Ecommer-vestimentaire

# 2. Environnement virtuel
python -m venv venv
source venv/bin/activate  # macOS/Linux
# OU
venv\Scripts\activate     # Windows

# 3. Dépendances
pip install -r requirements.txt

# 4. Configuration (.env)
cp .env.example .env
# Éditez .env et remplacez les values

# 5. Base de données
cd HStore
python manage.py migrate

# 6. Lancer!
python manage.py runserver
```

**Accès** : http://localhost:8000

---

## 🔑 Créer un Admin

```bash
cd HStore
python manage.py createsuperuser
# Répondez aux prompts
```

**Admin** : http://localhost:8000/admin

---

## 🎯 Prochaines Étapes

- 📖 Lire le [README.md](README.md) complet
- 🛠️ Lire le guide [INSTALLATION.md](INSTALLATION.md) détaillé
- 👥 Lire le guide [CONTRIBUTING.md](CONTRIBUTING.md)
- 📚 Consulter [INDEX.md](INDEX.md) pour la navigation complète

---

## 🆘 Problèmes?

| Problème | Solution |
|----------|----------|
| **ImportError** | Assurez-vous que l'env virtuel est activé |
| **No module** | `pip install -r requirements.txt` |
| **Port 8000 occupé** | `python manage.py runserver 8001` |
| **BD pleine** | `rm HStore/db.sqlite3` et refaire `migrate` |

**Besoin de plus?** → [INSTALLATION.md](INSTALLATION.md) section Dépannage

---

## 📊 Stack

- **Django 4.x** (backend)
- **SQLite** (BD dev)
- **Stripe** (paiements)
- **Python 3.8+**

---

## 📞 Aide

- 💬 [Discussions GitHub](../../discussions)
- 🐛 [Signaler un bug](../../issues)
- 📚 [Index Complet](INDEX.md)

---

**C'est tout ! 🚀 Bienvenue dans HStore !**
