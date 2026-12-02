# Guide d'installation et de mise en service

Ce document décrit la procédure complète pour installer et rendre opérationnel le poste de collecte sur un Raspberry Pi, à partir d'une carte SD vierge.

## 1. Préparation de la carte SD (depuis le PC)

1. Télécharger et lancer **Raspberry Pi Imager**.
2. Choisir les options suivantes :
   * **Modèle :** Raspberry Pi (selon le matériel fourni).
   * **Système d'exploitation :** *Raspberry Pi OS Lite (64-bit)* (version sans interface graphique, adaptée à un serveur).
   * **Stockage :** Sélectionner la carte microSD.
3. Cliquer sur **Suivant**, puis **Modifier les réglages** (icône engrenage) :
   * Définir le nom d'hôte (ex. `poste-collecte`).
   * Créer un utilisateur (ex. `admin-pi`) et définir un mot de passe robuste.
   * Dans l'onglet **Services**, cocher **Activer SSH** et sélectionner *Utiliser l'authentification par clé publique* (y coller le contenu de votre clé publique PC `~/.ssh/id_ed25519.pub`).
   * Configurer les paramètres régionaux (Fuseau horaire : `Europe/Paris`, Clavier : `fr`).
4. Lancer l'écriture sur la carte SD, puis l'insérer dans le Raspberry Pi et le mettre sous tension.

## 2. Première connexion et mise à jour

1. Depuis le PC, se connecter en SSH au Raspberry Pi (en utilisant l'adresse IP attribuée ou le nom mDNS) :
   ```bash
   ssh admin-pi@poste-collecte.local
   ```
2. Mettre à jour la liste des paquets et le système :
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```
3. Installer `git` (s'il n'est pas déjà présent) :
   ```bash
   sudo apt install -y git
   ```

## 3. Configuration réseau

Configurer l'adresse IP statique du poste en suivant les paramètres documentés dans le fichier [reseau.md](reseau.md) (via `nmcli` ou `nmtui`).

## 4. Déploiement du projet

1. Cloner le dépôt GitHub dans le répertoire personnel :
   ```bash
   git clone https://github.com[votre-pseudo]/poste-collecte.git
   cd poste-collecte
   ```
   *(Note : utiliser l'URL SSH `git@github.com:...` si une clé SSH est configurée sur le Pi).*
2. Attribuer les droits d'exécution au script :
   ```bash
   chmod +x scripts/etat_systeme.sh
   ```
3. Créer le répertoire qui accueillera les rapports générés :
   ```bash
   mkdir -p ~/rapports
   ```

## 5. Validation du fonctionnement

Lancer un test manuel pour vérifier la génération du rapport :
```bash
./scripts/etat_systeme.sh ~/rapports
```
Vérifier que le chemin d'un fichier `etat_AAAAMMJJ_HHMMSS.txt` s'affiche et consulter son contenu avec `cat`.
