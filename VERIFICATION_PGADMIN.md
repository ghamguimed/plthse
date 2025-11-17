# ✅ Vérification des Données dans pgAdmin

## 🔍 Guide de Vérification Complète

### Étape 1 : Accéder à pgAdmin

1. **Ouvrez** : http://localhost:5050
2. **Connectez-vous** :
   - Email : `admin@hse.com`
   - Mot de passe : `admin123`

### Étape 2 : Se Connecter au Serveur PostgreSQL

Si le serveur n'est pas encore configuré :

1. **Clic droit sur "Servers"** → **"Register" → "Server..."**
2. **Onglet "General"** :
   - Name : `HSE Database`
3. **Onglet "Connection"** :
   - **Host name/address** : `db` ⚠️ **IMPORTANT**
   - **Port** : `5432`
   - **Maintenance database** : `hse`
   - **Username** : `hse_user`
   - **Password** : `supersecret`
   - ✅ **Cochez "Save password"**
4. **Cliquez sur "Save"**

### Étape 3 : Vérifier les Données

#### 📋 1. Vérifier les Standards HSE

1. **Naviguez** : `Servers` → `HSE Database` → `Databases` → `hse` → `Schemas` → `public` → `Tables` → `standards_hse`
2. **Clic droit** → **"View/Edit Data"** → **"All Rows"**
3. **Vous devriez voir 5 standards** :
   - S-HSE-SEC-31
   - S-HSE-SEC-29
   - S-HSE-SEC-22
   - S-HSE-SEC-23
   - S-HSE-21

**Ou exécutez cette requête SQL** :
```sql
SELECT code, libelle 
FROM standards_hse 
ORDER BY code;
```

#### 👥 2. Vérifier les Utilisateurs

1. **Naviguez** : `Tables` → `utilisateurs`
2. **Clic droit** → **"View/Edit Data"** → **"All Rows"**
3. **Vous devriez voir 19 utilisateurs**

**Ou exécutez cette requête SQL** :
```sql
SELECT 
    nom, 
    email, 
    role, 
    actif,
    CASE 
        WHEN service_id IS NULL THEN 'Aucun'
        ELSE 'Service assigné'
    END as service
FROM utilisateurs 
ORDER BY role, nom;
```

**Compter par rôle** :
```sql
SELECT 
    role, 
    COUNT(*) as nombre
FROM utilisateurs
GROUP BY role
ORDER BY nombre DESC;
```

**Résultat attendu** :
- ADMIN: 1
- HSE: 9
- AUDITEUR: 6
- PM: 1
- CHEF_EQUIPE: 1
- INTERVENANT: 1

#### 🏢 3. Vérifier les Services

1. **Naviguez** : `Tables` → `services`
2. **Clic droit** → **"View/Edit Data"** → **"All Rows"**

**Ou exécutez cette requête SQL** :
```sql
SELECT id, nom 
FROM services 
ORDER BY nom;
```

#### 📊 4. Requête de Vérification Complète

Exécutez cette requête pour voir un résumé complet :

```sql
-- Résumé complet de la base de données
SELECT 
    'Standards HSE' as type,
    COUNT(*)::text as nombre
FROM standards_hse
UNION ALL
SELECT 
    'Utilisateurs' as type,
    COUNT(*)::text as nombre
FROM utilisateurs
UNION ALL
SELECT 
    'Services' as type,
    COUNT(*)::text as nombre
FROM services
UNION ALL
SELECT 
    'Utilisateurs actifs' as type,
    COUNT(*)::text as nombre
FROM utilisateurs
WHERE actif = true;
```

### Étape 4 : Vérifier les Utilisateurs Importés depuis Excel

Pour voir spécifiquement les utilisateurs importés depuis votre fichier Excel :

```sql
SELECT 
    nom,
    email,
    role,
    actif
FROM utilisateurs
WHERE email LIKE '%@ocpgroup.ma'
ORDER BY nom;
```

Vous devriez voir 13 utilisateurs avec des emails `@ocpgroup.ma`.

### Étape 5 : Vérifier les Utilisateurs par Défaut

Pour voir les utilisateurs par défaut :

```sql
SELECT 
    nom,
    email,
    role,
    actif
FROM utilisateurs
WHERE email LIKE '%@hse.local'
ORDER BY role;
```

Vous devriez voir 6 utilisateurs :
- admin@hse.local (ADMIN)
- hse@hse.local (HSE)
- chef.projet@hse.local (PM)
- auditeur@hse.local (AUDITEUR)
- chef.equipe@hse.local (CHEF_EQUIPE)
- intervenant@hse.local (INTERVENANT)

### 📝 Comment Exécuter une Requête SQL dans pgAdmin

1. **Clic droit sur "HSE Database"** → **"Query Tool"**
2. **Tapez votre requête SQL** dans l'éditeur
3. **Cliquez sur l'icône "Execute"** (⚡) ou appuyez sur **F5**
4. **Les résultats s'affichent** dans le panneau du bas

### ✅ Checklist de Vérification

- [ ] pgAdmin accessible sur http://localhost:5050
- [ ] Connexion au serveur PostgreSQL réussie
- [ ] Table `standards_hse` contient 5 standards
- [ ] Table `utilisateurs` contient 19 utilisateurs
- [ ] 6 utilisateurs avec `@hse.local`
- [ ] 13 utilisateurs avec `@ocpgroup.ma`
- [ ] Répartition des rôles correcte (9 HSE, 6 AUDITEUR, etc.)
- [ ] Tous les utilisateurs sont actifs (`actif = true`)

### 🆘 Si vous ne voyez pas les données

1. **Vérifiez que le seed a été exécuté** :
   ```bash
   docker-compose exec api python -m app.scripts.seed
   ```

2. **Vérifiez les logs** :
   ```bash
   docker-compose logs api | Select-String -Pattern "Seed|Import"
   ```

3. **Vérifiez la connexion à la base** :
   ```bash
   docker-compose exec db psql -U hse_user -d hse -c "SELECT COUNT(*) FROM utilisateurs;"
   ```

### 🎯 Requêtes SQL Utiles pour Exploration

**Voir tous les utilisateurs avec détails** :
```sql
SELECT 
    u.id,
    u.nom,
    u.email,
    u.role,
    u.actif,
    s.nom as service_nom
FROM utilisateurs u
LEFT JOIN services s ON u.service_id = s.id
ORDER BY u.role, u.nom;
```

**Voir les standards avec leurs checklists** (si des audits existent) :
```sql
SELECT 
    s.code,
    s.libelle,
    COUNT(DISTINCT ci.id) as nb_checklist_items
FROM standards_hse s
LEFT JOIN checklist_items ci ON ci.standard_id = s.id
GROUP BY s.id, s.code, s.libelle
ORDER BY s.code;
```

**Statistiques complètes** :
```sql
SELECT 
    'Total Standards' as métrique,
    COUNT(*)::text as valeur
FROM standards_hse
UNION ALL
SELECT 
    'Total Utilisateurs',
    COUNT(*)::text
FROM utilisateurs
UNION ALL
SELECT 
    'Utilisateurs Actifs',
    COUNT(*)::text
FROM utilisateurs
WHERE actif = true
UNION ALL
SELECT 
    'Total Services',
    COUNT(*)::text
FROM services;
```




