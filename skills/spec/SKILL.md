---
name: spec
description: Fase 1 da metodologia Mutirão. Escreve docs/SPEC.md com requisitos testáveis ("Quando X, o app deve Y"), telas, dados e regras, marcando dúvidas como [?] e perguntando até não sobrar nenhuma. Use depois de /reaproveitar, ou quando o usuário pedir para especificar, detalhar requisitos ou escrever a spec de um app.
---

# Especificação (fase 1)

Objetivo: descrever **o que** o app faz de forma que dê para testar. Ainda sem decidir tecnologia.
Melhor modelo para esta fase: Opus (julgamento). Se a conversa estiver no Sonnet, sugira `/model opus` ou `opusplan`.
Para poupar a cota do Claude Code, esta fase pode ser feita no **Antigravity com o Claude Opus 5.5** (cota do Google).

## Passos
1. Leia `docs/IDEIA.md` e `docs/PESQUISA.md`.
   - Se o veredito foi **fork**, a spec descreve só o que muda em relação ao projeto original (seção "Mudanças em relação ao original").
   - Se foi **biblioteca**, cite o pacote e o que ele já resolve.
2. Escreva `docs/SPEC.md` com o modelo `SPEC.md` desta pasta:
   - Cada item do MVP vira um ou mais **requisitos** numerados (`R1`, `R2`...) no formato
     "**Quando** <situação>, o app **deve** <comportamento observável>". Um requisito = uma coisa testável.
   - Casos de erro e vazio também viram requisitos ("Quando não houver internet, o app deve...").
   - Telas/fluxos em lista curta; dados com campos e tipos; regras de negócio numeradas.
3. Tudo que você não sabe vira `[?] pergunta` no próprio texto. Não invente.
4. Faça as perguntas dos `[?]` ao usuário, agrupadas (até 4 por vez, com opções). Atualize a spec com as respostas.
5. **Confira a qualidade** de cada requisito nos 6 critérios abaixo (régua do SWEBOK). Cada um é sim ou não, sem meio
   termo; dúvida razoável é não. Todo "não" cita o trecho da spec (ou diz o que falta) e é corrigido ou vira `[?]`.
   Nunca preencha uma lacuna com suposição.

   | # | Critério | Pergunta |
   |---|---|---|
   | 1 | Claro | Só existe uma leitura possível? (sem "e/ou", "etc.", "alguns", "rápido", "bonito", "fácil") |
   | 2 | Completo | Diz entradas, saída, caso de erro e caso vazio/extremo? |
   | 3 | Consistente | Não contradiz outro requisito, regra de negócio, a IDEIA ou o projeto original (fork)? |
   | 4 | Verificável | Dá para provar com um teste ou um comando/olhar objetivo? |
   | 5 | Rastreável | Liga-se a um item do MVP (e, em projeto existente, a uma tela, arquivo ou módulo)? |
   | 6 | Necessário e factível | É preciso para o MVP e cabe no escopo e na plataforma escolhidos? |

   Todo item do MVP tem requisito? Mostre ao usuário só os requisitos que falharam e o que foi ajustado.
6. Quando não houver `[?]`, mostre o resumo dos requisitos e peça aprovação. Marque `Status: aprovado`.
7. Próximo passo: `/plano`. Sugira `/clear` antes, se a conversa estiver longa.
