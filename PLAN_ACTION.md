# 🎯 PLAN D'ACTION COMPLET - OCP HSE Inspector

## 📊 ÉTAT ACTUEL DU PROJET

### ✅ CE QUI EST FAIT

#### Frontend (100% UI Complété)
- ✅ **19 pages créées** avec design OCP pixel-perfect
- ✅ **RBAC strict** : 3 rôles (Auditeur HSE, Responsable HSE, Chef de projet)
- ✅ **Design System OCP** : Couleurs, typographie, composants
- ✅ **Composants UI** : Shadcn/ui intégrés (Button, Card, Input, Select, Tabs, etc.)
- ✅ **Graphiques** : Recharts pour statistiques
- ✅ **Système de notifications** : Page dédiée avec badges
- ✅ **Chat Assistant IA** : Modal avec interface de chat
- ✅ **Navigation** : Sidebar responsive, header avec profil
- ✅ **Authentification UI** : Login, Inscription, Mot de passe oublié

#### Backend (Structure Complète)
- ✅ **11 routes API** : auth, users, audits, anomalies, interventions, at, permis, ai, reports, visites_prealables
- ✅ **7 modèles SQLAlchemy** : Utilisateur, Service, Audit, Anomalie, Intervention, AT, Permis, AiTrace
- ✅ **Schémas Pydantic** : Validation complète pour tous les endpoints
- ✅ **Services métier** : AI Service, Report Service
- ✅ **Sécurité** : JWT + refresh token, RBAC, password hashing
- ✅ **Configuration** : Settings centralisés, CORS, variables d'environnement

#### Infrastructure
- ✅ **Docker Compose** : 5 services (db, api, web, ollama, pgadmin)
- ✅ **Makefile** : Commandes automatisées (dev, migrate, seed, test, lint)
- ✅ **Documentation** : README, Architecture.md, Postman collection

---

## ⚠️ CE QUI MANQUE / À FINALISER

### 🔴 PRIORITÉ 1 : INTÉGRATION FRONTEND ↔ BACKEND

#### 1.1 Connexion API dans les pages frontend
**Problème** : Les pages utilisent des données mockées au lieu d'appeler l'API réelle.

**Actions requises** :
- [ ] **Dashboard Auditeur** : Remplacer les données mockées par des appels API
  - `GET /api/v1/audits?statut=EN_COURS` pour "Audits en cours"
  - `GET /api/v1/anomalies?statut=OUVERTE` pour "Validations en attente"
  - `GET /api/v1/reports/stats` pour les KPIs globaux

- [ ] **Dashboard HSE** : Connecter aux endpoints réels
  - `GET /api/v1/anomalies?responsable=true` pour "NC à traiter"
  - `GET /api/v1/anomalies?statut=RESOLUE` pour "Historique validations"

- [ ] **Dashboard Chef de Projet** : Intégrer les statistiques réelles
  - `GET /api/v1/reports/stats` pour tous les KPIs
  - `GET /api/v1/anomalies` pour le tableau complet

- [ ] **Nouvel Audit (Wizard)** : Créer l'audit via API
  - `POST /api/v1/audits` avec toutes les données du wizard
  - Upload photos : `POST /api/v1/audits/{id}/photos`
  - Génération rapport : `POST /api/v1/reports/audit/{id}`

- [ ] **Mes Audits** : Liste réelle depuis l'API
  - `GET /api/v1/audits?auditeur_id={current_user.id}`

- [ ] **Mes NC** : Liste filtrée par service
  - `GET /api/v1/anomalies?service_id={current_user.service_id}`

- [ ] **Suivi Avancement** : Toutes les NC avec filtres
  - `GET /api/v1/anomalies` avec pagination et filtres

- [ ] **Statistiques** : Graphiques avec données réelles
  - `GET /api/v1/reports/stats` pour les KPIs
  - `GET /api/v1/reports/nc-by-service` pour le graphique bar
  - `GET /api/v1/reports/nc-by-gravity` pour le graphique pie
  - `GET /api/v1/reports/nc-evolution` pour le graphique line

- [ ] **Analyse IA** : Upload photo et analyse réelle
  - `POST /api/v1/ai/analyze-photo` avec FormData
  - Afficher la réponse IA avec création de NC optionnelle

- [ ] **Chat Assistant** : Connexion à l'API IA
  - `POST /api/v1/ai/chat` avec historique de conversation

- [ ] **Notifications** : Système de notifications en temps réel
  - `GET /api/v1/notifications` (à créer dans le backend)
  - WebSocket ou polling pour les mises à jour

