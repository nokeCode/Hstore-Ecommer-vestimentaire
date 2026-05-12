# 🔒 Politique de Sécurité

## Signalant une Vulnérabilité

Ne divulguez jamais une vulnérabilité de sécurité sur les issues publiques. À la place, veuillez l'envoyer par email à **security@hstore.com**.

Incluez les informations suivantes :
- Description de la vulnérabilité
- Localisation dans le code (fichier, ligne)
- Impact potentiel
- Étapes pour reproduire (si applicable)
- Votre suggestion pour corriger le problème (optionnel)

Nous reconnaîtrons la réception de votre rapport dans les 48 heures et vous fournirons une mise à jour tous les 5 jours sur nos progrès.

## Responsabilités

### Nos Responsabilités

1. **Réponse rapide** aux rapports de sécurité
2. **Communication claire** sur le statut et la correction
3. **Divulgation responsable** - nous ne divulguerons pas les détails avant qu'un patch soit disponible
4. **Reconnaissance** des chercheurs en sécurité qui signalent les problèmes (avec permission)

### Vos Responsabilités

1. Ne pas exploiter la vulnérabilité pour du gain personnel
2. Ne pas divulguer la vulnérabilité à d'autres avant que nous ayons publié un correctif
3. Donner-nous un délai raisonnable (30-90 jours) pour corriger le problème
4. Ne pas effectuer d'attaques de déni de service ou toute autre activité malveillante

## Mesures de Sécurité en Place

### Authentification & Autorisation
- ✅ Modèle utilisateur personnalisé Django avec AbstractUser
- ✅ Système de permissions basé sur les rôles (RBAC)
- ✅ Protection CSRF activée
- ✅ Hachage sécurisé des mots de passe (PBKDF2)

### Données Sensibles
- ✅ Mots de passe jamais stockés en clair
- ✅ Paiements traités via Stripe (PCI-DSS compliant)
- ✅ Clés secrètes stockées dans les variables d'environnement
- ✅ Pas d'informations sensibles dans le code ou git

### Validation & Sanitization
- ✅ Validation des données côté serveur
- ✅ Échappement des données en sortie
- ✅ Protection contre les injections SQL (ORM Django)
- ✅ Protection XSS dans les templates

### HTTPS & Communication
- ✅ HTTPS fortement recommandé en production
- ✅ HSTS headers à configurer
- ✅ Secure cookies en production
- ✅ SameSite cookie policy activée

## Bonnes Pratiques pour les Contributeurs

### Code
```python
# ✅ BON : Utiliser l'ORM Django
User.objects.filter(email=email)

# ❌ MAUVAIS : Concaténation directe
query = f"SELECT * FROM users WHERE email = '{email}'"
```

### Données Sensibles
```python
# ✅ BON : Variables d'environnement
SECRET_KEY = os.environ.get('SECRET_KEY')

# ❌ MAUVAIS : Code en dur
SECRET_KEY = "my-super-secret-key-12345"
```

### Authentification
```python
# ✅ BON : Vérifier les permissions
@login_required
@permission_required('orders.change_order')
def edit_order(request, order_id):
    pass

# ❌ MAUVAIS : Pas de vérification
def edit_order(request, order_id):
    pass
```

## Mises à Jour de Sécurité

- Vérifiez régulièrement les mises à jour Django
- Mettez à jour les dépendances Python
- Consultez le [Django Security Team](https://www.djangoproject.com/weblog/) pour les avis de sécurité

### Commandes Utiles
```bash
# Vérifier les vulnérabilités connues dans les packages
pip install safety
safety check

# Vérifier les problèmes de sécurité Django
python HStore/manage.py check --deploy
```

## Signalement après Correction

Une fois qu'un correctif est appliqué et publié, nous :
1. Merci le chercheur (avec permission)
2. Reconnaîtrons le problème dans les notes de version
3. Annoncerons la correction sur nos canaux publics

## Versions Supportées

Le support de sécurité s'applique à :

| Version | Fin de Vie | Statut |
|---------|-----------|--------|
| 1.x | TBD | 🟢 Actif |
| 0.9 | 2025-12-31 | 🟡 Support limité |
| < 0.9 | 2024-12-31 | ⚠️ Non supporté |

---

Merci de nous aider à maintenir HStore sécurisé ! 🛡️
