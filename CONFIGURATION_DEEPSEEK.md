# Configuration DeepSeek API (Gratuite) ✅

## ✅ Migration terminée

L'application utilise maintenant **DeepSeek API** au lieu d'OpenAI. DeepSeek est **gratuit** avec des limites généreuses.

## 🔑 Obtenir une clé API DeepSeek

1. **Allez sur** : https://platform.deepseek.com
2. **Créez un compte** ou connectez-vous
3. **Allez dans "API Keys"** (Clés API)
4. **Créez une nouvelle clé API**
5. **Copiez la clé** (elle commence par `sk-...`)

## ⚙️ Configurer la clé API

### Option 1 : Docker Compose (Recommandé)

Modifiez `docker-compose.yml` ligne 30 :

```yaml
DEEPSEEK_API_KEY: ${DEEPSEEK_API_KEY:-votre-cle-api-ici}
```

Ou créez un fichier `.env` à la racine du projet :

```env
DEEPSEEK_API_KEY=sk-votre-cle-api-ici
DEEPSEEK_MODEL=deepseek-chat
```

### Option 2 : Variables d'environnement système

```bash
export DEEPSEEK_API_KEY=sk-votre-cle-api-ici
export DEEPSEEK_MODEL=deepseek-chat
```

## 🚀 Redémarrer l'API

Après avoir configuré la clé API :

```bash
docker-compose restart api
```

## ✅ Test

1. Ouvrez l'application : http://localhost:3000
2. Connectez-vous
3. Ouvrez l'assistant IA (icône de chat en bas à droite)
4. Posez une question, par exemple :
   - "Quels sont les EPI obligatoires pour les travaux en hauteur ?"
   - "Comment classer une NC en gravité CRITIQUE ?"

## 💰 Avantages de DeepSeek

✅ **Gratuit** : Pas besoin de payer
✅ **Limites généreuses** : Beaucoup de requêtes gratuites
✅ **Rapide** : Réponses en quelques secondes
✅ **Compatible OpenAI** : Utilise le même format d'API

## 📊 Modèles disponibles

- **deepseek-chat** (par défaut) : Modèle conversationnel gratuit
- **deepseek-coder** : Spécialisé pour le code (si besoin)

## 🔧 Configuration actuelle

- **Base URL** : `https://api.deepseek.com`
- **Modèle** : `deepseek-chat`
- **Timeout** : 120 secondes
- **Max tokens** : 4000 tokens par réponse

## ⚠️ Dépannage

### Erreur "DEEPSEEK_API_KEY n'est pas configurée"
- Vérifiez que la clé est bien définie dans `docker-compose.yml` ou `.env`
- Redémarrez l'API : `docker-compose restart api`

### Erreur "Clé API DeepSeek invalide"
- Vérifiez que la clé est complète et correcte
- Assurez-vous qu'elle commence par `sk-`
- Obtenez une nouvelle clé sur https://platform.deepseek.com

### Erreur "Quota dépassé"
- Consultez votre compte sur https://platform.deepseek.com
- Vérifiez vos limites d'utilisation

## 📝 Notes

- DeepSeek est compatible avec l'API OpenAI, donc le code reste similaire
- Les prompts et la base de connaissances fonctionnent de la même manière
- Le frontend affiche maintenant "Propulsé par DeepSeek AI"


