<!-- metodo-apps:regras -->
# Metodologia metodo-apps (regras para qualquer agente: Claude Code, Antigravity, Gemini)

## Processo
- **Trilha pelo tamanho:** bug/ajuste pequeno → planejar, corrigir, testar, commit (sem documentos). Funcionalidade num
  projeto existente → skill `mudanca`. Projeto novo → skill `novo-projeto`.
- **Fases do projeto novo:** `ideia` → `reaproveitar` → `spec` → `plano` → `desenvolver` → `revisar` → `entregar`.
  O estado fica em `docs/` do projeto (IDEIA, PESQUISA, SPEC, PLANO, mudancas/). A skill `processo` diz o próximo passo.
- Sempre pesquisar se já existe projeto open source pronto antes de escrever código (skill `reaproveitar`).
- **Paradas para aprovação do usuário:** escopo da ideia, veredito de reaproveitamento, spec sem `[?]`, plano, push e Release.
- Tarefas `- [ ]` do PLANO são marcadas `- [x]` no mesmo commit que as conclui, com quem fez (`feito: claude|gemini, N tentativas`).
- **Mínimo, mas completo:** menor solução que resolve a tarefa inteira, reusando o que já existe; nunca cortar teste,
  validação, tratamento de erro, segurança ou acessibilidade. Fugiu do plano? Avise, não decida sozinho.
- Revisões ficam em `docs/revisoes/`; o ciclo de correção tem no máximo 3 rodadas antes de voltar ao usuário.
- Merge só depois de atualizar a branch com a `main` e rodar os testes nela; conflito de Git nunca é resolvido sozinho.

## Agentes citados nas skills
As skills mandam chamar os agentes `explorador`, `pesquisador`, `implementador`, `verificador` e `executor-gemini`.
- **No Claude Code** eles existem como subagentes.
- **No Antigravity** (ou outra ferramenta sem esses subagentes): leia as instruções do agente em
  `~/.gemini/config/metodo-apps/agents/<nome>.md` e faça o trabalho você mesmo, ou com os seus próprios subagentes.
  Ignore o `executor-gemini` (você já é o Gemini) e o campo `model:`.

## Segurança
- Nunca leia nem edite `.env`, certificados (`.pfx`, `.p12`, `.pem`, `.key`, `.jks`) ou chaves. Use `.env.example`
  com valores falsos.
- Nunca faça push, Release, repositório público ou envie mensagens sem o OK explícito do usuário.
- Commits pequenos, em português, no imperativo. Nunca commitar segredos.
