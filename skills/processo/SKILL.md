---
name: processo
description: Diz em que fase o projeto está e qual é o próximo passo da metodologia Mutirão (ideia, reaproveitamento, spec, plano, desenvolvimento, revisão, entrega). Use quando o usuário perguntar "e agora?", "qual o próximo passo", "onde parei", ao retomar um projeto, ou quando não estiver claro qual trilha (rápida, funcionalidade, projeto novo) usar.
---

# Processo: onde estou e o que vem agora

## 1. Escolher a trilha (se for um pedido novo)
- **Rápida:** bug ou ajuste pequeno (até ~3 arquivos, sem decisão de design). Plan mode → corrigir → testar → commit. Não crie documentos.
- **Funcionalidade:** o projeto já existe e a mudança tem várias tarefas → `/mudanca`.
- **Projeto novo** (ou fork que vai mudar muito) → `/novo-projeto`.

## 2. Descobrir a fase (projeto existente)
Olhe só a existência e o cabeçalho dos arquivos (não leia tudo):

| Situação em `docs/` | Fase atual | Próximo passo |
|---|---|---|
| Sem `IDEIA.md` | 0 | `/ideia` |
| `IDEIA.md` sem `PESQUISA.md` | 0.5 | `/reaproveitar` |
| `PESQUISA.md` com veredito "usar como está" | Fim | Instalar/configurar o projeto encontrado |
| Sem `SPEC.md`, ou com `[?]` em aberto | 1 | `/spec` |
| Sem `PLANO.md`, ou plano com `Status: rascunho` | 2 | `/plano` |
| `PLANO.md` com tarefas `- [ ]` | 3 | `/desenvolver` |
| Todas as tarefas `- [x]` e checklist de revisão vazio | 4–5 | `/revisar` |
| `docs/revisoes/*.md` mais recente com `Status: em andamento` | 4–5 | `/revisar` (continuar o ciclo de correção) |
| `docs/revisoes/*.md` mais recente com `Status: escalada` | 4–5 | Mostrar ao usuário as pendências e perguntar como seguir |
| Revisão aprovada | 6–7 | `/entregar` |
| `docs/mudancas/NNN-*.md` com `Status: em andamento` | Funcionalidade | Continuar essa mudança |

## 3. Responder
Em 2–4 linhas: trilha, fase atual, o que falta nela e o comando do próximo passo. Se o contexto da conversa estiver
grande, sugira `/clear` antes da próxima fase (o estado está em `docs/`).

**Cota:** rode `agy usage` (ou `~/.gemini/bin/agy.exe usage`) e diga em uma linha quanto sobra no Google (Gemini e
Claude do Antigravity). O Mutirão gasta essa cota primeiro: tarefas vão para o `executor-agy`, e as fases de julgamento
(`spec`, `plano`) podem ser feitas no **Antigravity com o Claude Opus 5.5** — abrir a pasta do projeto lá e pedir
`processo` (as mesmas skills estão instaladas e o estado está em `docs/`).

A metodologia completa está em `docs/METODOLOGIA.md` do repositório mutirao.
