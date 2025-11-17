# Migration d'Ollama vers OpenAI ChatGPT

## Changements effectués

### 1. Configuration
- **Fichier**: `backend/app/core/config.py`
- **Changements**:
  - Supprimé: `OLLAMA_HOST`, `OLLAMA_MODEL`
  - Ajouté: `OPENAI_API_KEY`, `OPENAI_MODEL` (par défaut: `gpt-3.5-turbo`)

### 2. Service IA
- **Fichier**: `backend/app/services/ai_service.py`
- **Changements**:
  - Méthode `_call_ollama()` remplacée par `_call_openai()`
  - Utilisation de l'API OpenAI avec `AsyncOpenAI`
  - Support complet de la base de connaissances préservé

### 3. Docker Compose
- **Fichier**: `docker-compose.yml`
- **Changements**:
  - Service `ollama` supprimé
  - Volume `ollama_data` supprimé
  - Variables d'environnement `OPENAI_API_KEY` et `OPENAI_MODEL` ajoutées
  - Dépendance `ollama` supprimée du service `api`

### 4. Frontend
- **Fichier**: `frontend/components/ChatAssistant.tsx`
- **Changements**:
  - Texte mis à jour: "Propulsé par OpenAI ChatGPT"

### 5. Dépendances
- **Fichier**: `backend/requirements.txt`
- **Ajouté**: `openai==1.3.0`

## Configuration requise

### 1. Obtenir une clé API OpenAI
1. Allez sur https://platform.openai.com/api-keys
2. Créez un compte ou connectez-vous
3. Créez une nouvelle clé API
4. Copiez la clé (elle commence par `sk-...`)

### 2. Configurer la clé API

**Option 1: Fichier `.env` (recommandé)**
Créez un fichier `.env` à la racine du projet :
```env
OPENAI_API_KEY=sk-votre-cle-api-ici
OPENAI_MODEL=gpt-3.5-turbo
```

**Option 2: Variables d'environnement système**
```bash
export OPENAI_API_KEY=sk-votre-cle-api-ici
export OPENAI_MODEL=gpt-3.5-turbo
```

**Option 3: Docker Compose**
Modifiez `docker-compose.yml` ou créez un fichier `.env` :
```env
OPENAI_API_KEY=sk-votre-cle-api-ici
OPENAI_MODEL=gpt-3.5-turbo
```

## Modèles disponibles

- **gpt-3.5-turbo** (recommandé) : Rapide et économique, parfait pour la plupart des cas
- **gpt-4** : Plus précis mais plus lent et plus cher
- **gpt-4-turbo-preview** : Version améliorée de GPT-4

## Avantages de ChatGPT vs Ollama

✅ **Avantages**:
- Réponses beaucoup plus rapides (quelques secondes vs minutes)
- Meilleure compréhension du contexte
- Pas besoin de ressources locales (CPU/RAM)
- Mises à jour automatiques du modèle
- Support multilingue excellent

⚠️ **Considérations**:
- Nécessite une connexion Internet
- Coûts selon l'utilisation (voir tarifs OpenAI)
- Données envoyées à OpenAI (vérifiez la politique de confidentialité)

## Coûts estimés

Avec GPT-3.5-turbo :
- ~$0.0015 par 1000 tokens d'entrée
- ~$0.002 par 1000 tokens de sortie
- Une conversation typique coûte environ $0.01-0.05

## Démarrage

1. Configurez votre clé API (voir ci-dessus)
2. Reconstruisez le conteneur API :
   ```bash
   docker-compose build api
   docker-compose up -d api
   ```
3. Testez l'assistant IA dans l'interface

## Dépannage

### Erreur "OPENAI_API_KEY n'est pas configurée"
- Vérifiez que la variable d'environnement est bien définie
- Redémarrez le conteneur API après avoir ajouté la clé

### Erreur "Invalid API Key"
- Vérifiez que votre clé API est correcte
- Assurez-vous que votre compte OpenAI a des crédits disponibles

### Réponses lentes
- C'est normal, ChatGPT prend quelques secondes
- Si c'est trop lent, vérifiez votre connexion Internet



