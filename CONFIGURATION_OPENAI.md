# Configuration OpenAI ChatGPT - Terminée ✅

## Clé API configurée

Votre clé API OpenAI a été configurée dans `docker-compose.yml` :
- **Clé API** : Configurée (commence par `sk-proj-...`)
- **Modèle** : `gpt-3.5-turbo` (par défaut)

## Services démarrés

✅ **API** : Démarrée et fonctionnelle avec OpenAI
✅ **Base de données** : Opérationnelle
✅ **Frontend** : Opérationnel
✅ **pgAdmin** : Opérationnel

## Test de l'IA

1. Ouvrez l'application : http://localhost:3000
2. Connectez-vous
3. Ouvrez l'assistant IA (icône de chat en bas à droite)
4. Posez une question, par exemple :
   - "Quels sont les EPI obligatoires pour les travaux en hauteur ?"
   - "Comment classer une NC en gravité CRITIQUE ?"
   - "Quels permis sont nécessaires pour des travaux en espaces confinés ?"

## Avantages de ChatGPT

✅ **Réponses rapides** : Quelques secondes au lieu de minutes
✅ **Meilleure compréhension** : Contexte mieux géré
✅ **Base de connaissances complète** : Tous les standards et checklists sont inclus
✅ **Pas de ressources locales** : Pas besoin de CPU/RAM pour l'IA

## Coûts

- **GPT-3.5-turbo** : ~$0.0015-0.002 par 1000 tokens
- Une conversation typique : ~$0.01-0.05
- Très économique pour un usage professionnel

## Modèle utilisé

Par défaut : **gpt-3.5-turbo**

Pour utiliser GPT-4 (plus précis mais plus cher), modifiez dans `docker-compose.yml` :
```yaml
OPENAI_MODEL: ${OPENAI_MODEL:-gpt-4}
```

Puis redémarrez :
```bash
docker-compose restart api
```

## Dépannage

### L'IA ne répond pas
1. Vérifiez que la clé API est correcte dans `docker-compose.yml`
2. Vérifiez les logs : `docker-compose logs api`
3. Vérifiez que votre compte OpenAI a des crédits

### Erreur "Invalid API Key"
- Vérifiez que la clé API est complète et correcte
- Assurez-vous qu'elle n'a pas expiré

### Réponses lentes
- C'est normal, ChatGPT prend 2-5 secondes
- Si c'est très lent, vérifiez votre connexion Internet

## Sécurité

⚠️ **Important** : La clé API est visible dans `docker-compose.yml`. Pour la production :
1. Utilisez un fichier `.env` (non versionné)
2. Ne commitez jamais la clé API dans Git
3. Utilisez des secrets Docker ou un gestionnaire de secrets



