#!/bin/sh
# ip-change.sh: notifies you when the public IPv4 address changes
# Every 10 minutes (crontab -e): */10 * * * * $HOME/bin/ip-change.sh
FILE="$HOME/.last-ip"
IP=$(curl -fsS --max-time 10 https://ipv4.showip.fr/ip) || exit 0
case "$IP" in ''|*[!0-9.]*) exit 0 ;; esac
[ "$IP" = "$(cat "$FILE" 2>/dev/null)" ] && exit 0
echo "$IP" > "$FILE"
echo "New IPv4 address: $IP" | mail -s "IP address changed" you@example.com
