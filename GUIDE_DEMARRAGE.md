# 🚀 GUIDE DE DÉMARRAGE RAPIDE

## ÉTAPE 1 : VÉRIFIER L'ENVIRONNEMENT

```bash
# Vérifier que Docker est installé
docker --version
docker-compose --version

# Vérifier que Make est installé (optionnel)
make --version
```

## ÉTAPE 2 : DÉMARRER LES SERVICES

```bash
# Depuis la racine du projet
make dev

# Ou manuellement
docker-compose up -d
```

**Vérification** :
- Frontend : http://localhost:3000
- Backend API : http://localhost:8000
- Documentation API : http://localhost:8000/docs
- pgAdmin : http://localhost:5050

## ÉTAPE 3 : INSTALLER LE MODÈLE IA (Ollama)

```bash
make install-ollama
```

**Vérification** :
```bash
docker-compose exec ollama ollama list
# Devrait afficher : llama3
```

## ÉTAPE 4 : CRÉER LA MIGRATION INITIALE

```bash
# Créer la migration
docker-compose exec api alembic revision --autogenerate -m "Initial migration"

# Appliquer la migration
docker-compose exec api alembic upgrade head
```

## ÉTAPE 5 : SEED LES DONNÉES DE TEST

```bash
make seed
```

**Comptes de test créés** :
- `auditeur@hse.local` / `auditeur123` (Rôle: AUDITEUR)
- `hse@hse.local` / `hse123` (Rôle: HSE)
- `chef.projet@hse.local` / `chef123` (Rôle: PM)

## ÉTAPE 6 : TESTER LA CONNEXION FRONTEND ↔ BACKEND

### 6.1 Tester l'authentification

1. Ouvrir http://localhost:3000
2. Se connecter avec `auditeur@hse.local` / `auditeur123`
3. Vérifier que le dashboard s'affiche

### 6.2 Tester l'API directement

```bash
# Test de santé
curl http://localhost:8000/health

# Test de login (depuis le terminal)
curl -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=auditeur@hse.local&password=auditeur123"
```

## ÉTAPE 7 : COMMENCER L'INTÉGRATION

### 7.1 Connecter le Dashboard Auditeur

**Fichier** : `frontend/components/pages/DashboardAuditeurStrict.tsx`

**Actions** :
1. Importer `api` depuis `@/lib/api`
2. Utiliser `useEffect` pour charger les données
3. Remplacer les données mockées par des appels API :

```typescript
import { useEffect, useState } from 'react'
import api from '@/lib/api'

// Dans le composant
const [auditsEnCours, setAuditsEnCours] = useState([])
const [validationsEnAttente, setValidationsEnAttente] = useState([])

useEffect(() => {
  const loadData = async () => {
    try {
      // Charger les audits en cours
      const auditsRes = await api.get('/audits', {
        params: { statut: 'EN_COURS', limit: 5 }
      })
      setAuditsEnCours(auditsRes.data)

      // Charger les validations en attente
      const anomaliesRes = await api.get('/anomalies', {
        params: { statut: 'OUVERTE', limit: 5 }
      })
      setValidationsEnAttente(anomaliesRes.data)
    } catch (error) {
      console.error('Erreur lors du chargement des données', error)
    }
  }
  loadData()
}, [])
```

### 7.2 Créer l'endpoint de statistiques

**Fichier** : `backend/app/api/v1/reports.py`

**Ajouter** :
```python
@router.get("/stats")
async def get_stats(
    db: Session = Depends(get_db),
    current_user: Utilisateur = Depends(get_current_user)
):
    """Retourne les statistiques globales"""
    # Compter les audits
    total_audits = db.query(Audit).count()
    
    # Compter les anomalies
    total_nc = db.query(Anomalie).count()
    nc_ouvertes = db.query(Anomalie).filter(Anomalie.statut == StatutAnomalie.OUVERTE).count()
    
    # Calculer le taux de conformité
    audits_valides = db.query(Audit).filter(Audit.statut == StatutAudit.VALIDE).count()
    taux_conformite = (audits_valides / total_audits * 100) if total_audits > 0 else 0
    
    return {
        "total_audits": total_audits,
        "total_nc": total_nc,
        "nc_ouvertes": nc_ouvertes,
        "taux_conformite": round(taux_conformite, 2)
    }
```

## ÉTAPE 8 : VÉRIFIER LES LOGS

```bash
# Logs de tous les services
make logs

# Logs de l'API uniquement
make logs-api

# Logs du frontend uniquement
make logs-web
```

## ÉTAPE 9 : TESTS

```bash
# Tests backend
make test-backend

# Tests frontend
make test-frontend

# Tous les tests
make test
```

## ÉTAPE 10 : LINTING

```bash
# Vérifier le code
make lint

# Formater le code
make format
```

---

## 🐛 DÉPANNAGE

### Problème : Les services ne démarrent pas

```bash
# Vérifier les conteneurs
docker-compose ps

# Voir les logs d'erreur
docker-compose logs

# Redémarrer
docker-compose restart
```

### Problème : La base de données n'est pas accessible

```bash
# Vérifier la connexion
docker-compose exec db psql -U hse_user -d hse -c "SELECT 1;"

# Réinitialiser la base (ATTENTION : supprime toutes les données)
make clean
make dev
```

### Problème : Le frontend ne se connecte pas au backend

1. Vérifier que `NEXT_PUBLIC_API_URL` est correct dans `docker-compose.yml`
2. Vérifier les CORS dans `backend/app/core/config.py`
3. Vérifier les logs : `make logs-api`

### Problème : Ollama ne répond pas

```bash
# Vérifier que le service est démarré
docker-compose ps ollama

# Vérifier les logs
docker-compose logs ollama

# Réinstaller le modèle
make install-ollama
```

---

## 📚 RESSOURCES

- **Documentation API** : http://localhost:8000/docs
- **Architecture** : `docs/Architecture.md`
- **Plan d'action** : `PLAN_ACTION.md`
- **Anomalies connues** : `ANOMALIES.md`

---

## ✅ CHECKLIST DE DÉMARRAGE

- [ ] Docker et Docker Compose installés
- [ ] Services démarrés (`make dev`)
- [ ] Migration initiale créée et appliquée
- [ ] Données de test seedées (`make seed`)
- [ ] Modèle IA installé (`make install-ollama`)
- [ ] Frontend accessible sur http://localhost:3000
- [ ] Backend accessible sur http://localhost:8000
- [ ] Login fonctionnel avec un compte de test
- [ ] Documentation API accessible sur http://localhost:8000/docs

---

**Prochaine étape** : Suivre le `PLAN_ACTION.md` pour finaliser l'intégration frontend-backend.

