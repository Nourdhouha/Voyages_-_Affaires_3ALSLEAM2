# Installation de Java et Maven (Windows)

Ce guide vous permet d’installer **Java JDK 11** et **Maven** sur Windows pour faire tourner le projet Voyage & Affaires.

---

## 1. Installer Java JDK 11+

Le projet utilise **Java 11** (voir `pom.xml`). Vous pouvez utiliser **Eclipse Temurin** (OpenJDK).

### Option A — Avec winget (recommandé si disponible)

Ouvrez **PowerShell** ou **Invite de commandes** en tant qu’administrateur et exécutez :

```powershell
winget install EclipseAdoptium.Temurin.17.JDK
```

> Si le paquet 17 n’existe pas, essayez :  
> `winget install AdoptOpenJDK.OpenJDK.11`  
> ou cherchez : `winget search "Temurin"`

L’installateur peut proposer d’ajouter Java au **PATH** et de définir **JAVA_HOME** — acceptez.

### Option B — Installation manuelle

1. Allez sur **https://adoptium.net/temurin/releases/**
2. Choisissez : **Version 11** (ou 17), **OS: Windows**, **Architecture: x64**
3. Téléchargez le **.msi** et lancez l’installation
4. Cochez les options : **Set JAVA_HOME**, **Add to PATH**
5. Terminez l’installation

### Vérifier Java

Ouvrez une **nouvelle** fenêtre de terminal (PowerShell ou CMD) et exécutez :

```bash
java -version
javac -version
```

Vous devez voir une version **11** ou supérieure. Si la commande n’est pas reconnue, redémarrez le PC ou vérifiez que Java est bien dans le PATH.

---

## 2. Installer Maven

Maven n’est pas disponible via winget ; il faut l’installer manuellement.

### Étapes

1. **Télécharger Maven**  
   - https://maven.apache.org/download.cgi  
   - Prenez **Binary zip archive** (ex. `apache-maven-3.9.x-bin.zip`).

2. **Extraire**  
   - Décompressez le ZIP dans un dossier simple, sans espaces, par exemple :  
     `C:\Program Files\Apache\Maven`  
     ou  
     `C:\Maven`  
   - Vous devez avoir un dossier du type :  
     `C:\Maven\apache-maven-3.9.6\`  
     avec un sous-dossier `bin` à l’intérieur.

3. **Ajouter Maven au PATH**  
   - Touche **Windows** → taper **Variables d’environnement** → **Modifier les variables d’environnement système**
   - Cliquez sur **Variables d’environnement**
   - Dans **Variables système**, sélectionnez **Path** → **Modifier** → **Nouveau**
   - Ajoutez le chemin vers le dossier **bin** de Maven, par exemple :  
     `C:\Maven\apache-maven-3.9.6\bin`
   - Validez par **OK** partout.

4. **(Recommandé) Définir MAVEN_HOME**  
   - Dans **Variables d’environnement** → **Variables système** → **Nouvelle**
   - Nom : `MAVEN_HOME`  
   - Valeur : chemin du dossier Maven **sans** `\bin`, ex. :  
     `C:\Maven\apache-maven-3.9.6`
   - OK.

### Vérifier Maven

Ouvrez une **nouvelle** fenêtre de terminal et exécutez :

```bash
mvn -version
```

Vous devez voir la version de Maven et la version de Java utilisée. Si `mvn` n’est pas reconnu, vérifiez le PATH et réouvrez le terminal.

---

## 3. Récapitulatif

| Outil   | Commande de vérification | Version attendue   |
|--------|---------------------------|---------------------|
| Java   | `java -version`           | 11 ou supérieure    |
| Maven  | `mvn -version`            | 3.6 ou supérieure   |

Une fois Java et Maven installés et reconnus dans le terminal, suivez le **Guide de démarrage rapide** : **`quick_start.md`** (création de la base, configuration, `mvn clean install`, `mvn javafx:run`).
