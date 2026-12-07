---
name: mudanca
description: Trilha "funcionalidade" da metodologia Mutirão para projetos que já existem. Cria docs/mudancas/NNN-nome.md com o porquê, critérios de aceite e tarefas, abre a branch e segue para /desenvolver; ao terminar, atualiza a SPEC. Use quando o usuário pedir uma funcionalidade nova, melhoria ou refatoração com várias etapas num projeto existente (não para bug pequeno).
---

# Mudança (trilha funcionalidade)

Para bug ou ajuste pequeno, **não use esta skill**: plan mode → corrigir → testar → commit.

## Passos
1. Se o projeto não tem `docs/SPEC.md`, tudo bem: a spec nasce aos poucos com as mudanças.
2. Entenda o pedido; pergunte só o que for decisivo (até 3 perguntas com opções).
3. Se precisar conhecer o código, use o agente **`executor-agy`** (modo `explorar`, cota do Google) — sem agy, o
   **`explorador`** (Haiku) — e peça só a conclusão.
4. Antes de construir algo grande, verifique se existe biblioteca pronta para a parte difícil (pesquisa rápida;
   use o agente `pesquisador` se valer a pena).
5. Crie `docs/mudancas/NNN-nome-curto.md` (NNN = próximo número com 3 dígitos) com o modelo `MUDANCA.md` desta pasta:
   por quê, critérios de aceite no formato "Quando X, o app deve Y", tarefas `- [ ]` com como conferir e marca de
   executor (sem marca, `(G)` ou `(C)`, como no `/plano`), o que fica fora e o risco conhecido. Ao planejar as
   tarefas, siga o "mínimo, mas completo" da skill `plano`.
   Confira cada critério nos 6 pontos da skill `spec` (claro, completo, consistente, verificável, rastreável,
   necessário); o que falhar é corrigido ou vira pergunta — nunca suposição.
6. Peça aprovação. Depois: `git switch -c feat/nome-curto` (ou `fix/...`) e marque `Status: em andamento`.
7. Siga com `/desenvolver` apontando para este arquivo, depois `/revisar`.
8. Ao concluir: copie os critérios para `docs/SPEC.md` (seção Requisitos, se existir), marque a mudança como
   `Status: concluída` e registre no `CHANGELOG.md` em "Não lançado".
9. Merge (só com a revisão aprovada):
   1. `git fetch` (se houver remote) e `git merge main` na branch, para trazê-la atualizada.
   2. Conflito? **Pare** e mostre ao usuário os arquivos em conflito; não resolva sozinho.
   3. Rode build e testes **nessa branch atualizada**. Algo falhou → não faça merge; volte ao `/revisar`.
   4. Tudo verde: `git switch main && git merge --no-ff <branch>`. Push só com o OK do usuário.
