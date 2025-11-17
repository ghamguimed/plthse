.PHONY: dev build migrate seed test lint clean install-ollama

# Variables
COMPOSE = docker-compose
BACKEND_DIR = backend
FRONTEND_DIR = frontend

# Démarrage en développement
dev:
	@echo "🚀 Démarrage de tous les services..."
	$(COMPOSE) up -d
	@echo "⏳ Attente du démarrage de la base de données..."
	@powershell -Command "Start-Sleep -Seconds 5"
	@echo "📦 Application des migrations..."
	@make migrate
	@echo "🌱 Import des données de test..."
	@make seed
	@echo "✅ Services démarrés !"
	@echo "   Frontend: http://localhost:3000"
	@echo "   Backend:  http://localhost:8000/docs"
	@echo "   pgAdmin:  http://localhost:5050"

# Construction des images
build:
	$(COMPOSE) build

# Arrêt des services
stop:
	$(COMPOSE) stop

# Arrêt et suppression des conteneurs
down:
	$(COMPOSE) down

# Nettoyage complet
clean:
	$(COMPOSE) down -v
	@echo "🧹 Conteneurs et volumes supprimés"

# Migrations Alembic
migrate:
	$(COMPOSE) exec api alembic upgrade head

# Création d'une nouvelle migration
migration:
	@read -p "Nom de la migration: " name; \
	$(COMPOSE) exec api alembic revision --autogenerate -m "$$name"

# Seed de la base de données
seed:
	$(COMPOSE) exec api python -m app.scripts.seed

# Installation du modèle Ollama
install-ollama:
	@echo "📥 Installation du modèle Llama 3..."
	@echo "⏳ Vérification des services..."
	@$(COMPOSE) ps ollama | findstr /C:"Up" >nul || $(COMPOSE) up -d ollama
	@echo "⏳ Attente du démarrage d'Ollama..."
	@powershell -Command "Start-Sleep -Seconds 5"
	@$(COMPOSE) exec ollama ollama pull llama3
	@echo "✅ Modèle installé !"

# Tests backend
test-backend:
	$(COMPOSE) exec api pytest -v

# Tests frontend
test-frontend:
	cd $(FRONTEND_DIR) && npm test

# Tests E2E
test-e2e:
	cd $(FRONTEND_DIR) && npm run test:e2e

# Tous les tests
test: test-backend test-frontend

# Linting backend
lint-backend:
	$(COMPOSE) exec api ruff check .
	$(COMPOSE) exec api black --check .

# Formatage backend
format-backend:
	$(COMPOSE) exec api black .
	$(COMPOSE) exec api ruff check --fix .

# Linting frontend
lint-frontend:
	cd $(FRONTEND_DIR) && npm run lint

# Formatage frontend
format-frontend:
	cd $(FRONTEND_DIR) && npm run format

# Linting complet
lint: lint-backend lint-frontend

# Formatage complet
format: format-backend format-frontend

# Logs
logs:
	$(COMPOSE) logs -f

# Logs API
logs-api:
	$(COMPOSE) logs -f api

# Logs Web
logs-web:
	$(COMPOSE) logs -f web

# Shell API
shell-api:
	$(COMPOSE) exec api bash

# Shell DB
shell-db:
	$(COMPOSE) exec db psql -U hse_user -d hse

# Redémarrage
restart:
	$(COMPOSE) restart

# Statut des services
status:
	$(COMPOSE) ps

