<!-- mutirao:regras -->
# Mutirão — a metodologia (regras para qualquer agente: Claude Code, Antigravity, Gemini)

## Processo
- **Trilha pelo tamanho:** bug/ajuste pequeno → planejar, corrigir, testar, commit (sem documentos). Funcionalidade num
  projeto existente → skill `mudanca`. Projeto novo → skill `novo-projeto`.
- **Fases do projeto novo:** `ideia` → `reaproveitar` → `spec` → `plano` → `desenvolver` → `revisar` → `entregar`.
  O estado fica em `docs/` do projeto (IDEIA, PESQUISA, SPEC, PLANO, mudancas/). A skill `processo` diz o próximo passo.
- Sempre pesquisar se já existe projeto open source pronto antes de escrever código (skill `reaproveitar`).
- **Paradas para aprovação do usuário:** escopo da ideia, veredito de reaproveitamento, spec sem `[?]`, plano, push e Release.
- Tarefas `- [ ]` do PLANO são marcadas `- [x]` no mesmo commit que as conclui, com quem fez (`feito: gemini|claude-agy|claude, N tentativas`).
- **Cota do Google primeiro:** tarefas sem marca vão para o Claude do Antigravity, `(G)` para o Gemini e só `(C)` para
  o Claude Code. O diff de qualquer agente é lido antes do commit.
- **Mínimo, mas completo:** menor solução que resolve a tarefa inteira, reusando o que já existe; nunca cortar teste,
  validação, tratamento de erro, segurança ou acessibilidade. Fugiu do plano? Avise, não decida sozinho.
- Revisões ficam em `docs/revisoes/`; o ciclo de correção tem no máximo 3 rodadas antes de voltar ao usuário.
- Merge só depois de atualizar a branch com a `main` e rodar os testes nela; conflito de Git nunca é resolvido sozinho.
- **RTK** (se instalado) resume a saída de comandos. Resumo não é prova: quando a decisão depender da saída completa
  (falha de teste, aviso, linha que "não existe"), rode `rtk proxy <comando>`. `git diff`/`git show` ficam inteiros.

## Agentes citados nas skills
As skills mandam chamar os agentes `explorador`, `pesquisador`, `implementador`, `verificador` e `executor-agy`.
- **No Claude Code** eles existem como subagentes.
- **No Antigravity** (ou outra ferramenta sem esses subagentes): leia as instruções do agente em
  `~/.gemini/config/mutirao/agents/<nome>.md` e faça o trabalho você mesmo, ou com os seus próprios subagentes.
  Ignore o campo `model:`. O `executor-agy` serve para o Claude Code gastar a cota do Google; aqui você já está nela,
  então faça a tarefa você mesmo (ou com seus subagentes).

## Segurança
- Nunca leia nem edite `.env`, certificados (`.pfx`, `.p12`, `.pem`, `.key`, `.jks`) ou chaves. Use `.env.example`
  com valores falsos.
- Nunca faça push, Release, repositório público ou envie mensagens sem o OK explícito do usuário.
- Commits pequenos, em português, no imperativo. Nunca commitar segredos.
