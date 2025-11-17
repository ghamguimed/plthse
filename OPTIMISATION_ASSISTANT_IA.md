# Optimisation de l'Assistant IA - Résolution du problème de timeout

## Problème identifié
L'assistant IA tournait indéfiniment sans répondre aux questions des utilisateurs.

## Solutions implémentées

### 1. Réduction du timeout backend
- **Fichier**: `backend/app/services/ai_service.py`
- **Modification**: Timeout réduit de 120 secondes à 60 secondes
- **Raison**: Éviter les blocages prolongés et forcer une réponse plus rapide

### 2. Ajout de timeout côté frontend
- **Fichiers**: 
  - `frontend/components/ChatAssistant.tsx`
  - `frontend/lib/api.ts`
- **Modifications**:
  - Timeout de 60 secondes configuré dans axios
  - Gestion d'erreur améliorée pour les timeouts
  - Message d'erreur explicite si la requête prend trop de temps

### 3. Optimisation du prompt système
- **Fichier**: `backend/app/api/v1/ai.py`
- **Modification**: Prompt système réduit de ~50 lignes à ~10 lignes
- **Raison**: Réduire la charge de traitement pour Ollama et accélérer les réponses
- **Contenu conservé**: Toutes les informations essentielles (standards, checklists, règles, EPI, EPC, NC)

### 4. Réduction de la base de connaissances chargée
- **Fichier**: `backend/app/services/ai_service.py`
- **Modification**: Nombre de checklist items chargés réduit de 50 à 20
- **Raison**: Réduire la taille du contexte envoyé à Ollama

## Résultat attendu
- Réponses plus rapides (timeout de 60s au lieu de bloquage infini)
- Messages d'erreur clairs si la requête prend trop de temps
- Performance améliorée grâce au prompt optimisé
- Meilleure expérience utilisateur avec feedback immédiat

## Test recommandé
1. Ouvrir l'assistant IA dans l'interface
2. Poser une question simple (ex: "Comment classer une NC en gravité CRITIQUE?")
3. Vérifier que la réponse arrive dans les 60 secondes
4. Si timeout, vérifier le message d'erreur affiché

## Notes
- Le timeout de 60 secondes est un compromis entre performance et qualité de réponse
- Si les réponses sont encore trop lentes, on peut réduire davantage le prompt ou augmenter les ressources Ollama
- Les logs backend peuvent être consultés avec `docker-compose logs api` pour diagnostiquer les problèmes



