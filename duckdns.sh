#!/bin/sh
# duckdns.sh: updates the IPv4 and IPv6 addresses of a DuckDNS name
DOMAIN=home             # home.duckdns.org
TOKEN=your-token        # shown on duckdns.org once logged in
IP4=$(curl -fsS --max-time 10 https://ipv4.showip.fr/ip)
IP6=$(curl -fsS --max-time 10 https://ipv6.showip.fr/ip)
curl -fsS "https://www.duckdns.org/update?domains=$DOMAIN&token=$TOKEN&ip=$IP4&ipv6=$IP6"
