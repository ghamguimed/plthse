# Guide DeepSeek-R1 (Gratuit via Ollama)

## ✅ Configuration terminée

L'application est maintenant configurée pour utiliser **DeepSeek-R1** en local via Ollama, **100% gratuit**.

## 📥 Télécharger le modèle DeepSeek-R1

Le modèle doit être téléchargé. Cela peut prendre 10-20 minutes selon votre connexion (le modèle fait ~5.2 GB).

### Commande de téléchargement

```bash
docker-compose exec ollama ollama pull deepseek-r1
```

### Alternative : Utiliser temporairement llama3

Si vous voulez tester immédiatement sans attendre le téléchargement, vous pouvez utiliser `llama3` qui est déjà installé :

1. Modifiez `docker-compose.yml` ligne 44 :
   ```yaml
   OLLAMA_MODEL: ${OLLAMA_MODEL:-llama3}
   ```

2. Redémarrez l'API :
   ```bash
   docker-compose restart api
   ```

## ✅ Vérifier l'installation

Une fois le téléchargement terminé, vérifiez :

```bash
docker-compose exec ollama ollama list
```

Vous devriez voir `deepseek-r1` dans la liste.

## 🔄 Passer à DeepSeek-R1 après téléchargement

Une fois `deepseek-r1` téléchargé :

1. Modifiez `docker-compose.yml` ligne 44 :
   ```yaml
   OLLAMA_MODEL: ${OLLAMA_MODEL:-deepseek-r1}
   ```

2. Redémarrez l'API :
   ```bash
   docker-compose restart api
   ```

## 🚀 Utilisation

Une fois le modèle installé :

1. **Ouvrez l'application** : http://localhost:3000
2. **Testez l'assistant IA** ou l'analyse de photos
3. **L'IA fonctionne 100% gratuitement** en local

## 📊 Avantages de DeepSeek-R1

✅ **100% Gratuit** : Pas de coûts, pas de quotas
✅ **Local** : Vos données restent sur votre machine
✅ **Rapide** : Réponses en quelques secondes
✅ **Complet** : Tous les standards et checklists OCP sont intégrés

## ⚠️ Dépannage

### Le modèle n'est pas trouvé

Si vous voyez l'erreur "Modèle non trouvé" :

```bash
docker-compose exec ollama ollama pull deepseek-r1
```

### Réponses lentes

- C'est normal au premier lancement (le modèle se charge en mémoire)
- Les réponses suivantes seront plus rapides
- Le modèle utilise votre CPU/RAM local

## 📝 Note

Le modèle est téléchargé une seule fois et stocké dans le volume Docker `ollama_data`. Il sera disponible à chaque redémarrage.


