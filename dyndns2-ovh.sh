#!/bin/sh
# dyndns2-ovh.sh: OVH DynHost and other dyndns2-compatible services
IP=$(curl -fsS --max-time 10 https://ipv4.showip.fr/ip)
curl -fsS -u "username:password" "https://www.ovh.com/nic/update?system=dyndns&hostname=home.example.com&myip=$IP"
