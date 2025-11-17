# OCP HSE Inspector - Facilities & Utilities

Application web professionnelle complète pour la gestion des audits et inspections HSE pour OCP Group.

## 🎨 Design System OCP

- **Primaire** : `#0F766E` (teal foncé)
- **Secondaire** : `#0B3B5A` (bleu marine)
- **Accent** : `#F59E0B` (orange/ambre)
- **Header/Sidebar** : `#0B1020` (bleu très foncé)
- **Background** : `#F6F7F9` (gris très clair)

## 🔐 RBAC - 3 Rôles Stricts

1. **👷 Auditeur HSE** - Création d'audits, rédaction de rapports, suivi des anomalies
2. **🧑‍🏭 Responsable HSE** - Correction et validation des anomalies
3. **🧑‍💼 Chef de projet** - Supervision des audits et statistiques globales

## ✅ Ce qui a été créé

### Structure de base
- ✅ Design system OCP (couleurs, typographie)
- ✅ Composants UI de base (Button, Card, Input, Label)
- ✅ Composants réutilisables (OCPLogo, KPICard, PriorityBadge, StatusBadge)
- ✅ Système RBAC strict avec permissions par rôle
- ✅ Layout AppShellMG avec sidebar et header

### Pages créées
- ✅ Page Login avec sélection de rôle obligatoire
- ✅ Dashboard Auditeur (KPIs, audits en cours, validations en attente)
- ✅ Dashboard HSE (KPIs, NC à traiter)
- ✅ Dashboard Chef Projet (KPIs, services à risque)
- ✅ Page 403 Forbidden

### Types et utilitaires
- ✅ Types TypeScript complets (MGRoleStrict, User, Audit, NC, etc.)
- ✅ Zones HSE (16 zones)
- ✅ Services (10 services incluant Facilities & Utilities)
- ✅ Standards HSE (5 standards)
- ✅ Utilitaires RBAC (canAccess, permissions)

## 🚧 À compléter

### Pages manquantes
- [ ] Wizard création audit (4 étapes) - `/audit-nouveau`
- [ ] Liste audits - `/audits`
- [ ] Détail audit - `/audit-detail`
- [ ] Mes NC (HSE) - `/mes-nc`
- [ ] Détail NC - `/nc-detail`
- [ ] Analyse IA photos - `/analyse-ia`
- [ ] Rapports IA - `/rapports-ia`
- [ ] Statistiques avec graphiques Recharts - `/stats`
- [ ] Suivi avancement (Chef projet) - `/suivi-avancement`
- [ ] Notifications - `/notifications`
- [ ] Chat Assistant - `/chat`

### Fonctionnalités à implémenter
- [ ] Upload photos (drag & drop)
- [ ] Analyse IA mock (simulation 2s)
- [ ] Graphiques Recharts (bar, pie, line charts)
- [ ] Système de notifications automatiques
- [ ] Génération PDF rapports
- [ ] Export CSV/PDF statistiques

### Améliorations
- [ ] Intégration réelle avec backend API
- [ ] Gestion d'état (Zustand ou Context API)
- [ ] Validation formulaires (React Hook Form + Zod)
- [ ] Animations et transitions
- [ ] Tests unitaires et E2E

## 🚀 Démarrage

```bash
cd frontend
npm install
npm run dev
```

L'application sera accessible sur http://localhost:3000

## 📝 Notes

- Le logo OCP utilise un placeholder - remplacer par le vrai logo
- Les données sont mockées pour l'instant
- L'analyse IA est simulée (mock)
- Les notifications sont statiques

## 🎯 Prochaines étapes

1. Compléter le wizard de création audit (4 étapes)
2. Implémenter les graphiques Recharts
3. Créer le système de notifications
4. Intégrer avec le backend API existant
5. Ajouter les tests



