# Mots de passe des utilisateurs

## 🔐 Mots de passe par défaut

### Utilisateurs importés depuis Excel
- **Mot de passe pour tous les utilisateurs importés depuis le fichier Excel** : `pass123`

### Utilisateurs par défaut (créés si l'Excel n'existe pas)
- `admin@hse.local` → **admin123**
- `hse@hse.local` → **hse123**
- `chef.projet@hse.local` → **chef123**
- `auditeur@hse.local` → **auditeur123**
- `chef.equipe@hse.local` → **chef123**
- `intervenant@hse.local` → **intervenant123**

## 📋 Vérifier les utilisateurs existants

Pour lister tous les utilisateurs dans la base de données :

```powershell
docker-compose exec api python -c "from app.core.database import SessionLocal; from app.models.user import Utilisateur; db = SessionLocal(); users = db.query(Utilisateur).all(); [print(f'Email: {u.email}, Role: {u.role.value}, Actif: {u.actif}') for u in users]; db.close()"
```

## 🔑 Tester la connexion

### Depuis PowerShell
```powershell
$body = "username=VOTRE_EMAIL@example.com&password=pass123"
Invoke-WebRequest -Uri "http://127.0.0.1:8000/api/v1/auth/login" -Method POST -Body $body -ContentType "application/x-www-form-urlencoded" -UseBasicParsing
```

### Depuis le navigateur
1. Ouvrez `http://127.0.0.1:3000`
2. Utilisez un email existant et le mot de passe `pass123` (ou le mot de passe par défaut correspondant)

## ⚠️ Important

- Assurez-vous que l'utilisateur a `actif=True` dans la base de données
- Si `actif=False`, la connexion sera refusée même avec le bon mot de passe
- Les utilisateurs créés via l'inscription ont `actif=False` par défaut et nécessitent une validation admin

## 🔧 Configuration API

- **URL de l'API** : `http://127.0.0.1:8000` (utiliser 127.0.0.1 et non localhost)
- **Documentation API** : `http://127.0.0.1:8000/docs`
- **Health check** : `http://127.0.0.1:8000/health`

## 📝 Rôles disponibles

1. **Auditeur HSE** : Création des audits, rédaction des rapports, et suivi des anomalies et aperçu de tous les statistiques et statistiques globales
2. **Responsable HSE Service OCP ou sous-traitant audité** : Correction et validation des anomalies
3. **Chef de projet** : Supervision des audits et statistiques globales
4. **Administrateur** : Administration de la plateforme

