# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e versões em [SemVer](https://semver.org/lang/pt-BR/).

## [0.3.0] - 2026-12-07
Ideias trazidas do [orcaADE-superpowers-skills](https://github.com/vnmartinez/orcaADE-superpowers-skills) e do ponytail.
### Adicionado
- `/revisar`: relatório em `docs/revisoes/` com achados numerados e ciclo de correção (só os itens da lista,
  reavaliação focada, no máximo 3 rodadas; depois escala para o usuário).
- `/spec` e `/mudanca`: conferência de cada requisito nos 6 critérios do SWEBOK, com o trecho como prova.
- Regra "mínimo, mas completo" no `/plano`, no `implementador` e no `executor-gemini`, com trava contra cortar teste,
  validação, tratamento de erro e segurança.
- Seções "Deixado de fora" e "Risco conhecido" no modelo do PLANO (e "Risco conhecido" na mudança).
- Tarefas marcadas com quem fez e em quantas tentativas (`feito: gemini, 2 tentativas`).
### Alterado
- Revisão cruzada: o Claude revisa o que o Gemini fez e o Gemini dá a segunda opinião sobre o que o Claude fez.
- `implementador` responde `PASSOU`/`FALHOU` com evidência e avisa quando precisou fugir do plano.
- `/entregar` e `/mudanca`: merge só depois de atualizar a branch com a `main` e rodar os testes nela; conflito para e pergunta.
- `/processo` reconhece revisão em andamento ou escalada.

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
