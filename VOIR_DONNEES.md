# 👀 Où Voir les Données Importées

## 🗄️ Option 1 : pgAdmin (Interface Graphique) - RECOMMANDÉ

### Étape 1 : Accéder à pgAdmin

1. **Ouvrez votre navigateur** et allez sur :
   ```
   http://localhost:5050
   ```

2. **Connectez-vous** :
   - **Email** : `admin@hse.com`
   - **Mot de passe** : `admin123`
   - Cliquez sur **"Login"**

### Étape 2 : Se Connecter à PostgreSQL

Si ce n'est pas déjà fait, ajoutez le serveur PostgreSQL :

1. **Clic droit sur "Servers"** (panneau de gauche) → **"Register" → "Server..."**

2. **Onglet "General"** :
   - **Name** : `HSE Database`

3. **Onglet "Connection"** :
   - **Host name/address** : `db` ⚠️ **IMPORTANT : Utilisez "db"**
   - **Port** : `5432`
   - **Maintenance database** : `hse`
   - **Username** : `hse_user`
   - **Password** : `supersecret`
   - ✅ **Cochez "Save password"**

4. **Cliquez sur "Save"**

### Étape 3 : Explorer les Données

Une fois connecté, dans le panneau de gauche :

1. **Développez** : `Servers` → `HSE Database` → `Databases` → `hse` → `Schemas` → `public` → `Tables`

2. **Tables à consulter** :

   #### 📋 `standards_hse`
   - **Clic droit** → **"View/Edit Data"** → **"All Rows"**
   - Vous verrez les 5 standards HSE importés

   #### 👥 `utilisateurs`
   - **Clic droit** → **"View/Edit Data"** → **"All Rows"**
   - Vous verrez les 19 utilisateurs importés
   - Colonnes : `id`, `nom`, `email`, `role`, `service_id`, `actif`

   #### 🏢 `services`
   - **Clic droit** → **"View/Edit Data"** → **"All Rows"**
   - Vous verrez les services créés

### Requêtes SQL Utiles dans pgAdmin

1. **Voir tous les utilisateurs** :
   ```sql
   SELECT id, nom, email, role, actif 
   FROM utilisateurs 
   ORDER BY role, nom;
   ```

2. **Voir les standards HSE** :
   ```sql
   SELECT code, libelle 
   FROM standards_hse 
   ORDER BY code;
   ```

3. **Compter les utilisateurs par rôle** :
   ```sql
   SELECT role, COUNT(*) as nombre
   FROM utilisateurs
   GROUP BY role
   ORDER BY nombre DESC;
   ```

4. **Voir les utilisateurs avec leurs services** :
   ```sql
   SELECT u.nom, u.email, u.role, s.nom as service
   FROM utilisateurs u
   LEFT JOIN services s ON u.service_id = s.id
   ORDER BY u.role, u.nom;
   ```

## 🌐 Option 2 : Application Web (Interface Admin)

### Accéder à la Page d'Administration

1. **Connectez-vous** à l'application :
   - **URL** : http://localhost:3000/login
   - **Email** : `admin@hse.local`
   - **Mot de passe** : `admin123`
   - **Rôle** : Sélectionnez **"Administrateur"**

2. **Allez sur la page Admin** :
   - **Via le menu latéral** : Cliquez sur **"Administration"**
   - **Ou directement** : http://localhost:3000/admin

3. **Vous verrez** :
   - Liste de tous les utilisateurs
   - Possibilité de créer, modifier, activer/désactiver des utilisateurs
   - Statistiques (nombre d'utilisateurs, audits, NC)

### Dashboard Admin

Sur le Dashboard Admin (http://localhost:3000/dashboard), vous verrez :
- **Statistiques** : Nombre d'utilisateurs, audits, non-conformités
- **Bouton "Ouvrir pgAdmin"** : Accès rapide à pgAdmin
- **Bouton "Accéder à la gestion"** : Lien vers la page admin

## 💻 Option 3 : Terminal (Ligne de Commande)

### Connexion Directe à PostgreSQL

```bash
docker-compose exec db psql -U hse_user -d hse
```

### Commandes SQL Utiles

Une fois connecté :

```sql
-- Voir tous les utilisateurs
SELECT nom, email, role FROM utilisateurs ORDER BY role, nom;

-- Voir les standards
SELECT code, libelle FROM standards_hse;

-- Compter par rôle
SELECT role, COUNT(*) FROM utilisateurs GROUP BY role;

-- Quitter
\q
```

## 📊 Résumé des Emplacements

| Données | pgAdmin | Application Web | Terminal |
|---------|---------|-----------------|----------|
| **Utilisateurs** | ✅ Table `utilisateurs` | ✅ Page `/admin` | ✅ Requête SQL |
| **Standards HSE** | ✅ Table `standards_hse` | ❌ Non disponible | ✅ Requête SQL |
| **Services** | ✅ Table `services` | ✅ Page `/admin` | ✅ Requête SQL |
| **Audits** | ✅ Table `audits` | ✅ Page `/audits` | ✅ Requête SQL |
| **Non-conformités** | ✅ Table `anomalies` | ✅ Page `/mes-nc` | ✅ Requête SQL |

## 🎯 Recommandation

**Pour voir toutes les données** : Utilisez **pgAdmin** (Option 1)
- Interface graphique intuitive
- Accès à toutes les tables
- Possibilité d'exécuter des requêtes SQL
- Export des données

**Pour gérer les utilisateurs** : Utilisez **l'Application Web** (Option 2)
- Interface conviviale
- Création/modification d'utilisateurs
- Gestion des services




