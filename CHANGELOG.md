# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e versões em [SemVer](https://semver.org/lang/pt-BR/).

## [0.2.0] - 2026-12-06
### Adicionado
- Integração com o Antigravity/Gemini: agente `executor-gemini` (chama `agy -p` para gastar a cota do Google AI Pro),
  tarefas `(G)` no plano, pesquisa paralela no `/reaproveitar` e segunda opinião no `/revisar`.
- `regras/AGENTS.md`: regras da metodologia para qualquer agente; o instalador copia para `~/.gemini/config/`.
- Hook `protege-segredos` também no Antigravity (`hooks/antigravity-hooks.json`).
### Alterado
- Modelo de projeto: regras em `AGENTS.md` (compartilhado) e `CLAUDE.md` só importa com `@AGENTS.md`.
- `Instalar.ps1` instala também no Antigravity (skills, agentes como referência, regras e hook).

## [0.1.0] - 2026-12-06
### Adicionado
- Metodologia com três trilhas (rápida, funcionalidade, projeto novo) e fases da ideia à entrega.
- Skills: `processo`, `novo-projeto`, `ideia`, `reaproveitar`, `spec`, `plano`, `mudanca`, `desenvolver`, `revisar`, `entregar`.
- Agentes com modelo fixo: `explorador` (Haiku), `pesquisador`, `implementador` e `verificador` (Sonnet).
- Hook `protege-segredos` que bloqueia ler/editar `.env`, certificados e chaves.
- Modelos de documentos e de projeto para .NET desktop, Web, Python e Mobile (Flutter).
- Script `Instalar.ps1` para instalar no `~\.claude` sem a CLI.
