# Optimisations Urgentes pour l'IA - Résolution des Timeouts

## Problème identifié
L'IA ne répondait pas car Ollama générait des erreurs 500 avec des timeouts de 2+ minutes. Le prompt système et la base de connaissances étaient trop volumineux.

## Optimisations appliquées

### 1. Réduction drastique de la base de connaissances
- **Avant** : Chargement de tous les standards + 20 checklist items + templates JSON
- **Après** : Seulement 5 standards + 5 checklist items, limités à 200 caractères chacun
- **Fichier** : `backend/app/services/ai_service.py`

### 2. Prompt système ultra-court
- **Avant** : ~50 lignes de prompt détaillé
- **Après** : 1 ligne condensée avec les informations essentielles
- **Fichier** : `backend/app/api/v1/ai.py` (endpoint `/ai/chat`)

### 3. Désactivation de la base de connaissances pour le chat
- **Changement** : `db=None` au lieu de `db=db` dans les appels `_call_ollama`
- **Raison** : La base de connaissances ralentit trop Ollama, le prompt système suffit
- **Fichiers** :
  - `backend/app/api/v1/ai.py` (endpoint `/ai/chat`)
  - `backend/app/api/v1/ai.py` (endpoint `/ai/analyze-photo`)

### 4. Timeout réduit
- **Avant** : 60 secondes
- **Après** : 30 secondes
- **Fichier** : `backend/app/services/ai_service.py`

## Résultat attendu
- Réponses en moins de 30 secondes
- Pas de timeouts Ollama
- Fonctionnalité préservée (le prompt système contient les infos essentielles)

## Test
1. Ouvrir l'assistant IA
2. Poser une question simple (ex: "Comment classer une NC en gravité CRITIQUE?")
3. Vérifier que la réponse arrive dans les 30 secondes

## Si le problème persiste
Options supplémentaires :
1. Utiliser un modèle plus rapide (llama3.2:1b au lieu de llama3:8b)
2. Réduire encore plus le prompt système
3. Désactiver complètement l'historique de conversation



