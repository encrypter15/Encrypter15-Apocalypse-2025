#!/bin/bash
# Encrypter15 – Unkillable redirector rotation daemon
while :; do
    DOMAIN=$(shuf -n 1 redirectors.txt)
    echo "[$(date)] Rotating → https://$DOMAIN"
    sed -i "s|https://.*|$DOMAIN|g" /etc/caddy/Caddyfile
    caddy reload --config /etc/caddy/Caddyfile >/dev/null 2>&1
    sleep $((120 + RANDOM % 120))
done
