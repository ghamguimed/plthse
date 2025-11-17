# Instructions de Connexion en tant qu'Administrateur

## Méthode 1 : Connexion via l'API (Recommandée)

### Étapes

1. **Ouvrez la page de connexion** : http://localhost:3000/login

2. **Remplissez le formulaire** :
   - **Email** : `admin@hse.local`
   - **Mot de passe** : `admin123`
   - **Rôle** : Sélectionnez **"Administrateur"** dans la liste des rôles

3. **Cliquez sur "Connexion"**

4. Le système va :
   - Authentifier via l'API backend
   - Récupérer automatiquement votre rôle `ADMIN` depuis la base de données
   - Le mapper vers `admin` dans le frontend
   - Vous rediriger vers le Dashboard Admin

### Important
Même si vous sélectionnez un rôle dans le formulaire, le système récupère le **vrai rôle** depuis la base de données après authentification. Le rôle sélectionné sert uniquement de fallback si l'API échoue.

## Méthode 2 : Connexion Simulée (Fallback)

Si l'API ne répond pas, vous pouvez utiliser la connexion simulée :

1. **Remplissez le formulaire** :
   - **Email** : `admin@hse.local` (ou n'importe quel email)
   - **Mot de passe** : `admin123` (ou n'importe quel mot de passe)
   - **Rôle** : **Sélectionnez obligatoirement "Administrateur"**

2. **Cliquez sur "Connexion"**

3. Le système utilisera le rôle sélectionné directement

## Vérification

Après connexion, vous devriez voir :

1. **Dans le menu latéral** : L'item "Administration" visible
2. **Dans le header** : Votre nom et le rôle "Administrateur"
3. **Dashboard** : Le Dashboard Admin avec les statistiques

## Accès Direct à la Page Admin

Une fois connecté en tant qu'admin :
- **URL** : http://localhost:3000/admin
- **Menu** : Cliquez sur "Administration" dans le menu latéral

## Si vous ne voyez pas le rôle "Administrateur"

1. Vérifiez que le frontend est bien compilé :
   ```bash
   docker-compose logs web --tail 50
   ```

2. Rafraîchissez la page (F5 ou Ctrl+R)

3. Videz le cache du navigateur si nécessaire

4. Vérifiez que le fichier `frontend/lib/types/index.ts` contient bien `"admin"` dans `MGRoleStrict`

## Compte Admin par Défaut

Le compte admin est créé automatiquement lors du seed :

- **Email** : `admin@hse.local`
- **Mot de passe** : `admin123`
- **Rôle Backend** : `ADMIN`
- **Rôle Frontend** : `admin`

Pour recréer le compte si nécessaire :

```bash
docker-compose exec api python -m app.scripts.seed
```


