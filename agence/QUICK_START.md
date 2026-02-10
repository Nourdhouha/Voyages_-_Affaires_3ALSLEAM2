# 🚀 Guide de Démarrage Rapide - Voyage & Affaires

## Étapes Essentielles (5 minutes)

### ✅ Étape 0 : Java et Maven (si pas encore installés)

**Vous n'avez pas Java ou Maven sur ce PC ?**  
→ Suivez le guide : **`INSTALL_PREREQUISITES.md`** (installation Java JDK 11+ et Maven sur Windows).

---

### ✅ Étape 1 : Vérifier les Prérequis

Assurez-vous d'avoir installé :
- ✅ Java JDK 11+ (`java -version`)
- ✅ **XAMPP** (pour MySQL) — ou MySQL 8.0+ en cours d'exécution
- ✅ Maven 3.6+ (`mvn -version`)

**Si vous utilisez XAMPP :**
1. Ouvrir **XAMPP Control Panel**
2. Cliquer sur **Start** à côté de **MySQL**
3. Le port par défaut est **3306** (déjà configuré dans le projet)

---

### ✅ Étape 2 : Créer la Base de Données

**Option A — Avec XAMPP (phpMyAdmin)**  
1. Dans XAMPP, démarrer **Apache** et **MySQL**
2. Ouvrir un navigateur : **http://localhost/phpmyadmin**
3. Onglet **Import** → Choisir le fichier `database_schema.sql` (à la racine du projet)
4. Cliquer sur **Go** / **Exécuter**

**Option B — Ligne de commande (XAMPP)**  
Ouvrez un terminal dans le dossier du projet puis :

```bash
# Windows — adapter le chemin si XAMPP est ailleurs
"C:\xampp\mysql\bin\mysql.exe" -u root -p < database_schema.sql

# Par défaut sous XAMPP, root n'a souvent pas de mot de passe (tapez Entrée)
```

**Option C — MySQL Workbench**  
1. Ouvrir MySQL Workbench et vous connecter (localhost:3306)
2. Ouvrir le fichier `database_schema.sql`
3. Cliquer sur Execute (⚡)

---

### ✅ Étape 3 : Configurer la Connexion

Éditer : `src/main/resources/database.properties`

```properties
db.url=jdbc:mysql://localhost:3306/voyage_affaires?useSSL=false&serverTimezone=UTC
db.username=root
db.password=VOTRE_MOT_DE_PASSE    ← Avec XAMPP : souvent vide (laisser vide ou "")
```

Si vous utilisez XAMPP et que **root** n'a pas de mot de passe, laissez `db.password=` vide.

---

### ✅ Étape 4 : Installer les Dépendances

```bash
mvn clean install
```

Attendez que Maven télécharge toutes les dépendances (~2-3 minutes).

---

### ✅ Étape 5 : Lancer l'Application

#### Option A : Via Maven (recommandé)

```bash
mvn javafx:run
```

#### Option B : Via IDE (IntelliJ/Eclipse)

1. Ouvrir le projet dans votre IDE
2. Localiser `Main.java` dans `src/main/java/com/voyageaffaires/`
3. Clic droit → Run 'Main.main()'

---

### ✅ Étape 6 : Se Connecter

L'application s'ouvre → Écran de connexion

**Identifiants par défaut :**
- **Email :** `admin@voyageaffaires.com`
- **Mot de passe :** `admin123`

---

## 🎯 Tester l'Application

### Modules Fonctionnels

1. **Gestion des Utilisateurs** (Admin uniquement)
   - Voir la liste des utilisateurs
   - Rechercher un utilisateur
   - Supprimer un utilisateur

2. **Recherche de Vols**
   - Rechercher par origine, destination, prix
   - Voir les vols disponibles (données de test incluses)

3. **Recherche d'Hôtels**
   - Rechercher par ville, étoiles, prix
   - Voir les hôtels disponibles (données de test incluses)

4. **Mes Réservations**
   - Voir toutes vos réservations
   - Consulter les détails

5. **Rapports**
   - Voir les statistiques
   - (Export PDF/Excel : en développement)

6. **Historique**
   - Voir l'historique des voyages
   - Filtrer par dates

---

## 🐛 Problèmes Courants

### Problème : "Cannot connect to database"

**Solution :**
1. Vérifier que MySQL est démarré :
   - **XAMPP** : ouvrir XAMPP Control Panel → **Start** à côté de MySQL (bouton vert)
   - **MySQL installé seul** : `net start MySQL80` ou via Services (`services.msc`)

2. Vérifier que la base de données existe :
   ```sql
   mysql -u root -p
   SHOW DATABASES;
   # Vous devez voir "voyage_affaires"
   ```

3. Vérifier les identifiants dans `database.properties`

---

### Problème : "JavaFX runtime components are missing"

**Solution :**
```bash
mvn clean install
mvn javafx:run
```

---

### Problème : "Port 3306 already in use"

**Solution :** Modifier le port dans `database.properties` :
```properties
db.url=jdbc:mysql://localhost:3307/voyage_affaires?...
```

---

## 📂 Structure Minimale à Connaître

```
agence/
├── src/main/
│   ├── java/com/voyageaffaires/
│   │   ├── Main.java              ← Point d'entrée
│   │   ├── controllers/           ← Logique UI
│   │   ├── models/                ← Entités (User, Reservation, etc.)
│   │   ├── dao/                   ← Accès base de données
│   │   ├── services/              ← Logique métier
│   │   └── utils/                 ← Utilitaires
│   └── resources/
│       ├── fxml/                  ← Interfaces graphiques
│       ├── css/style.css          ← Styles
│       └── database.properties    ← Config DB
├── database_schema.sql            ← Script SQL
└── pom.xml                        ← Configuration Maven
```

---

## 🎓 Prochaines Étapes

### Pour tester toutes les fonctionnalités :

1. **Connectez-vous** comme admin
2. **Créez un utilisateur** (temporairement via SQL) :
   ```sql
   INSERT INTO utilisateur (nom, prenom, email, mot_de_passe, role) 
   VALUES ('Test', 'User', 'test@test.com', 
           '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'EMPLOYE');
   ```

3. **Recherchez des vols** (5 vols de test sont déjà dans la DB)
4. **Recherchez des hôtels** (5 hôtels de test sont déjà dans la DB)

---

## 🆘 Besoin d'Aide ?

### Documentation complète
Voir : `README.md`

### Vérifier la version Java
```bash
java -version
javac -version
# Doit être >= 11
```

### Vérifier MySQL
```bash
mysql --version
mysql -u root -p -e "SHOW DATABASES;"
```

### Vérifier Maven
```bash
mvn --version
mvn dependency:tree  # Voir toutes les dépendances
```

---

## ✨ Bon Développement !

L'application est maintenant prête à être utilisée et développée davantage !

**Pour ajouter des fonctionnalités :**
1. Créer un nouveau FXML dans `src/main/resources/fxml/`
2. Créer un nouveau Controller dans `src/main/java/com/voyageaffaires/controllers/`
3. Ajouter la navigation dans `DashboardController.java`

---

**Dernière mise à jour :** Février 2024
