# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e versões em [SemVer](https://semver.org/lang/pt-BR/).

## [0.5.0] - 2026-12-07
### Adicionado
- Suporte opcional ao [RTK](https://github.com/rtk-ai/rtk) (edição oss), que resume a saída de `git`, build e testes no
  Claude Code e no Antigravity. Guia em `docs/RTK.md`, com a configuração exigida: `git diff` e `git show` ficam
  fora da reescrita, porque o resumo do RTK corta linhas alteradas e a revisão precisa do diff inteiro.
### Alterado
- `executor-agy` libera cada comando nas duas formas (`npm test` e `rtk npm test`), já que o plugin do RTK no
  Antigravity reescreve antes da checagem de permissão; e pede que os comandos sejam digitados sem acrescentar nada.
- Regra "resumo não é prova": quando a decisão depende da saída completa, usar `rtk proxy <comando>` (regras
  compartilhadas, `/desenvolver` e `verificador`).

## [0.4.1] - 2026-12-07
### Corrigido
- Cota do Google que acaba no meio de uma tarefa não conta mais como falha: o `executor-agy` responde
  `SEM COTA NO AGY (interrompido) até <hora>`, o `/desenvolver` descarta o que ficou pela metade e manda a tarefa ao
  Claude Code sem gastar tentativa.
- Depois de um "sem cota", o agy fica pausado até a hora de renovação (em hora local) e as tarefas vão direto ao
  Claude Code, sem chamar o agy a cada uma.
### Adicionado
- Reserva ajustável da cota do Google (padrão 10%, ex.: "reserva: 25%") para sobrar para o uso manual do Antigravity.

## [0.4.0] - 2026-12-07
### Alterado
- O projeto agora se chama **Mutirão** (antes `metodo-apps`): repositório `Enildo-Martins/mutirao`, plugin `mutirao`.
  O `Instalar.ps1` remove sozinho o que a versão antiga instalou com o nome velho.
- **Cota do Google primeiro:** tarefas do plano sem marca vão para o Claude Sonnet 5.5 do Antigravity, `(G)` para o
  Gemini e só `(C)` para o Claude Code. Spec e plano podem ser feitos no Antigravity com o Claude Opus 5.5.
- O agente `executor-gemini` virou `executor-agy`: escolhe entre Gemini e o Claude do Antigravity conforme a tarefa e a
  cota (`agy usage`), troca de grupo quando um acaba e usa `--output-format json`.
- Revisão cruzada considera `claude-agy` como Claude: o Gemini revisa o que o Claude fez (nos dois lugares) e vice-versa.
### Adicionado
- `executor-agy` com os modos `corrigir`, `explorar` (mapear código) e `documentar` (README, CHANGELOG, notas).
- `/desenvolver` roda até 3 tarefas independentes em paralelo, cada uma num `git worktree`.
- `/processo` e `/desenvolver` mostram a cota restante do Google.
- README de vitrine (diagrama do fluxo, selos, tabela de quem faz o quê) e versão em inglês (`README.en.md`).
### Corrigido
- O agy sem interface negava todo comando de terminal (o Gemini editava, mas não rodava testes nem `git`). Agora o
  `executor-agy` libera, só naquela execução (`--settings`), exatamente os comandos de verificação da tarefa e alguns
  `git` de leitura. Continua proibido `--dangerously-skip-permissions`, e também o modo padrão, que roda qualquer comando.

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
