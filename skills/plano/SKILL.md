---
name: plano
description: Fase 2 da metodologia metodo-apps. A partir da SPEC aprovada, define stack, arquitetura, decisões, direção visual e uma lista de tarefas pequenas e verificáveis em docs/PLANO.md. Use depois de /spec, ou quando o usuário pedir para planejar a implementação, escolher tecnologia ou quebrar o trabalho em tarefas.
---

# Planejamento (fase 2)

Melhor modelo: Opus em plan mode (ou `opusplan`). É a fase onde raciocínio caro compensa.

## Passos
1. Leia `docs/SPEC.md` (aprovada), `docs/PESQUISA.md` e o `CLAUDE.md` do projeto e da pasta-mãe (as regras não negociáveis).
2. Se o projeto já tem código (fork ou existente), use o agente **`explorador`** (Haiku) para mapear estrutura, build e
   testes. Peça só a conclusão.
3. Para bibliotecas e APIs, consulte documentação atual (Context7 ou site oficial) em vez de confiar na memória.
4. Escreva `docs/PLANO.md` com o modelo `PLANO.md` desta pasta:
   - **Stack** com o porquê de cada escolha (prefira o que o usuário já usa: .NET, web, Python ou Flutter).
   - **Arquitetura**: pastas/camadas e como os dados fluem. Simples primeiro.
   - **Decisões**: cada escolha não óbvia com alternativa descartada e motivo (1 linha cada).
   - **Direção visual** (se houver interface): referência de estilo, paleta, fontes, espaçamento, tom. Evite os padrões
     de "cara de IA": gradiente roxo, cards iguais com ícone em cima, tudo centralizado, sombra em tudo, emoji como ícone.
     Se a skill `frontend-design` estiver instalada, use-a para definir a direção.
   - **Tarefas**: lista `- [ ]` em ordem, cada uma pequena (meia hora a duas horas de trabalho), citando os requisitos
     (`R1`...) que atende e **como conferir** (teste, comando ou o que ver na tela). Primeira tarefa: esqueleto que
     compila e roda. Marque com `(T)` as tarefas com lógica que exigem teste antes do código.
5. Confira contra a SPEC: todo requisito aparece em alguma tarefa? Confira contra o CLAUDE.md: nada viola as regras?
6. Apresente o plano (stack, decisões, direção visual, número de tarefas) e peça aprovação. Marque `Status: aprovado`.
7. Próximo passo: `/desenvolver`. Sugira `/clear` e trocar para Sonnet (ou `opusplan`) antes.
