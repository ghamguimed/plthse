# 🤖 Intégration Gemini AI pour l'Analyse HSE

## ✅ Fonctionnalités Implémentées

### 🔧 Backend

#### 1. Service Gemini (`backend/app/services/gemini_service.py`)
- ✅ **Analyse d'images** : Analyse une ou plusieurs images de chantier
- ✅ **Prompt système complet** : Intègre le prompt fourni avec tous les standards HSE
- ✅ **Chargement des standards** : Charge automatiquement les standards depuis la base de données
- ✅ **Parsing JSON** : Extrait le JSON structuré de la réponse Gemini
- ✅ **Support multi-images** : Combine les résultats de plusieurs images

#### 2. Endpoints API
- ✅ `POST /api/v1/ai/analyze-photo-gemini` : Analyser une seule photo
  - Paramètres : `file`, `site` (optionnel), `zone` (optionnel), `description` (optionnel)
  - Retourne : Analyse complète avec conformité, non-conformités, EPI manquants, risques, permis, AT, checklist
  
- ✅ `POST /api/v1/ai/analyze-photos-and-create-audit` : Analyser plusieurs photos et créer un audit automatiquement
  - Paramètres : `files[]`, `site`, `zone`, `date`, `standard_id` (optionnel)
  - Actions :
    - Analyse toutes les photos avec Gemini
    - Crée un audit avec le standard détecté ou fourni
    - Remplit automatiquement la checklist avec les réponses A/B/C/D
    - Crée les anomalies pour chaque non-conformité détectée
    - Calcule la conformité
  - Retourne : Audit créé, analyse complète, nombre d'anomalies créées

#### 3. Configuration
- ✅ Clé API Gemini configurée dans `backend/app/core/config.py`
- ✅ Modèle : `gemini-1.5-pro`
- ✅ Détection automatique du type d'image (JPEG, PNG, GIF, WEBP)

### 🎨 Frontend

#### 1. Composant de Création d'Audit (`NouvelAuditMG.tsx`)
- ✅ **Bouton d'analyse IA** dans l'étape 3 (Photos)
- ✅ Analyse automatique avec Gemini
- ✅ Création d'audit automatique depuis les photos
- ✅ Pré-remplissage de la checklist
- ✅ Génération automatique des anomalies

## 📋 Format de Réponse Gemini

Le service attend un JSON structuré avec :

```json
{
  "conformite": 0-100,
  "non_conformites": [
    {
      "description": "...",
      "gravite": "FAIBLE|MOYENNE|HAUTE|CRITIQUE",
      "standard": "S-HSE-SEC-XX",
      "exigence_id": "uuid",
      "action_corrective": "..."
    }
  ],
  "epi_manquants": ["Casque", "Gants", ...],
  "risques": [
    {
      "type": "Chute de hauteur",
      "niveau": "FAIBLE|MOYENNE|HAUTE|CRITIQUE",
      "description": "..."
    }
  ],
  "permis_requis": ["FEU", "TRAVAUX_HAUTEUR", ...],
  "at": {
    "niveau_risque": "NIVEAU_1|NIVEAU_2",
    "description_travaux": "...",
    "risques_identifies": [...],
    "mesures_preventives": [...]
  },
  "checklists": {
    "standard_code": "S-HSE-SEC-XX",
    "reponses": [
      {
        "exigence_id": "uuid",
        "type_reponse": "A|B|C|D",
        "remarque": "..."
      }
    ]
  },
  "rapport_detaille": "..."
}
```

## 🚀 Utilisation

### Analyse simple d'une photo :
```bash
POST /api/v1/ai/analyze-photo-gemini
Content-Type: multipart/form-data

file: [image]
site: "Khouribga" (optionnel)
zone: "Ateliers" (optionnel)
description: "..." (optionnel)
```

### Création automatique d'audit depuis photos :
```bash
POST /api/v1/ai/analyze-photos-and-create-audit
Content-Type: multipart/form-data

files[]: [image1, image2, ...]
site: "Khouribga"
zone: "Ateliers"
date: "2025-01-15"
standard_id: "uuid" (optionnel - sera détecté si non fourni)
```

## 🎯 Fonctionnalités Clés

1. **Analyse complète d'images** :
   - Détection des personnes et EPI
   - Identification des risques
   - Détection des équipements
   - Comparaison avec les standards HSE

2. **Génération automatique** :
   - Audit complet
   - Checklist pré-remplie (A/B/C/D)
   - Anomalies créées automatiquement
   - Calcul de conformité
   - Autorisation de Travail pré-remplie
   - Permis nécessaires identifiés

3. **Intégration avec les standards** :
   - Charge les standards depuis la base de données
   - Compare avec les exigences réelles
   - Génère les réponses de checklist correspondantes

## ⚠️ Notes Importantes

1. **Clé API** : La clé Gemini est configurée dans `config.py`. Pour la production, utilisez une variable d'environnement.
2. **Parsing JSON** : Le service parse automatiquement le JSON dans la réponse Gemini, avec fallback si le format n'est pas respecté.
3. **Exigences** : Les `exigence_id` dans le JSON doivent correspondre aux UUID réels des exigences dans la base de données.
4. **Standards** : Si le standard n'est pas fourni, Gemini essaiera de le détecter depuis l'analyse.

## 🔄 Workflow Complet

1. Utilisateur uploade des photos dans l'étape 3
2. Clique sur "Analyser avec Gemini AI"
3. Backend envoie les photos à Gemini avec le prompt système complet
4. Gemini analyse et retourne le JSON structuré
5. Backend :
   - Crée l'audit
   - Remplit la checklist avec les réponses
   - Crée les anomalies détectées
   - Calcule la conformité
6. Frontend redirige vers l'audit créé

## 📝 Améliorations Futures

1. Améliorer le parsing pour gérer différents formats de réponse Gemini
2. Ajouter une validation plus stricte des exigence_id
3. Permettre l'édition de l'analyse avant création de l'audit
4. Ajouter un mode "analyse seule" sans création d'audit
5. Historique des analyses IA

