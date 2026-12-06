---
name: mudanca
description: Trilha "funcionalidade" da metodologia metodo-apps para projetos que já existem. Cria docs/mudancas/NNN-nome.md com o porquê, critérios de aceite e tarefas, abre a branch e segue para /desenvolver; ao terminar, atualiza a SPEC. Use quando o usuário pedir uma funcionalidade nova, melhoria ou refatoração com várias etapas num projeto existente (não para bug pequeno).
---

# Mudança (trilha funcionalidade)

Para bug ou ajuste pequeno, **não use esta skill**: plan mode → corrigir → testar → commit.

## Passos
1. Se o projeto não tem `docs/SPEC.md`, tudo bem: a spec nasce aos poucos com as mudanças.
2. Entenda o pedido; pergunte só o que for decisivo (até 3 perguntas com opções).
3. Se precisar conhecer o código, use o agente **`explorador`** (Haiku) e peça só a conclusão.
4. Antes de construir algo grande, verifique se existe biblioteca pronta para a parte difícil (pesquisa rápida;
   use o agente `pesquisador` se valer a pena).
5. Crie `docs/mudancas/NNN-nome-curto.md` (NNN = próximo número com 3 dígitos) com o modelo `MUDANCA.md` desta pasta:
   por quê, critérios de aceite no formato "Quando X, o app deve Y", tarefas `- [ ]` com como conferir.
6. Peça aprovação. Depois: `git switch -c feat/nome-curto` (ou `fix/...`) e marque `Status: em andamento`.
7. Siga com `/desenvolver` apontando para este arquivo, depois `/revisar`.
8. Ao concluir: copie os critérios para `docs/SPEC.md` (seção Requisitos, se existir), marque a mudança como
   `Status: concluída`, faça merge na `main` quando os testes passarem e registre no `CHANGELOG.md` em "Não lançado".
