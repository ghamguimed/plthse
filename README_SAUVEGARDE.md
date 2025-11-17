# 📦 Sauvegarde du projet HSE Platform

## 📅 Date de sauvegarde
Cette version a été sauvegardée le : **$(Get-Date -Format "dd/MM/yyyy à HH:mm:ss")**

## ✅ État de la version sauvegardée

### Fonctionnalités implémentées
- ✅ Authentification complète (login, register, forgot password, reset password)
- ✅ Gestion des utilisateurs par l'admin (approbation, suppression, attribution de rôles)
- ✅ Système de notifications fonctionnel
- ✅ Dashboards par rôle avec descriptions correctes
- ✅ API fonctionnelle sur `http://127.0.0.1:8000`
- ✅ Frontend fonctionnel sur `http://127.0.0.1:3000`
- ✅ Rôles configurés et affichés correctement (sans emojis)
- ✅ Base de données PostgreSQL configurée
- ✅ pgAdmin accessible sur `http://localhost:5050`

### Services désactivés
- ⚠️ Ollama (IA locale) - désactivé temporairement
- ⚠️ Module IA - désactivé dans `backend/app/main.py`

### Configuration importante
- **API URL** : `http://127.0.0.1:8000` (utiliser 127.0.0.1 et non localhost)
- **Frontend URL** : `http://127.0.0.1:3000`
- **CORS** : Configuré pour `localhost:3000` et `127.0.0.1:3000`
- **Timeout API** : 30 secondes

### Mots de passe par défaut
- Utilisateurs Excel : `pass123`
- Utilisateurs par défaut : Voir `MOTS_DE_PASSE_UTILISATEURS.md`

## 📋 Fichiers de documentation créés
- `MOTS_DE_PASSE_UTILISATEURS.md` - Liste des mots de passe
- `CONFIGURATION_ACTUELLE.md` - Configuration complète
- `README_SAUVEGARDE.md` - Ce fichier

## 🔄 Pour restaurer cette version

### Depuis Git
```powershell
git checkout HEAD
# ou
git reset --hard HEAD
```

### Depuis l'archive ZIP
1. Extraire l'archive `hseplat_backup_YYYYMMDD_HHMMSS.zip`
2. Exécuter `docker-compose up -d`
3. Vérifier que tous les services démarrent

## 📝 Commandes de démarrage

```powershell
# Démarrer tous les services
docker-compose up -d

# Vérifier l'état
docker-compose ps

# Voir les logs
docker-compose logs -f api
docker-compose logs -f web

# Tester l'API
Invoke-WebRequest -Uri http://127.0.0.1:8000/health -UseBasicParsing
```

## ⚠️ Notes importantes

1. **Toujours utiliser `127.0.0.1` au lieu de `localhost`** pour l'API
2. Le frontend doit être redémarré complètement si les variables d'environnement changent
3. Les utilisateurs créés via l'inscription ont `actif=False` par défaut
4. Le module IA est désactivé - à réactiver plus tard si nécessaire

## 🎯 Prochaines étapes possibles

- Réactiver Ollama/IA locale
- Ajouter plus de fonctionnalités
- Améliorer l'interface utilisateur
- Optimiser les performances


