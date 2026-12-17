#!/bin/bash
# Reconhecimento inicial do alvo no laboratorio (rede host-only)
# Uso: ./01-reconhecimento.sh <IP_DO_ALVO>

ALVO="${1:-192.168.56.101}"

echo "[*] Testando conectividade com $ALVO..."
ping -c 4 "$ALVO"

echo "[*] Escaneando servicos com Nmap..."
nmap -sV "$ALVO"
