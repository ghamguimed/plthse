# 🗄️ Guide d'Accès à la Base de Données

## 📍 Méthode 1 : pgAdmin (Interface Graphique) - RECOMMANDÉE

### Étape 1 : Accéder à pgAdmin

1. **Ouvrez votre navigateur** et allez sur :
   ```
   http://localhost:5050
   ```

2. **Connectez-vous à pgAdmin** :
   - **Email** : `admin@hse.com`
   - **Mot de passe** : `admin123`
   - Cliquez sur **"Login"**

### Étape 2 : Ajouter le Serveur PostgreSQL

Une fois connecté à pgAdmin, vous devez ajouter le serveur PostgreSQL :

1. **Dans le panneau de gauche**, cliquez avec le bouton droit sur **"Servers"**
2. Sélectionnez **"Register" → "Server..."**

3. **Dans l'onglet "General"** :
   - **Name** : `HSE Database` (ou n'importe quel nom)

4. **Dans l'onglet "Connection"** (LE PLUS IMPORTANT) :
   - **Host name/address** : `db` ⚠️ **IMPORTANT : Utilisez "db" et non "localhost"**
   - **Port** : `5432`
   - **Maintenance database** : `hse`
   - **Username** : `hse_user`
   - **Password** : `supersecret`
   - ✅ **Cochez "Save password"** pour ne pas avoir à le retaper

5. **Cliquez sur "Save"**

### ⚠️ Problème Courant : "Unable to connect to server"

Si vous obtenez une erreur de connexion :

**Solution 1** : Utilisez `db` au lieu de `localhost`
- pgAdmin est dans un conteneur Docker, il doit utiliser le nom du service (`db`) pour se connecter à PostgreSQL
- `localhost` ne fonctionnera PAS depuis pgAdmin

**Solution 2** : Vérifiez que les conteneurs sont démarrés
```bash
docker-compose ps
```
Tous les conteneurs doivent être "Up" ou "Healthy"

**Solution 3** : Vérifiez les logs
```bash
docker-compose logs pgadmin
docker-compose logs db
```

### Étape 3 : Explorer la Base de Données

Une fois connecté, vous verrez dans le panneau de gauche :
- **Servers** → **HSE Database** → **Databases** → **hse** → **Schemas** → **public** → **Tables**

Vous pouvez maintenant :
- Voir toutes les tables (utilisateurs, audits, anomalies, etc.)
- Exécuter des requêtes SQL
- Modifier les données
- Exporter/Importer des données

## 📍 Méthode 2 : Connexion Directe via Terminal

### Depuis Docker (Recommandé)

```bash
docker-compose exec db psql -U hse_user -d hse
```

Vous serez directement connecté à la base de données. Tapez `\q` pour quitter.

### Commandes SQL Utiles

Une fois connecté, vous pouvez utiliser :

```sql
-- Voir toutes les tables
\dt

-- Voir tous les utilisateurs
SELECT id, nom, email, role, actif FROM utilisateurs;

-- Voir les audits
SELECT code, site, zone, date, statut FROM audits ORDER BY date DESC LIMIT 10;

-- Voir les non-conformités
SELECT id, description, gravite, statut FROM anomalies LIMIT 10;

-- Quitter
\q
```

## 📍 Méthode 3 : Client PostgreSQL Externe (DBeaver, pgAdmin Desktop, etc.)

Si vous utilisez un client PostgreSQL installé sur votre machine (pas dans Docker) :

**Paramètres de connexion** :
- **Host** : `localhost` (depuis votre machine)
- **Port** : `5432`
- **Database** : `hse`
- **Username** : `hse_user`
- **Password** : `supersecret`

## 🔍 Vérification Rapide

### Vérifier que PostgreSQL fonctionne

```bash
docker-compose exec db psql -U hse_user -d hse -c "SELECT version();"
```

### Vérifier que pgAdmin fonctionne

Ouvrez : http://localhost:5050

Vous devriez voir la page de connexion pgAdmin.

### Vérifier les conteneurs

```bash
docker-compose ps
```

Tous les conteneurs doivent être actifs :
- ✅ `hse_db` : Healthy
- ✅ `hse_pgadmin` : Up
- ✅ `hse_api` : Up
- ✅ `hse_web` : Up
- ✅ `hse_ollama` : Healthy

## 🆘 Dépannage

### pgAdmin ne démarre pas

```bash
docker-compose restart pgadmin
docker-compose logs pgadmin
```

### PostgreSQL ne démarre pas

```bash
docker-compose restart db
docker-compose logs db
```

### Erreur "Connection refused"

1. Vérifiez que le port 5050 n'est pas utilisé par un autre service
2. Vérifiez que le conteneur pgAdmin est bien démarré : `docker-compose ps pgadmin`
3. Redémarrez pgAdmin : `docker-compose restart pgadmin`

### Erreur "password authentication failed"

Vérifiez que vous utilisez les bons identifiants :
- **pgAdmin login** : `admin@hse.local` / `admin123`
- **PostgreSQL connection** : `hse_user` / `supersecret`

### Je ne vois pas les tables

1. Dans pgAdmin, développez : **Servers** → **HSE Database** → **Databases** → **hse** → **Schemas** → **public** → **Tables**
2. Si vous ne voyez pas de tables, vérifiez que les migrations ont été exécutées :
   ```bash
   docker-compose exec api alembic upgrade head
   ```

## 📊 Tables Principales

Une fois connecté, vous trouverez ces tables :

- `utilisateurs` : Tous les utilisateurs de la plateforme
- `services` : Services de l'entreprise
- `audits` : Audits HSE créés
- `checklist_items` : Items de checklist
- `standards_hse` : Standards HSE (S-HSE-SEC-31, etc.)
- `anomalies` : Non-conformités détectées
- `interventions` : Interventions
- `autorisations_travail` : Autorisations de travail
- `permis` : Permis spécifiques (feu, fouille, etc.)
- `notifications` : Notifications utilisateurs
- `ai_traces` : Traces des appels IA

## 🔐 Identifiants Récapitulatifs

### pgAdmin (Interface Web)
- **URL** : http://localhost:5050
- **Email** : `admin@hse.com`
- **Mot de passe** : `admin123`

### PostgreSQL (Base de Données)
- **Host** (depuis pgAdmin) : `db`
- **Host** (depuis votre machine) : `localhost`
- **Port** : `5432`
- **Database** : `hse`
- **Username** : `hse_user`
- **Password** : `supersecret`

## 💡 Astuce

Pour accéder rapidement à pgAdmin depuis le Dashboard Admin :
1. Connectez-vous en tant qu'admin sur http://localhost:3000
2. Allez sur le Dashboard Admin
3. Cliquez sur le bouton **"Ouvrir pgAdmin"** dans la carte "Base de Données"

