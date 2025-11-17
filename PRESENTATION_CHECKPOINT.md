# Présentation Checkpoint - Plateforme HSE OCP

## 🎯 Objectif du Projet

Développement d'une plateforme web complète pour la gestion des audits HSE (Hygiène, Sécurité, Environnement) pour OCP, avec intégration d'intelligence artificielle pour l'analyse automatique d'images de chantiers.

---

## 📋 Fonctionnalités Principales Développées

### 1. **Intégration Gemini AI pour l'Analyse d'Images HSE**

#### Description
Intégration de l'API Google Gemini 2.5 Flash pour analyser automatiquement des photos de chantiers industriels et détecter les non-conformités HSE selon les standards OCP.

#### Technologies Utilisées
- **Backend** : Python 3.11, FastAPI
- **IA** : Google Gemini API (gemini-2.5-flash)
- **Base de données** : PostgreSQL avec SQLAlchemy ORM
- **Structured Output** : JSON Schema pour forcer Gemini à retourner des réponses structurées
- **Asynchrone** : httpx pour les appels API non-bloquants

#### Fonctionnalités
- ✅ Analyse d'une seule image avec détection automatique des non-conformités
- ✅ Analyse de plusieurs images avec fusion des résultats
- ✅ Création automatique d'audits avec checklist pré-remplie
- ✅ Génération automatique de non-conformités (NC) avec :
  - Référence aux standards HSE OCP
  - Gravité (FAIBLE, MOYENNE, HAUTE, CRITIQUE)
  - Actions correctives recommandées
  - EPI manquants détectés
  - Risques identifiés
  - Permis requis (Travaux en Hauteur, Espaces Confinés, etc.)

#### Points Techniques Clés
- **Structured Output** : Utilisation de `responseMimeType: "application/json"` et `responseSchema` pour garantir un format JSON valide
- **Prompt Engineering** : Construction de prompts détaillés incluant tous les standards HSE de la base de données
- **Gestion d'erreurs robuste** : Système de retry automatique avec backoff exponentiel (5 tentatives) pour gérer les erreurs 503 (surcharge)

---

### 2. **API Endpoints Développés**

#### `/api/v1/ai/analyze-photo`
Analyse une photo unique et retourne un audit HSE complet.

#### `/api/v1/ai/analyze-photos-and-create-audit`
Analyse plusieurs photos, crée automatiquement un audit avec :
- Checklist pré-remplie selon les standards
- Non-conformités automatiquement créées
- Assignation automatique du responsable HSE par défaut

#### `/api/v1/ai/chat`
Assistant conversationnel HSE utilisant Gemini pour répondre aux questions des utilisateurs.

---

### 3. **Corrections Frontend Critiques**

#### Problème Résolu : Erreur `toFixed is not a function`
**Cause** : Les valeurs de conformité venant de la base de données (type `Decimal`) n'étaient pas converties en nombres JavaScript avant d'appeler `.toFixed()`.

**Solution** :
- Création d'une fonction utilitaire `toNumber()` robuste qui gère :
  - Types `null` et `undefined`
  - Nombres JavaScript
  - Chaînes de caractères
  - Objets `Decimal` de PostgreSQL (via `toString()`)
- Création d'une fonction `formatNumber()` qui garantit la conversion avant `.toFixed()`

#### Problème Résolu : Affichage statique des détails d'audit
**Cause** : Le composant React ne se re-rendait pas lors du changement d'ID d'audit dans l'URL.

**Solution** :
- Ajout de `key={auditId}` au composant pour forcer le re-render
- Réinitialisation de tous les états dans `useEffect` lors du changement d'ID
- Ajout de vérifications de sécurité avec opérateur de chaînage optionnel (`?.`)

---

### 4. **Gestion des Relations Pydantic/SQLAlchemy**

#### Problème
Erreurs de sérialisation lors de la création d'audits car Pydantic ne pouvait pas sérialiser directement les objets SQLAlchemy.

#### Solution
- Création d'un `model_validator` dans `AuditResponse` qui convertit automatiquement les objets SQLAlchemy en dictionnaires
- Gestion robuste des erreurs avec try/except pour chaque conversion
- Conversion automatique des `Decimal` en `float` pour la sérialisation JSON

---

### 5. **Système de Retry Automatique**

