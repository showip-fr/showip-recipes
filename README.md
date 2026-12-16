# showip-recipes

[Français](README.fr.md)

Short scripts to get your public IP address, be notified when it changes and keep a dynamic DNS record up to date, using [ShowIP](https://www.showip.fr/en/). Free, no API key, no sign-up.

## One command

```
curl showip.fr
curl -4 showip.fr                      # force IPv4
curl -6 showip.fr                      # force IPv6
curl showip.fr/ua                      # the User-Agent sent
curl -s https://ipv4.showip.fr/ip.json | jq -r .ip
```

PowerShell:

```
irm https://ipv4.showip.fr/ip
```

## Contents

| File | What it does |
|---|---|
| [`ip-change.sh`](ip-change.sh) | emails you when your IPv4 address changes (cron) |
| [`home-assistant.yaml`](home-assistant.yaml) | IP address sensor and change notification |
| [`duckdns.sh`](duckdns.sh) | updates IPv4 and IPv6 on DuckDNS |
| [`dyndns2-ovh.sh`](dyndns2-ovh.sh) | updates an OVH DynHost or a dyndns2 service |

Replace the example values (email address, token, credentials) before running a script. A script holding a token or password should be readable only by you (`chmod 700`) and should never be published.

For email, `ip-change.sh` assumes the `mail` command works on your machine. If it doesn't, replace the last line with your own notification method.

## Terms of use

The API does not log addresses. Keep a reasonable pace: one request per minute is enough. All endpoints are listed in the [API documentation](https://www.showip.fr/en/api/).

This repository is maintained by the author of ShowIP.
