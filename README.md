# Poste de collecte (Raspberry Pi)

Ce projet fournit un outil automatisé permettant de relever l'état système et réseau d'un Raspberry Pi déployé en local technique sous forme de rapport horodaté.

## Contenu du dépôt

* `scripts/etat_systeme.sh` : Script Bash principal effectuant les relevés et générant le rapport.
* `docs/installation.md` : Procédure complète d'installation, de la préparation de la carte SD au déploiement du script.
* `docs/reseau.md` : Documentation de la configuration réseau appliquée au poste.
* `.gitignore` : Fichier excluant les rapports générés (`*.txt`) et fichiers temporaires du suivi Git.

## Installation rapide

1. Cloner le dépôt sur le Raspberry Pi :
   ```bash
   git clone git@github.com:[votre-pseudo]/poste-collecte.git
   cd poste-collecte
   ```
2. Rendre le script exécutable :
   ```bash
   chmod +x scripts/etat_systeme.sh
   ```

*(Pour la mise en service complète depuis zéro, consulter [docs/installation.md](docs/installation.md)).*

## Exemple d'utilisation

Exécuter le script en passant le dossier de destination des rapports en paramètre (le dossier doit exister et être accessible en écriture) :

```bash
mkdir -p ~/rapports
./scripts/etat_systeme.sh ~/rapports
```

Sortie attendue :
```text
/home/pi/rapports/etat_20261202_143000.txt
```

## Auteur

* **Nicolas SENT** — BTS CIEL
