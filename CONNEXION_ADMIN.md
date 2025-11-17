# 🔐 Comment se Connecter en tant qu'Administrateur

## 📍 Où se Connecter

**Page de connexion** : http://localhost:3000/login

## ✅ Étapes Détaillées

### 1. Ouvrir la Page de Connexion
- Allez sur : **http://localhost:3000/login**
- Ou cliquez sur "Connexion" depuis la page d'accueil

### 2. Remplir le Formulaire

Dans l'onglet **"Connexion"**, vous verrez 4 rôles à sélectionner :

1. **👷 Auditeur HSE** - Création d'audits, rédaction de rapports
2. **🧑‍🏭 Responsable HSE** - Correction et validation des anomalies  
3. **🧑‍💼 Chef de projet** - Supervision des audits et statistiques
4. **👤 Administrateur** - Gestion des utilisateurs et administration ← **SÉLECTIONNEZ CELUI-CI**

### 3. Informations de Connexion

**Pour la connexion API (recommandée)** :
- **Email** : `admin@hse.local`
- **Mot de passe** : `admin123`
- **Rôle** : Cliquez sur **"👤 Administrateur"**

**Pour la connexion simulée (si l'API ne fonctionne pas)** :
- **Email** : N'importe quel email (ex: `admin@test.com`)
- **Mot de passe** : N'importe quel mot de passe
- **Rôle** : **OBLIGATOIREMENT "👤 Administrateur"**

### 4. Cliquer sur "Connexion"

## 🎯 Après la Connexion

Vous serez redirigé vers le **Dashboard Administrateur** qui affiche :
- Statistiques globales (utilisateurs, audits, NC)
- Accès rapide à la gestion des utilisateurs
- Lien vers pgAdmin

## 🔑 Accès à la Page Admin

Une fois connecté en tant qu'admin :

1. **Via le menu latéral** : Cliquez sur **"Administration"**
2. **URL directe** : http://localhost:3000/admin

## ❓ Si le Rôle "Administrateur" n'Apparaît Pas

1. **Rafraîchissez la page** (F5 ou Ctrl+R)
2. **Videz le cache du navigateur** (Ctrl+Shift+Delete)
3. **Vérifiez les logs** :
   ```bash
   docker-compose logs web --tail 50
   ```
4. **Redémarrez le frontend** :
   ```bash
   docker-compose restart web
   ```

## 🆘 Dépannage

### Le rôle "Administrateur" n'est pas visible
- Vérifiez que le frontend est bien compilé
- Attendez quelques secondes que Next.js recompile
- Vérifiez la console du navigateur (F12) pour les erreurs

### Erreur lors de la connexion
- Vérifiez que le backend est démarré : `docker-compose ps`
- Vérifiez les logs API : `docker-compose logs api --tail 50`
- Utilisez la connexion simulée en sélectionnant le rôle "Administrateur"

### Le compte admin n'existe pas
- Exécutez le seed : `make seed` ou `docker-compose exec api python -m app.scripts.seed`
- Vérifiez dans pgAdmin que l'utilisateur existe dans la table `utilisateurs`

## 📝 Note Importante

**Le rôle sélectionné dans le formulaire sert de fallback**. Si l'API fonctionne, le système récupère automatiquement votre **vrai rôle** depuis la base de données. Si l'API échoue, il utilise le rôle que vous avez sélectionné.

Pour être sûr d'avoir le rôle admin, **sélectionnez toujours "Administrateur"** dans le formulaire, même si vous utilisez l'API.


