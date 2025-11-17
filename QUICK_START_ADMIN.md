# 🚀 Démarrage Rapide - Connexion Admin

## ⚡ Connexion Rapide en 3 Étapes

### 1️⃣ Ouvrir la Page de Connexion
👉 **http://localhost:3000/login**

### 2️⃣ Remplir le Formulaire
- **Email** : `admin@hse.local`
- **Mot de passe** : `admin123`
- **Rôle** : **Sélectionnez "👤 Administrateur"** (4ème option dans la liste)

### 3️⃣ Cliquer sur "Connexion"

## ✅ Vérification

Après connexion, vous devriez voir :
- ✅ Dashboard Admin avec statistiques
- ✅ Menu latéral avec "Administration"
- ✅ Header affichant "Administrateur"

## 🔗 Accès Direct

Une fois connecté :
- **Page Admin** : http://localhost:3000/admin
- **Dashboard** : http://localhost:3000/dashboard

## 🆘 Si ça ne marche pas

1. **Rafraîchissez la page** (F5)
2. **Vérifiez que le rôle "Administrateur" est visible** dans la liste
3. **Si le rôle n'apparaît pas** :
   ```bash
   docker-compose restart web
   ```
   Attendez 10-15 secondes puis rafraîchissez

4. **Utilisez la connexion simulée** :
   - Sélectionnez "Administrateur" dans la liste
   - N'importe quel email/mot de passe
   - Cliquez sur "Connexion"

## 📋 Liste des Rôles Disponibles

Dans le formulaire de connexion, vous devriez voir :

1. 👷 **Auditeur HSE**
2. 🧑‍🏭 **Responsable HSE**
3. 🧑‍💼 **Chef de projet**
4. 👤 **Administrateur** ← **Sélectionnez celui-ci pour admin**

Si vous ne voyez que 3 rôles, attendez quelques secondes que Next.js recompile, puis rafraîchissez la page.


