#!/usr/bin/env bash
# ==============================================================================
# Script      : scripts/etat_systeme.sh
# Description : Génère un rapport complet sur l'état du système (Raspberry Pi)
#               dans un dossier passé en paramètre.
# Usage       : ./scripts/etat_systeme.sh <dossier_de_destination>
# ==============================================================================

# 1. Vérification de la présence de l'argument
if [ "$#" -ne 1 ]; then
    echo "Erreur : Vous devez spécifier exactement un dossier de destination." >&2
    echo "Utilisation : $0 <dossier_de_destination>" >&2
    exit 1
fi

DOSSIER_DEST="$1"

# 2. Vérification que le dossier existe et est accessible en écriture
if [ ! -d "$DOSSIER_DEST" ]; then
    echo "Erreur : Le dossier '$DOSSIER_DEST' n'existe pas ou n'est pas un répertoire." >&2
    exit 2
fi

if [ ! -w "$DOSSIER_DEST" ]; then
    echo "Erreur : Permissions insuffisantes pour écrire dans le dossier '$DOSSIER_DEST'." >&2
    exit 3
fi

# 3. Préparation du chemin du fichier de rapport horodaté
# Suppression d'un éventuel slash final sur le dossier de destination
DOSSIER_CLEAN="${DOSSIER_DEST%/}"
HORODATAGE=$(date +"%Y%m%d_%H%M%S")
FICHIER_RAPPORT="${DOSSIER_CLEAN}/etat_${HORODATAGE}.txt"

# Récupération dynamique de l'adresse IP de la passerelle par défaut
PASSERELLE=$(ip route show default | awk '/default/ {print $3; exit}')

# 4. Génération du contenu du rapport
{
    echo "=========================================================="
    echo "                 RAPPORT D'ÉTAT SYSTÈME                   "
    echo "=========================================================="
    echo ""

    # --- Section : Identification ---
    echo "=== IDENTIFICATION ==="
    echo "Nom d'hôte   : $(hostname)"
    echo "Utilisateur  : $(whoami)"
    echo "Date         : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Architecture : $(uname -m)"
    echo ""

    # --- Section : Système ---
    echo "=== SYSTÈME ==="
    echo "Version du noyau       : $(uname -sr)"
    echo "Temps de fonctionnement : $(uptime -p)"
    echo ""

    # --- Section : Ressources ---
    echo "=== RESSOURCES ==="
    echo "--- Espace disque ---"
    df -h -x tmpfs -x devtmpfs
    echo ""
    echo "--- Mémoire disponible ---"
    free -h
    echo ""

    # --- Section : Réseau ---
    echo "=== RÉSEAU ==="
    echo "Adresses IP : $(hostname -I)"
    echo "Passerelle  : ${PASSERELLE:-Non détectée}"
    echo "Serveurs DNS :"
    grep -E "^nameserver" /etc/resolv.conf | awk '{print "  - " $2}'
    echo ""

    # --- Section : Connectivité ---
    echo "=== CONNECTIVITÉ ==="
    # Test de la passerelle
    if [ -n "$PASSERELLE" ] && ping -c 1 -W 2 "$PASSERELLE" >/dev/null 2>&1; then
        echo "Passerelle ($PASSERELLE) : OK"
    else
        echo "Passerelle (${PASSERELLE:-N/A}) : ÉCHEC"
    fi

    # Test Internet (ping vers IP publique sans dépendre du DNS)
    if ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1; then
        echo "Internet (1.1.1.1)     : OK"
    else
        echo "Internet (1.1.1.1)     : ÉCHEC"
    fi

    # Test de résolution DNS
    if getent hosts google.com >/dev/null 2>&1; then
        echo "Résolution DNS         : OK"
    else
        echo "Résolution DNS         : ÉCHEC"
    fi
    echo ""

    # --- Section : Processus ---
    echo "=== PROCESSUS (Top 5 consommation mémoire) ==="
    ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6

} > "$FICHIER_RAPPORT"

# Vérification que l'écriture du fichier s'est bien déroulée
if [ "$?" -ne 0 ]; then
    echo "Erreur : Impossible d'écrire le rapport dans '$FICHIER_RAPPORT'." >&2
    exit 4
fi

# 5. Affichage du chemin du rapport créé et retour avec code 0
echo "$FICHIER_RAPPORT"
exit 0
