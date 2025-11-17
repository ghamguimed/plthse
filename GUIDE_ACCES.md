# Guide d'Accès - Plateforme HSE OCP

## Accès à l'Application Web

### Frontend (Interface Utilisateur)
- **URL** : http://localhost:3000
- **Description** : Interface principale de la plateforme HSE
- **Rôles** :
  - **Auditeur HSE** : Accès aux audits, création d'audits, rapports
  - **Responsable HSE** : Gestion des non-conformités, validation
  - **Chef de Projet** : Vue globale, suivi avancement, statistiques
  - **Administrateur** : Gestion des utilisateurs (page `/admin`)

### Backend API
- **URL** : http://localhost:8000
- **Documentation Swagger** : http://localhost:8000/docs
- **Description** : API REST pour toutes les opérations

## Accès à la Base de Données PostgreSQL

### Option 1 : pgAdmin (Interface Graphique)

1. **URL** : http://localhost:5050
2. **Identifiants de connexion** :
   - **Email** : `admin@hse.com`
   - **Mot de passe** : `admin123`

3. **Configuration du serveur PostgreSQL dans pgAdmin** :
   - Cliquez sur "Add New Server"
   - **General Tab** :
     - **Name** : HSE Database
   - **Connection Tab** :
     - **Host name/address** : `db` (nom du service Docker)
     - **Port** : `5432`
     - **Maintenance database** : `hse`
     - **Username** : `hse_user`
     - **Password** : `supersecret`
   - Cliquez sur "Save"

### Option 2 : Connexion Directe (psql)

Depuis votre terminal, connectez-vous au conteneur PostgreSQL :

```bash
docker-compose exec db psql -U hse_user -d hse
```

Ou depuis l'extérieur du conteneur :

```bash
psql -h localhost -p 5432 -U hse_user -d hse
```

**Mot de passe** : `supersecret`

### Option 3 : Client PostgreSQL (DBeaver, pgAdmin Desktop, etc.)

**Paramètres de connexion** :
- **Host** : `localhost`
- **Port** : `5432`
- **Database** : `hse`
- **Username** : `hse_user`
- **Password** : `supersecret`

## Accès à Ollama (IA Locale)

- **URL API** : http://localhost:11434
- **Documentation** : http://localhost:11434/api/docs
- **Modèle par défaut** : `llama3`

Pour vérifier que Ollama fonctionne :

```bash
curl http://localhost:11434/api/tags
```

## Page d'Administration

### Accès
- **URL** : http://localhost:3000/admin
- **Rôle requis** : `admin` (Administrateur)
- **Protection** : Route protégée, redirection vers `/forbidden` si accès non autorisé

### Fonctionnalités
- **Gestion des utilisateurs** :
  - Créer un nouvel utilisateur
  - Modifier un utilisateur existant
  - Activer/Désactiver un compte
  - Supprimer (désactiver) un utilisateur
  - Assigner un service à un utilisateur

### Dashboard Administrateur
- **URL** : http://localhost:3000/dashboard (quand connecté en tant qu'admin)
- **Contenu** :
  - Statistiques globales (utilisateurs, audits, NC)
  - Accès rapide à la gestion des utilisateurs
  - Accès aux statistiques
  - Lien vers pgAdmin

### Rôles disponibles
- **ADMIN** (backend) → **admin** (frontend) : Administrateur (accès complet)
- **HSE** (backend) → **hse** (frontend) : Responsable HSE
- **PM** (backend) → **chefprojet** (frontend) : Chef de Projet
- **AUDITEUR** (backend) → **auditeur** (frontend) : Auditeur HSE
- **INTERVENANT** (backend) → **intervenant** (frontend) : Intervenant
- **CHEF_EQUIPE** (backend) → **chefequipe** (frontend) : Chef d'Équipe

**Note** : Les rôles backend (en majuscules) sont automatiquement mappés vers les rôles frontend (en minuscules) lors de la connexion.

## Structure de la Base de Données

### Tables principales
- `utilisateurs` : Utilisateurs de la plateforme
- `services` : Services de l'entreprise
- `audits` : Audits HSE
- `checklist_items` : Items de checklist
- `standards_hse` : Standards HSE (S-HSE-SEC-31, etc.)
- `anomalies` : Non-conformités
- `interventions` : Interventions
- `autorisations_travail` : Autorisations de travail
- `permis` : Permis spécifiques
- `notifications` : Notifications utilisateurs
- `ai_traces` : Traces des appels IA

### Requêtes utiles

**Voir tous les utilisateurs** :
```sql
SELECT id, nom, email, role, actif FROM utilisateurs;
```

**Voir tous les standards HSE** :
```sql
SELECT code, libelle FROM standards_hse;
```

**Voir les audits récents** :
```sql
SELECT code, site, zone, date, statut FROM audits ORDER BY date DESC LIMIT 10;
```

## Commandes Docker Utiles

### Démarrer tous les services
```bash
make dev
```

### Voir les logs
```bash
docker-compose logs -f api
docker-compose logs -f web
docker-compose logs -f db
docker-compose logs -f ollama
```

### Arrêter tous les services
```bash
docker-compose down
```

### Redémarrer un service
```bash
docker-compose restart api
docker-compose restart web
```

### Accéder au shell d'un conteneur
```bash
docker-compose exec api bash
docker-compose exec db psql -U hse_user -d hse
```

## Assistant IA

L'assistant IA est propulsé par **Ollama local** avec le modèle **Llama 3**.

### Fonctionnalités
- **Chat Assistant** : Répond aux questions sur les standards HSE, checklists, procédures
- **Analyse de photos** : Détecte les non-conformités dans les photos
- **Contexte enrichi** : L'IA charge automatiquement les checklists et standards depuis la base de données

### Accès
- Disponible pour les rôles **Auditeur** et **Responsable HSE**
- Bouton flottant en bas à droite de l'interface
- Ou via le menu latéral

## Sécurité

⚠️ **Important** : Les identifiants par défaut sont pour le développement uniquement.

En production, modifiez :
- Les mots de passe dans `docker-compose.yml`
- Le `JWT_SECRET` dans les variables d'environnement
- Les identifiants pgAdmin

## Support

Pour toute question ou problème :
1. Vérifiez les logs : `docker-compose logs`
2. Consultez la documentation API : http://localhost:8000/docs
3. Vérifiez l'état des services : `docker-compose ps`