#### Implémentation
- **5 tentatives** au lieu de 3 pour les erreurs 503 (surcharge du serveur Gemini)
- **Backoff exponentiel** : 3s → 6s → 12s → 24s → 48s
- **Gestion des timeouts** : Retry automatique avec timeout augmenté à 180s
- **Gestion du rate limiting** : Détection et retry pour les erreurs 429
- **Logs détaillés** : Affichage des tentatives en cours et confirmation de succès

---

## 🛠️ Stack Technique Complète

### Backend
- **Framework** : FastAPI (Python)
- **Base de données** : PostgreSQL
- **ORM** : SQLAlchemy
- **Validation** : Pydantic v2
- **IA** : Google Gemini API (gemini-2.5-flash)
- **HTTP Client** : httpx (asynchrone)
- **Conteneurisation** : Docker & Docker Compose

### Frontend
- **Framework** : Next.js 14 (React)
- **Langage** : TypeScript
- **UI** : shadcn/ui (composants Tailwind CSS)
- **État** : React Hooks (useState, useEffect)
- **Navigation** : Next.js App Router
- **HTTP Client** : Axios

### Infrastructure
- **Conteneurisation** : Docker Compose
- **Services** : API (FastAPI), Base de données (PostgreSQL), Frontend (Next.js)

---

## 📊 Architecture du Système

```
┌─────────────┐
│   Frontend  │ (Next.js/React)
│  (Next.js)  │
└──────┬──────┘
       │ HTTP/REST
       ▼
┌─────────────┐
│   Backend   │ (FastAPI)
│   (Python)  │
└──────┬──────┘
       │
       ├──► PostgreSQL (Données HSE)
       │
       └──► Google Gemini API (Analyse IA)
```

---

## 🎯 Points Forts du Développement

1. **Robustesse** : Gestion complète des erreurs avec retry automatique
2. **Performance** : Appels asynchrones pour ne pas bloquer l'application
3. **Fiabilité** : Structured Output garantit des réponses JSON valides
4. **Maintenabilité** : Code modulaire avec séparation des responsabilités
5. **Expérience Utilisateur** : Interface réactive avec gestion des états de chargement

---

## 🔧 Défis Techniques Résolus

1. **Sérialisation Pydantic/SQLAlchemy** : Conversion automatique des objets relationnels
2. **Gestion des types Decimal** : Conversion robuste en nombres JavaScript
3. **Erreurs temporaires Gemini** : Système de retry intelligent
4. **Re-rendering React** : Gestion correcte des changements d'état et de navigation
5. **Structured Output** : Configuration correcte de Gemini pour retourner du JSON valide

---

## 📈 Résultats

- ✅ Analyse automatique d'images avec détection de non-conformités
- ✅ Création automatique d'audits avec checklist pré-remplie
- ✅ Génération automatique de non-conformités avec actions correctives
- ✅ Interface utilisateur réactive et sans erreurs
- ✅ Système robuste face aux erreurs temporaires de l'API Gemini

---

## 🚀 Prochaines Étapes Possibles

1. **Optimisation** : Cache des résultats d'analyse pour éviter les re-analyses
2. **Amélioration IA** : Fine-tuning des prompts pour meilleure précision
3. **Export** : Génération de rapports PDF automatiques
4. **Notifications** : Système d'alertes pour les non-conformités critiques
5. **Analytics** : Tableaux de bord avec statistiques HSE

---

## 💡 Points à Mentionner lors du Checkpoint

1. **Intégration IA réussie** : Gemini AI fonctionne correctement avec structured output
2. **Robustesse** : Système de retry automatique pour gérer les erreurs temporaires
3. **Expérience utilisateur** : Interface fluide avec gestion correcte des états
4. **Standards HSE** : L'IA analyse selon les standards OCP de la base de données
5. **Automatisation** : Création automatique d'audits et de non-conformités

---

## 📝 Notes pour la Présentation

- **Durée recommandée** : 10-15 minutes
- **Démos** : Préparer des exemples d'analyse d'images
- **Questions possibles** :
  - "Comment garantissez-vous la précision de l'IA ?" → Réponse : Analyse basée sur les standards HSE de la base de données, pas sur des connaissances générales
  - "Que se passe-t-il si Gemini est surchargé ?" → Réponse : Système de retry automatique avec 5 tentatives
  - "Comment gérez-vous les erreurs ?" → Réponse : Try/catch complets, retry automatique, messages d'erreur clairs

---

**Bon courage pour votre présentation ! 🎉**

