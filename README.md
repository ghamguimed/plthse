# Plateforme HSE - Audit et Autorisations de Travail

Plateforme complète de gestion HSE (Hygiène, Sécurité, Environnement) pour les audits et autorisations de travail, avec intégration d'IA locale (Llama via Ollama).

## 🎯 Fonctionnalités principales

- **Gestion des interventions** : Création, édition, reconduction, clôture
- **Autorisations de travail (AT)** : Gestion complète avec validation HSE
- **Permis spécifiques** : Feu, fouille, consignation, espaces confinés, travaux en hauteur, circulation
- **Audits HSE** : Basés sur les checklists officielles (Excel)
- **Gestion des anomalies** : Suivi et actions correctives
- **Rapports PDF** : Génération automatique
- **IA locale** : Assistant HSE intelligent via Llama (Ollama)

## 🛠️ Stack technique

- **Backend** : Python FastAPI + SQLAlchemy + Alembic
- **Base de données** : PostgreSQL
- **Frontend** : Next.js 14 (App Router) + TypeScript + Tailwind CSS
- **IA** : Ollama (Llama 3.x)
- **Conteneurisation** : Docker Compose
- **Tests** : Pytest (backend), Vitest + Playwright (frontend)

## 🚀 Installation et exécution

### Prérequis

- Docker et Docker Compose
- Make (optionnel, pour utiliser les commandes make)

### Démarrage rapide

```bash
# Cloner le projet
git clone <repository-url>
cd hseplat

# Lancer tous les services
make dev
# ou
docker-compose up -d
```

Les services seront disponibles sur :
- **Frontend** : http://localhost:3000
- **Backend API** : http://localhost:8000
- **API Documentation** : http://localhost:8000/docs
- **pgAdmin** : http://localhost:5050

### 📋 Guides disponibles

- **[GUIDE_DEMARRAGE.md](GUIDE_DEMARRAGE.md)** : Guide pas-à-pas pour démarrer le projet
- **[PLAN_ACTION.md](PLAN_ACTION.md)** : Plan détaillé pour finaliser l'intégration frontend-backend
- **[ANOMALIES.md](ANOMALIES.md)** : Liste des anomalies connues et corrections

### Commandes Make disponibles

```bash
make dev          # Lancer tous les services en mode développement
make build        # Construire les images Docker
make migrate      # Appliquer les migrations Alembic
make seed         # Importer les données de test (utilisateurs, checklists)
make test         # Exécuter tous les tests
make lint         # Vérifier le code (Ruff, Black, ESLint, Prettier)
make clean        # Nettoyer les conteneurs et volumes
```

## 📁 Structure du projet

```
hseplat/
├── backend/              # API FastAPI
│   ├── app/
│   │   ├── api/v1/      # Endpoints API
│   │   ├── core/        # Configuration, sécurité
│   │   ├── models/      # Modèles SQLAlchemy
│   │   ├── schemas/     # Schémas Pydantic
│   │   ├── services/    # Logique métier
│   │   └── utils/       # Utilitaires
│   ├── migrations/      # Migrations Alembic
│   └── tests/           # Tests Pytest
├── frontend/            # Application Next.js
│   ├── app/             # Pages et routes
│   ├── components/      # Composants React
│   └── lib/             # Utilitaires frontend
├── docs/                # Documentation
├── docker-compose.yml   # Configuration Docker
└── Makefile            # Commandes automatisées
```

## 👥 Comptes de test

Après le seed initial, les comptes suivants sont disponibles :

| Email | Mot de passe | Rôle |
|-------|-------------|------|
| admin@hse.local | admin123 | ADMIN |
| hse@hse.local | hse123 | HSE |
| auditeur@hse.local | auditeur123 | AUDITEUR |
| chef.projet@hse.local | chef123 | PM |

## 🔐 Authentification

L'API utilise JWT avec access token et refresh token. Les tokens sont stockés dans des cookies HTTP-only pour la sécurité.

## 📊 Standards HSE implémentés

- S-HSE-SEC-31 : Standard Autorisation de travail
- S-HSE-SEC-29 : Standard Travail en hauteur
- S-HSE-SEC-23 : Standard Pénétration dans un Espace Confiné
- S-HSE-SEC-22 : Standard Consignation-Déconsignation
- S-HSE-21 : Standard Circulation à OCP

## 🤖 IA locale (Llama)

L'IA est accessible via l'endpoint `/api/v1/ai/*` et peut :
- Classer le niveau de risque d'une intervention
- Suggérer les permis requis
- Recommander des mesures préventives (EPI, EPC)
- Analyser et résumer les visites préalables et audits

**Important** : Avant d'utiliser l'IA, installer le modèle Llama :
```bash
make install-ollama
# ou
docker-compose exec ollama ollama pull llama3
```

## 📝 Documentation

- [Architecture technique](docs/Architecture.md)
- [API Documentation](http://localhost:8000/docs) (Swagger)
- [Collection Postman](docs/API.postman_collection.json)

## 🧪 Tests

```bash
# Backend
cd backend
pytest

# Frontend
cd frontend
npm test
npm run test:e2e
```

## 🔧 Configuration

Les variables d'environnement sont définies dans `docker-compose.yml` et peuvent être surchargées via un fichier `.env`.

Variables principales :
- `DATABASE_URL` : URL de connexion PostgreSQL
- `JWT_SECRET` : Secret pour signer les tokens JWT
- `OLLAMA_HOST` : URL du service Ollama
- `OLLAMA_MODEL` : Modèle IA à utiliser (par défaut: llama3)

## 📄 Licence

GHAMGUI Mohammed Amine - Tous droits réservés
