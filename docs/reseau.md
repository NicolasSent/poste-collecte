# Configuration réseau du poste de collecte

## Paramètres retenus

Le poste de collecte utilise une configuration IPv4 statique afin de garantir son accessibilité permanente en SSH pour l'administration et le rapatriement des rapports.

| Paramètre | Valeur configurée | Remarque |
| :--- | :--- | :--- |
| **Interface réseau** | `eth0` (filaire) | Privilégiée pour la stabilité en local technique |
| **Mode d'adressage** | Statique (IP fixe) | Évite tout changement d'IP lors d'un redémarrage |
| **Adresse IPv4** | `` | *À adapter selon le plan d'adressage de la salle* |
| **Masque de sous-réseau** | `` (`/24`) | Réseau local standard |
| **Passerelle par défaut** | `` | Routeur / sortie vers Internet |
| **Serveur DNS primaire** | `` (ou `1.1.1.1`) | Résolution de noms |
| **Serveur DNS secondaire** | `` | Redondance DNS |

## Commandes d'application (Raspberry Pi OS / NetworkManager)

Sur les versions récentes de Raspberry Pi OS (Bookworm et ultérieures), la configuration réseau est gérée par **NetworkManager** (`nmcli`).

Voici les commandes utilisées pour fixer ces paramètres sur la connexion filaire (`Wired connection 1`) :

```bash
sudo nmcli con mod "Wired connection 1" ipv4.addresses [192.168.1.50/24]
sudo nmcli con mod "Wired connection 1" ipv4.gateway
sudo nmcli con mod "Wired connection 1" ipv4.dns "[192.168.1.1 9.9.9.9]"
sudo nmcli con mod "Wired connection 1" ipv4.method manual
sudo nmcli con up "Wired connection 1"
```

## Vérification

Pour contrôler que la configuration est bien active :
* `ip a` : vérifie l'adresse IP et le masque sur `eth0`.
* `ip route` : vérifie la route par défaut (passerelle).
* `cat /etc/resolv.conf` : vérifie les serveurs DNS pris en compte.
