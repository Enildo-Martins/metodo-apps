---
name: entregar
description: Fases 6 e 7 da metodologia Mutirão (versão e entrega). Faz merge na main, define a versão SemVer, atualiza CHANGELOG e README (print, instalação, créditos), garante o script de instalação, cria a tag e, com autorização, publica o push e o GitHub Release com o executável ou pacote. Use quando a revisão estiver aprovada e o usuário pedir para lançar, publicar, versionar, gerar release ou entregar o app.
---

# Versão e entrega (fases 6–7)

Push, Release e qualquer coisa pública **só com o OK explícito do usuário** nesta conversa.

## 1. Pré-condições
- `/revisar` concluído (relatório em `docs/revisoes/` com `Status: aprovada`, checklist verde) e `git status` limpo.
  Revisão `escalada` ou ausente → não entregue; volte ao `/revisar` ou pergunte ao usuário.
- Nenhum segredo no histórico (`gitleaks detect --log-opts="--all" --redact`).

## 2. Versão
- Regra SemVer: `MAJOR` quebra compatibilidade, `MINOR` adiciona funcionalidade, `PATCH` só corrige. Primeira versão
  utilizável: `v0.1.0`; estável para outras pessoas: `v1.0.0`.
- Atualize o número onde a stack guarda (`.csproj` `<Version>`, `package.json`, `pyproject.toml`, `pubspec.yaml`).
- `CHANGELOG.md`: mova "Não lançado" para `## [X.Y.Z] - AAAA-MM-DD` com Adicionado / Alterado / Corrigido.

## 3. README (em português, seguindo o AGENTS.md)
O rascunho do README, do CHANGELOG e das notas do Release pode ser feito pelo `executor-agy` (modo `documentar`,
cota do Google); você confere e ajusta.
Nome e descrição + print/GIF, funcionalidades, como instalar e usar (comandos prontos), estrutura, **créditos** (tabela:
projeto/biblioteca/ícone/fonte, link, autor, uso, licença — inclua as referências do `docs/PESQUISA.md`), licença.
Em fork: deixe claro o que é do autor original e o que foi alterado.

## 4. Instalação e pacote
- `scripts/Instalar.ps1` (UTF-8 com BOM) que compila e instala localmente numa pasta ignorada pelo Git (`app\`).
- Pacote para o Release, conforme a stack:
  - .NET: `dotnet publish -c Release -r win-x64 --self-contained` → zip da pasta publicada (ou instalador, se houver).
  - Web: build estático → GitHub Pages ou zip do `dist/`.
  - Python: `pyinstaller` (exe) ou wheel.
  - Flutter: `flutter build apk --release`.
- Teste o pacote numa pasta limpa antes de publicar.

## 5. Git e GitHub
1. Merge da branch na `main`, nesta ordem:
   1. Na branch: `git fetch` (se houver remote) e `git merge main`, para trazê-la atualizada.
   2. Conflito? **Pare** e mostre ao usuário os arquivos em conflito; não resolva sozinho.
   3. Rode build e testes **nessa branch atualizada**. Algo falhou → não faça merge, não crie tag; volte ao `/revisar`.
   4. Tudo verde: `git switch main && git merge --no-ff feat/...`.
2. Tag: `git tag -a vX.Y.Z -m "vX.Y.Z"`.
3. **Pergunte** antes de: `git push --follow-tags` e
   `gh release create vX.Y.Z <arquivos> --title "vX.Y.Z" --notes-file <notas>` (notas = seção do CHANGELOG).
4. Se o repositório ainda não existe no GitHub: `gh repo create <nome> --public --source . --push` (também com OK).

## 6. Fechamento
- Atualize a tabela de projetos no `README.md` da pasta-mãe (`Claude\README.md`), se existir.
- Diga ao usuário: versão, link do Release, como instalar.
