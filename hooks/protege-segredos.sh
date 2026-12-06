#!/usr/bin/env bash
# Hook PreToolUse do metodo-apps: impede o agente de ler ou editar arquivos de segredo.
# Recebe o JSON da chamada pela entrada padrão.
#   Claude Code:  sem argumentos        -> bloqueia saindo com 2 e explica no stderr
#   Antigravity:  com --antigravity     -> bloqueia imprimindo {"decision":"deny"} e saindo com 0
modo="claude"
[ "$1" = "--antigravity" ] && modo="antigravity"

entrada="$(cat)"

# Extrai o caminho do arquivo sem depender de jq.
# Claude Code: file_path / notebook_path. Antigravity: Path / AbsolutePath / TargetFile.
caminho="$(printf '%s' "$entrada" \
  | grep -oE '"(file_path|notebook_path|Path|AbsolutePath|TargetFile)"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n1 \
  | sed -E 's/^"[A-Za-z_]+"[[:space:]]*:[[:space:]]*"//; s/"$//')"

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

[ "$bloquear" -eq 0 ] && exit 0

motivo="Bloqueado pelo metodo-apps: '$nome' pode conter segredos. Não leia nem edite este arquivo. Use um arquivo de exemplo (.env.example) com valores falsos ou peça ao usuário para editar manualmente."
if [ "$modo" = "antigravity" ]; then
  motivo_json="$(printf '%s' "$motivo" | sed 's/\\/\\\\/g; s/"/\\"/g')"
  printf '{"decision":"deny","reason":"%s"}\n' "$motivo_json"
  exit 0
fi
echo "$motivo" >&2
exit 2
