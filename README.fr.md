# showip-recipes

[English](README.md)

Des scripts courts pour connaître son adresse IP publique, être prévenu quand elle change et tenir un DNS dynamique à jour, avec [ShowIP](https://www.showip.fr/). Gratuit, sans clé ni inscription.

## En une commande

```
curl showip.fr
curl -4 showip.fr                      # forcer l'IPv4
curl -6 showip.fr                      # forcer l'IPv6
curl showip.fr/ua                      # le User-Agent envoyé
curl -s https://ipv4.showip.fr/ip.json | jq -r .ip
```

PowerShell :

```
irm https://ipv4.showip.fr/ip
```

## Contenu

| Fichier | À quoi il sert |
|---|---|
| [`ip-change.sh`](ip-change.sh) | envoie un e-mail quand l'adresse IPv4 change (cron) |
| [`home-assistant.yaml`](home-assistant.yaml) | capteur d'adresse IP et notification au changement |
| [`duckdns.sh`](duckdns.sh) | met à jour l'IPv4 et l'IPv6 sur DuckDNS |
| [`dyndns2-ovh.sh`](dyndns2-ovh.sh) | met à jour un DynHost OVH ou un service dyndns2 |

Remplacez les valeurs d'exemple (adresse e-mail, jeton, identifiants) avant de lancer un script. Un script qui contient un jeton ou un mot de passe ne doit être lisible que par vous (`chmod 700`) et ne doit pas être publié.

Pour l'e-mail, `ip-change.sh` suppose que la commande `mail` fonctionne sur la machine. Sinon, remplacez la dernière ligne par votre moyen de notification.

## Conditions d'utilisation

L'API n'enregistre pas les adresses. Gardez un rythme raisonnable : une requête par minute suffit. La liste complète des points d'accès est dans la [documentation de l'API](https://www.showip.fr/api/).

Ce dépôt est maintenu par l'auteur de ShowIP.
