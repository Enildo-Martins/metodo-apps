#!/usr/bin/env bash
# Hook PreToolUse do metodo-apps: impede o Claude de ler ou editar arquivos de segredo.
# Recebe o JSON da chamada pela entrada padrão. Sai com 2 (bloqueia) e explica no stderr.

entrada="$(cat)"

# Extrai o caminho do arquivo (file_path ou notebook_path) sem depender de jq.
caminho="$(printf '%s' "$entrada" | grep -oE '"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 \
  | sed -E 's/^"[a-z_]+"[[:space:]]*:[[:space:]]*"//; s/"$//')"

[ -z "$caminho" ] && exit 0

# Nome do arquivo (aceita / e \ como separador; \\ vem escapado no JSON).
nome="${caminho##*/}"
nome="${nome##*\\}"
nome_min="$(printf '%s' "$nome" | tr '[:upper:]' '[:lower:]')"

# Modelos de exemplo são permitidos.
case "$nome_min" in
  .env.example|.env.sample|.env.template|*.example|*.sample) exit 0 ;;
esac

bloquear=0
case "$nome_min" in
  .env|.env.*|*.pfx|*.p12|*.pem|*.key|*.jks|*.keystore|*.snk|id_rsa|id_rsa.*|id_ed25519|id_ed25519.*|key.properties|credentials.json|secrets.json)
    bloquear=1 ;;
esac

if [ "$bloquear" -eq 1 ]; then
  echo "Bloqueado pelo metodo-apps: '$nome' pode conter segredos. Não leia nem edite este arquivo. Use um arquivo de exemplo (.env.example) com valores falsos ou peça ao usuário para editar manualmente." >&2
  exit 2
fi

exit 0
