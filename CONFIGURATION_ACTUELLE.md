# Configuration actuelle de la plateforme HSE

## 🌐 URLs importantes

- **Frontend** : `http://127.0.0.1:3000` (utiliser 127.0.0.1 et non localhost)
- **API Backend** : `http://127.0.0.1:8000` (utiliser 127.0.0.1 et non localhost)
- **Documentation API** : `http://127.0.0.1:8000/docs`
- **pgAdmin** : `http://localhost:5050`
  - Email : `admin@hse.com`
  - Mot de passe : `admin123`

## 🔧 Configuration Docker

### Services actifs
- **db** : PostgreSQL (port 5432)
- **api** : FastAPI Backend (port 8000)
- **web** : Next.js Frontend (port 3000)
- **pgadmin** : pgAdmin (port 5050)

### Variables d'environnement importantes

#### API (backend)
- `DATABASE_URL` : Connexion PostgreSQL
- `JWT_SECRET` : Secret pour les tokens JWT
- `CORS_ORIGINS` : `http://localhost:3000,http://localhost:3001,http://127.0.0.1:3000,http://127.0.0.1:3001`
- `FILE_STORAGE_DIR` : `/data/storage`

#### Web (frontend)
- `NEXT_PUBLIC_API_URL` : `http://127.0.0.1:8000`

## 🚫 Services désactivés

- **Ollama** : Service IA désactivé temporairement
- **Module IA** : Désactivé dans `backend/app/main.py`

## 📝 Commandes utiles

### Redémarrer les services
```powershell
docker-compose restart api
docker-compose restart web
docker-compose restart db
```

### Voir les logs
```powershell
docker-compose logs api --tail 50
docker-compose logs web --tail 50
docker-compose logs -f api  # Suivre en temps réel
```

### Vérifier l'état des services
```powershell
docker-compose ps
```

### Tester l'API
```powershell
Invoke-WebRequest -Uri http://127.0.0.1:8000/health -UseBasicParsing
```

## 🔐 Authentification

- Format : `application/x-www-form-urlencoded`
- Endpoint : `POST /api/v1/auth/login`
- Body : `username=email&password=motdepasse`
- Timeout : 30 secondes

## 📊 Base de données

- **Type** : PostgreSQL 15
- **Host** : `db` (dans Docker) ou `localhost:5432` (depuis l'extérieur)
- **Database** : `hse`
- **User** : `hse_user`
- **Password** : `supersecret`

## 🎯 Rôles et descriptions

1. **Auditeur HSE** : Création des audits, rédaction des rapports, et suivi des anomalies et aperçu de tous les statistiques et statistiques globales
2. **Responsable HSE Service OCP ou sous-traitant audité** : Correction et validation des anomalies
3. **Chef de projet** : Supervision des audits et statistiques globales
4. **Administrateur** : Administration de la plateforme

## ⚠️ Problèmes connus et solutions

### L'API ne répond pas avec localhost
- **Solution** : Utiliser `127.0.0.1` au lieu de `localhost`

### Le frontend envoie les requêtes à localhost:8000
- **Solution** : Redémarrer complètement le conteneur web :
  ```powershell
  docker-compose stop web
  docker-compose rm -f web
  docker-compose up -d web
  ```

### Timeout lors de la connexion
- **Solution** : Timeout augmenté à 30 secondes. Vérifier que l'API est démarrée et accessible.

### Erreur SQLAlchemy avec Notification
- **Solution** : Le modèle Notification est maintenant importé dans `backend/app/models/__init__.py`

