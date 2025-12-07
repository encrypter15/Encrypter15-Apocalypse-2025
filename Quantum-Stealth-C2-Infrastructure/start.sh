#!/bin/bash
# Encrypter15 – Quantum-Stealth C2 – rotates every 180s through Cloudflare + Azure + AWS + blockchain
while :; do
    DOMAINS=($(curl -s https://encrypter15.net/redirectors.txt))
    DOMAIN=${DOMAINS[$RANDOM % ${#DOMAINS[@]}]}
    echo "[+] C2 active → https://$DOMAIN"
    caddy run --config Caddyfile --adapter caddyfile &
    sleep 180
    killall caddy
done
