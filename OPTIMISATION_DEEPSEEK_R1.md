# Optimisation DeepSeek-R1 - Problème de Performance

## Problème identifié

Le modèle DeepSeek-R1 est très lourd (5.5 GiB) et nécessite beaucoup de RAM. Sur un système avec peu de RAM disponible, le chargement peut prendre plusieurs minutes.

## Solutions appliquées

### 1. Timeouts augmentés
- **Frontend** : 300 secondes (5 minutes)
- **Backend** : 300 secondes (5 minutes)
- **Ollama** : 10 minutes pour le chargement du modèle

### 2. Base de connaissances réduite
- Limite : 1000 caractères (au lieu de 1500)
- Prompts plus courts = chargement plus rapide

### 3. Réponses optimisées
- `num_predict` : 2000 tokens (au lieu de 3000)
- `num_ctx` : 2048 (contexte réduit)

### 4. Ollama configuré
- `OLLAMA_LOAD_TIMEOUT=10m0s` : Timeout de chargement augmenté
- `OLLAMA_KEEP_ALIVE=10m0s` : Modèle gardé en mémoire plus longtemps

## Comportement attendu

### Première requête
- **Temps** : 2-3 minutes (chargement du modèle en mémoire)
- **Cause** : Le modèle de 5.5 GiB doit être chargé depuis le disque

### Requêtes suivantes
- **Temps** : 30-60 secondes (modèle déjà en mémoire)
- **Cause** : Le modèle reste en mémoire grâce à `OLLAMA_KEEP_ALIVE`

## Si le problème persiste

### Option 1 : Utiliser un modèle plus léger
```bash
# Dans docker-compose.yml, changer :
OLLAMA_MODEL: ${OLLAMA_MODEL:-llama3:8b}

# Puis :
docker-compose exec ollama ollama pull llama3:8b
docker-compose restart api
```

### Option 2 : Augmenter la RAM Docker
- Ouvrir Docker Desktop
- Settings → Resources → Memory
- Augmenter à 8 GB minimum

### Option 3 : Réduire encore la base de connaissances
- Dans `backend/app/services/ai_service.py`
- Réduire `max_kb_length` à 500 caractères

## Vérification

Pour vérifier que le modèle est chargé :
```bash
docker-compose logs ollama | grep "model weights"
```

Si vous voyez "model weights device=CPU size=4.9 GiB", le modèle est chargé.

