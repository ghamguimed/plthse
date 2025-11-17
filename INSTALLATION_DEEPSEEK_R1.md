# Installation DeepSeek-R1 (Gratuit via Ollama)

## ✅ Configuration terminée

L'application est maintenant configurée pour utiliser **DeepSeek-R1** en local via Ollama, **100% gratuit**.

## 📥 Télécharger le modèle DeepSeek-R1

Le modèle doit être téléchargé une seule fois. Cela peut prendre plusieurs minutes selon votre connexion (le modèle fait ~5.2 GB).

### Option 1 : Via Docker Compose (Recommandé)

```bash
docker-compose exec ollama ollama pull deepseek-r1
```

### Option 2 : Via Ollama directement

Si Ollama est accessible depuis votre machine :

```bash
ollama pull deepseek-r1
```

## ⏱️ Temps de téléchargement

- **Taille du modèle** : ~5.2 GB
- **Temps estimé** : 5-15 minutes selon votre connexion Internet
- **Espace disque requis** : ~6 GB

## ✅ Vérifier l'installation

Une fois le téléchargement terminé, vérifiez que le modèle est installé :

```bash
docker-compose exec ollama ollama list
```

Vous devriez voir `deepseek-r1` dans la liste.

## 🚀 Utilisation

Une fois le modèle installé :

1. **L'API est déjà configurée** pour utiliser DeepSeek-R1
2. **Ouvrez l'application** : http://localhost:3000
3. **Testez l'assistant IA** ou l'analyse de photos
4. **L'IA fonctionne 100% gratuitement** en local

## 📊 Avantages de DeepSeek-R1

✅ **100% Gratuit** : Pas de coûts, pas de quotas
✅ **Local** : Vos données restent sur votre machine
✅ **Rapide** : Réponses en quelques secondes
✅ **Complet** : Tous les standards et checklists OCP sont intégrés

## 🔧 Configuration actuelle

- **Service Ollama** : Démarré et accessible sur `http://ollama:11434`
- **Modèle** : `deepseek-r1`
- **Base de connaissances** : Tous les standards et checklists OCP chargés
- **Timeout** : 120 secondes pour les réponses longues

## ⚠️ Dépannage

### Le modèle n'est pas trouvé

Si vous voyez l'erreur "Modèle deepseek-r1 non trouvé" :

```bash
docker-compose exec ollama ollama pull deepseek-r1
```

### Ollama ne démarre pas

Vérifiez les logs :

```bash
docker-compose logs ollama
```

### Réponses lentes

- C'est normal au premier lancement (le modèle se charge en mémoire)
- Les réponses suivantes seront plus rapides
- Le modèle utilise votre CPU/RAM local

## 📝 Note

Le modèle DeepSeek-R1 est téléchargé une seule fois et stocké dans le volume Docker `ollama_data`. Il sera disponible à chaque redémarrage.


