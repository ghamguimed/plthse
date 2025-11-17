# 🗄️ Guide d'Accès à la Base de Données - Solution Rapide

## ⚡ Accès Rapide en 2 Étapes

### 1️⃣ Accéder à pgAdmin

**URL** : http://localhost:5050

**Identifiants pgAdmin** :
- **Email** : `admin@hse.com`
- **Mot de passe** : `admin123`

### 2️⃣ Configurer la Connexion PostgreSQL

Une fois connecté à pgAdmin :

1. **Clic droit sur "Servers"** (panneau de gauche) → **"Register" → "Server..."**

2. **Onglet "General"** :
   - **Name** : `HSE Database`

3. **Onglet "Connection"** ⚠️ **IMPORTANT** :
   - **Host name/address** : `db` ← **Utilisez "db" et NON "localhost"**
   - **Port** : `5432`
   - **Maintenance database** : `hse`
   - **Username** : `hse_user`
   - **Password** : `supersecret`
   - ✅ **Cochez "Save password"**

4. **Cliquez sur "Save"**

## ✅ Vérification

Si tout fonctionne, vous verrez dans le panneau de gauche :
- **Servers** → **HSE Database** → **Databases** → **hse** → **Schemas** → **public** → **Tables**

## 🆘 Si pgAdmin n'est pas accessible

### Vérifier que pgAdmin est démarré

```bash
docker-compose ps pgadmin
```

Si le conteneur n'est pas "Up", démarrez-le :

```bash
docker-compose up -d pgadmin
```

### Vérifier les logs

```bash
docker-compose logs pgadmin
```

### Redémarrer pgAdmin

```bash
docker-compose restart pgadmin
```

## 🔑 Identifiants Récapitulatifs

### pgAdmin (Interface Web)
- **URL** : http://localhost:5050
- **Email** : `admin@hse.com`
- **Mot de passe** : `admin123`

### PostgreSQL (Configuration du serveur)
- **Host** : `db` (depuis pgAdmin dans Docker)
- **Port** : `5432`
- **Database** : `hse`
- **Username** : `hse_user`
- **Password** : `supersecret`

## 💡 Alternative : Connexion Directe via Terminal

Si pgAdmin ne fonctionne pas, vous pouvez accéder directement à PostgreSQL :

```bash
docker-compose exec db psql -U hse_user -d hse
```

Commandes utiles une fois connecté :
```sql
-- Voir toutes les tables
\dt

-- Voir les utilisateurs
SELECT id, nom, email, role FROM utilisateurs;

-- Quitter
\q
```

## 📊 Accès depuis le Dashboard Admin

1. Connectez-vous en tant qu'admin sur http://localhost:3000
2. Allez sur le Dashboard Admin
3. Cliquez sur **"Ouvrir pgAdmin"** dans la carte "Base de Données"

