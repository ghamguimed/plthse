# Commandes pour voir les logs

## Logs de tous les services
```bash
docker-compose logs
```

## Logs d'un service spécifique

### Logs du frontend (web)
```bash
docker-compose logs web
```

### Logs du backend (API)
```bash
docker-compose logs api
```

### Logs de la base de données
```bash
docker-compose logs db
```

### Logs d'Ollama
```bash
docker-compose logs ollama
```

### Logs de pgAdmin
```bash
docker-compose logs pgadmin
```

## Logs en temps réel (suivi continu)
```bash
docker-compose logs -f
```

### Suivi d'un service spécifique
```bash
docker-compose logs -f web
docker-compose logs -f api
```

## Dernières lignes des logs

### 50 dernières lignes
```bash
docker-compose logs --tail 50
```

### 100 dernières lignes d'un service
```bash
docker-compose logs --tail 100 api
docker-compose logs --tail 100 web
```

## Filtrer les logs

### Filtrer par mot-clé (PowerShell)
```powershell
docker-compose logs api | Select-String -Pattern "error|Error|login|Login" -Context 2
```

### Filtrer par mot-clé (Bash/Linux)
```bash
docker-compose logs api | grep -i "error\|login"
```

## Commandes utiles pour le débogage

### Voir les logs du frontend avec filtrage
```powershell
docker-compose logs web --tail 50 | Select-String -Pattern "error|Error|compiled|Compiled" -Context 1
```

### Voir les logs de l'API avec filtrage
```powershell
docker-compose logs api --tail 50 | Select-String -Pattern "POST|GET|error|Error|Exception" -Context 2
```

### Voir les logs depuis un timestamp
```bash
docker-compose logs --since 10m api
```

### Voir les logs jusqu'à un timestamp
```bash
docker-compose logs --until 10m api
```

## Exemples pratiques

### Voir les erreurs récentes du frontend
```powershell
docker-compose logs web --tail 100 | Select-String -Pattern "Error|error|failed|Failed" -Context 3
```

### Voir les requêtes API récentes
```powershell
docker-compose logs api --tail 100 | Select-String -Pattern "POST|GET|PUT|DELETE" -Context 1
```

### Suivre les logs en temps réel (tous services)
```bash
docker-compose logs -f
```

### Suivre uniquement les logs de l'API
```bash
docker-compose logs -f api
```



