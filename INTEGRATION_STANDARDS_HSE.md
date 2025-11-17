# 📋 Intégration des Standards HSE OCP

## ✅ Modifications Backend

### 1. Modèles de Base de Données
- **`StandardHse`** : Standards HSE avec code, libellé, description, statut actif
- **`CategorieStandard`** : Catégories/sections d'un standard (ex: "Généralités et R&R")
- **`ExigenceStandard`** : Exigences individuelles avec poids, criticité, ordre
- **`ChecklistItem`** : Réponses d'audit avec type A/B/C/D au lieu de juste conforme/non conforme
- **`Audit`** : Ajout de `standard_id` et `conformite_pourcentage`

### 2. Endpoints API
- `GET /api/v1/standards` : Liste des standards
- `GET /api/v1/standards/{id}` : Détails d'un standard avec catégories et exigences
- `POST /api/v1/standards` : Créer un standard (Admin)
- `POST /api/v1/audits` : Créer un audit avec `standard_id`
- `POST /api/v1/audits/{id}/checklist` : Ajouter/mettre à jour une réponse (A/B/C/D)
- `GET /api/v1/audits/{id}/conformite` : Calcul de conformité selon formule OCP

### 3. Calcul de Conformité
Formule OCP implémentée :
```
Conformité (%) = (A × c) / ((A × c) + (B × c) + (C × c)) × 100
```
- A = Total des poids pour les exigences conformes
- B = Total des poids pour les exigences non conformes
- C = Total des poids pour les exigences partiellement conformes
- D = Non applicable (non inclus dans le calcul)

### 4. Script de Seeding
- `backend/scripts/seed_standards.py` : Insère les 5 standards avec leurs checklists complètes
  - Standard 1: Travaux en Hauteur
  - Standard 2: Autorisation de Travail
  - Standard 3: Consignation et Déconsignation
  - Standard 4: Espaces Confinés
  - Standard 5: Circulation à OCP

### 5. Migration
- `backend/migrations/versions/001_add_standards_hse_structure.py` : Migration pour créer les nouvelles tables

## 📝 Prochaines Étapes Frontend

### À Implémenter :
1. **Composant de sélection de standard** lors de la création d'audit
2. **Composant d'affichage des catégories et exigences** avec possibilité de répondre A/B/C/D
3. **Affichage du calcul de conformité en temps réel**
4. **Mise à jour de `NouvelAuditMG.tsx`** pour utiliser les nouveaux endpoints
5. **Page de visualisation d'audit** avec checklist complète

## 🚀 Commandes pour Déployer

### 1. Appliquer la migration
```bash
docker-compose exec api python -m alembic upgrade head
```

### 2. Charger les standards
```bash
docker-compose exec api python scripts/seed_standards.py
```

### 3. Vérifier les standards
```bash
# Via l'API
curl http://127.0.0.1:8000/api/v1/standards
```

## 📊 Structure des Données

### Standard
```json
{
  "id": "uuid",
  "code": "STD-TH-001",
  "libelle": "Travaux en Hauteur",
  "description": "...",
  "actif": true,
  "categories": [...]
}
```

### Catégorie
```json
{
  "id": "uuid",
  "libelle": "Généralités et R&R",
  "ordre": 1,
  "exigences": [...]
}
```

### Exigence
```json
{
  "id": "uuid",
  "libelle": "Le déploiement du standard...",
  "poids": 0.4,
  "ordre": 1,
  "criticite": "Élevée"
}
```

### Réponse Checklist
```json
{
  "id": "uuid",
  "audit_id": "uuid",
  "exigence_id": "uuid",
  "type_reponse": "A",  // A, B, C, ou D
  "remarque": "..."
}
```

## ⚠️ Notes Importantes

1. **Un audit = Un standard** : Chaque audit est maintenant lié à un seul standard
2. **Type de réponse** : A (Conforme), B (Non conforme), C (Partiellement conforme), D (Non applicable)
3. **Calcul automatique** : La conformité est recalculée automatiquement à chaque modification de réponse
4. **Migration** : La migration modifie la structure de `checklist_items` - les anciennes données seront perdues