#### 1.2 Gestion d'erreurs et loading states
- [ ] Ajouter des états de chargement (spinners) sur tous les appels API
- [ ] Gestion d'erreurs centralisée avec toasts (Sonner)
- [ ] Messages d'erreur utilisateur-friendly
- [ ] Retry automatique pour les erreurs réseau

#### 1.3 Protection des routes
- [ ] Middleware Next.js pour vérifier l'authentification
- [ ] Redirection automatique vers `/login` si non authentifié
- [ ] Vérification RBAC côté frontend avant affichage des pages
- [ ] Page 403 Forbidden pour accès non autorisé

---

### 🔴 PRIORITÉ 2 : MIGRATIONS ALEMBIC

#### 2.1 Créer la migration initiale
**Problème** : Les tables sont créées via `Base.metadata.create_all()` en mode DEBUG, pas de migrations versionnées.

**Actions requises** :
```bash
# 1. Créer la migration initiale
docker-compose exec api alembic revision --autogenerate -m "Initial migration"

# 2. Vérifier le fichier généré dans backend/migrations/versions/

# 3. Appliquer la migration
docker-compose exec api alembic upgrade head
```

**Fichiers à vérifier** :
- [ ] `backend/migrations/env.py` : Configuration correcte
- [ ] `backend/alembic.ini` : URL de la base de données
- [ ] Migration initiale créée avec toutes les tables

#### 2.2 Index et contraintes
- [ ] Ajouter des index sur les colonnes fréquemment interrogées :
  - `utilisateurs.email` (déjà indexé)
  - `audits.code` (déjà indexé)
  - `audits.auditeur_id`
  - `anomalies.audit_id`
  - `anomalies.responsable_hse_id`
  - `interventions.createur_id`
  - `at.intervention_id`

---

### 🟡 PRIORITÉ 3 : FONCTIONNALITÉS BACKEND MANQUANTES

#### 3.1 Endpoints manquants
- [ ] **Notifications** : `GET /api/v1/notifications`, `POST /api/v1/notifications/{id}/read`
- [ ] **Upload photos** : `POST /api/v1/audits/{id}/photos`, `POST /api/v1/anomalies/{id}/photos`
- [ ] **Analyse photo IA** : `POST /api/v1/ai/analyze-photo` (FormData)
- [ ] **Chat IA** : `POST /api/v1/ai/chat` avec historique
- [ ] **Statistiques détaillées** :
  - `GET /api/v1/reports/stats` : KPIs globaux
  - `GET /api/v1/reports/nc-by-service` : NC par service
  - `GET /api/v1/reports/nc-by-gravity` : NC par gravité
  - `GET /api/v1/reports/nc-evolution` : Évolution temporelle

#### 3.2 Règles métier à implémenter
- [ ] **Visite préalable obligatoire** : Vérifier qu'une AT ne peut être créée que si une visite préalable est validée
- [ ] **Validation AT niveau 2** : Nécessite validation HSE + Chef d'équipe
- [ ] **Reconduction journalière** : Permis reconduits jour par jour
- [ ] **Clôture automatique permis feu** : 2h après fin des points chauds (tâche cron)
- [ ] **Archivage automatique** : ≥ 1 an après clôture (tâche cron)

#### 3.3 Gestion des fichiers
- [ ] Upload sécurisé avec validation de taille (MAX_FILE_SIZE_MB)
- [ ] Validation des extensions (ALLOWED_EXTENSIONS)
- [ ] Stockage dans `FILE_STORAGE_DIR`
- [ ] Endpoints pour télécharger les fichiers

---

### 🟡 PRIORITÉ 4 : TESTS

#### 4.1 Tests Backend (Pytest)
- [ ] Tests unitaires pour tous les services
- [ ] Tests d'intégration pour les endpoints API
- [ ] Tests de validation des schémas Pydantic
- [ ] Tests de sécurité (RBAC, JWT)
- [ ] Coverage ≥ 80%

#### 4.2 Tests Frontend (Vitest + Playwright)
- [ ] Tests unitaires des composants critiques
- [ ] Tests E2E pour les flux principaux :
  - Login/Logout
  - Création d'audit
  - Gestion des NC
  - Statistiques

---

### 🟢 PRIORITÉ 5 : SÉCURITÉ ET PERFORMANCE

#### 5.1 Sécurité
- [ ] Changer `JWT_SECRET` par défaut en production
- [ ] Rate limiting sur les endpoints sensibles
- [ ] Validation stricte des uploads (taille, type, contenu)
- [ ] Sanitization des inputs utilisateur
- [ ] HTTPS en production

