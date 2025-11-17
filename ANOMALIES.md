# Anomalies identifiées et corrections

## ✅ Corrections effectuées

### 1. Endpoints Visites préalables - CORRIGÉ
- ✅ Endpoint pour créer une visite préalable (`POST /api/v1/visites-prealables`)
- ✅ Endpoint pour valider une visite préalable (`POST /api/v1/visites-prealables/{id}/valider`)
- ✅ Endpoint pour rejeter une visite préalable (`POST /api/v1/visites-prealables/{id}/rejeter`)
- ✅ Endpoint pour lister les visites préalables (`GET /api/v1/visites-prealables`)
- ✅ Schéma VisitePrealable créé (`app/schemas/visite_prealable.py`)

### 2. Import corrigé - CORRIGÉ
- ✅ Correction de l'import Anomalie dans report_service.py
- ✅ Correction de la version bcrypt dans requirements.txt

### 3. Validation email - CORRIGÉ
- ✅ Correction de la validation EmailStr qui rejetait les domaines .local
- ✅ Utilisation d'un validator personnalisé pour permettre .local (tests)

## 2. Migrations Alembic
- ❌ Pas de migration initiale créée
- ⚠️ Les tables sont créées via `Base.metadata.create_all()` en mode DEBUG

## 3. Frontend incomplet
- ❌ Pages manquantes : interventions, AT, permis, anomalies détaillées
- ❌ Pas de protection de routes (middleware auth)
- ❌ Pas de gestion d'erreurs globale

## 4. Tests
- ⚠️ Tests basiques seulement
- ❌ Pas de tests d'intégration complets
- ❌ Pas de tests E2E

## 5. Documentation API
- ⚠️ Collection Postman basique
- ❌ Pas d'exemples de requêtes complètes

## 6. Sécurité
- ⚠️ JWT_SECRET par défaut ("change_me_in_production")
- ⚠️ Pas de validation de taille de fichier upload
- ⚠️ Pas de rate limiting

## 7. Gestion des erreurs
- ⚠️ Pas de gestion d'erreurs centralisée
- ⚠️ Messages d'erreur pas toujours clairs

## 8. Performance
- ⚠️ Pas de cache
- ⚠️ Pas de pagination optimisée
- ⚠️ Pas d'index sur certaines colonnes fréquemment interrogées