#### 5.2 Performance
- [ ] Pagination optimisée sur toutes les listes
- [ ] Cache pour les données fréquemment consultées
- [ ] Index de base de données (voir 2.2)
- [ ] Lazy loading des images
- [ ] Optimisation des requêtes N+1

---

### 🟢 PRIORITÉ 6 : DOCUMENTATION

#### 6.1 Documentation API
- [ ] Exemples complets dans Swagger/OpenAPI
- [ ] Collection Postman avec tous les endpoints
- [ ] Documentation des codes d'erreur
- [ ] Guide d'intégration pour développeurs

#### 6.2 Documentation utilisateur
- [ ] Guide utilisateur par rôle
- [ ] Tutoriels vidéo (optionnel)
- [ ] FAQ

---

## 🚀 PLAN D'EXÉCUTION RECOMMANDÉ

### Phase 1 : Intégration Frontend-Backend (2-3 jours)
1. **Jour 1** : Connecter les Dashboards et listes principales
   - Dashboard Auditeur → API
   - Dashboard HSE → API
   - Dashboard Chef de Projet → API
   - Mes Audits → API
   - Mes NC → API

2. **Jour 2** : Wizard Nouvel Audit et formulaires
   - Création d'audit via API
   - Upload de photos
   - Génération de rapport PDF

3. **Jour 3** : Fonctionnalités avancées
   - Analyse IA photo
   - Chat Assistant
   - Statistiques avec graphiques réels
   - Notifications

### Phase 2 : Migrations et Backend (1-2 jours)
1. Créer la migration initiale Alembic
2. Ajouter les index de base de données
3. Implémenter les endpoints manquants (notifications, upload, stats)
4. Implémenter les règles métier (visite préalable, validation AT, etc.)

### Phase 3 : Tests et Qualité (1-2 jours)
1. Tests backend (Pytest)
2. Tests frontend (Vitest + Playwright)
3. Linting et formatage
4. Correction des bugs identifiés

### Phase 4 : Sécurité et Performance (1 jour)
1. Configuration production (JWT_SECRET, etc.)
2. Rate limiting
3. Optimisation des requêtes
4. Cache si nécessaire

### Phase 5 : Documentation finale (0.5 jour)
1. Mise à jour README
2. Documentation API complète
3. Guide utilisateur

---

## 📝 CHECKLIST DE VALIDATION FINALE

### Fonctionnalités
- [ ] Login/Logout fonctionnel
- [ ] RBAC strict : chaque rôle voit uniquement ses pages
- [ ] Création d'audit complète (wizard 4 étapes)
- [ ] Gestion des NC (création, validation, résolution)
- [ ] Statistiques avec graphiques réels
- [ ] Analyse IA photo fonctionnelle
- [ ] Chat Assistant IA opérationnel
- [ ] Notifications en temps réel
- [ ] Génération de rapports PDF

### Technique
- [ ] Toutes les migrations Alembic appliquées
- [ ] Tests passent (≥80% coverage)
- [ ] Linting sans erreurs
- [ ] Build production réussi
- [ ] Docker Compose fonctionne (`make dev`)

### Sécurité
- [ ] JWT_SECRET changé en production
- [ ] Rate limiting activé
- [ ] Validation des uploads
- [ ] Pas de secrets dans le code

### Documentation
- [ ] README à jour
- [ ] API documentée (Swagger)
- [ ] Collection Postman complète

---

## 🛠️ COMMANDES UTILES

```bash
# Démarrage complet
make dev

# Migrations
make migrate
make migration  # Créer une nouvelle migration

# Seed (données de test)
make seed

# Tests
make test
make test-backend
make test-frontend
make test-e2e

# Linting
make lint
make format

# Installation IA
make install-ollama

# Logs
make logs
make logs-api
make logs-web

# Shell
make shell-api  # Accès au conteneur API
make shell-db   # Accès à PostgreSQL

# Nettoyage
make clean      # Supprime tout (conteneurs + volumes)
```

---

## 📞 PROCHAINES ÉTAPES IMMÉDIATES

1. **Connecter le frontend au backend** : Commencer par les Dashboards
2. **Créer la migration initiale** : Alembic pour versionner le schéma DB
3. **Implémenter les endpoints manquants** : Notifications, upload, stats
4. **Tester l'intégration** : Vérifier que tout fonctionne end-to-end

**Temps estimé total** : 5-7 jours de développement pour finaliser complètement le projet.

