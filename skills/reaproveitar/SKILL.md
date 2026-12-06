---
name: reaproveitar
description: Fase 0.5 da metodologia metodo-apps. Pesquisa se já existe projeto open source, app ou biblioteca que resolve a ideia e dá um veredito — usar como está, fazer fork e melhorar, usar como biblioteca ou criar do zero — em docs/PESQUISA.md. Use depois de /ideia, ou sempre que o usuário perguntar se já existe algo pronto, se vale reaproveitar um projeto do GitHub ou se deve criar do zero.
---

# Reaproveitamento (fase 0.5)

Objetivo: não reinventar o que já existe, e não herdar um projeto ruim.

## Passos
1. Leia `docs/IDEIA.md` (problema, MVP, plataforma, restrições).
2. Chame o agente **`pesquisador`** com: o problema em uma frase, os itens do MVP, a plataforma e as restrições.
   Peça a lista de 3 a 5 candidatos já avaliados. Ele coleta e avalia; você não precisa abrir cada repositório.
   **Em paralelo**, se o agente `executor-gemini` existir, peça a ele (modo `pesquisar`) a mesma busca: o Gemini
   pesquisa no Google com outra visão e gasta a cota do Google. Junte as duas listas, sem duplicar, e confira com
   `gh repo view` os candidatos que só o Gemini achou antes de recomendá-los.
3. Com o resultado, decida o veredito pela tabela:

| Veredito | Condições |
|---|---|
| **Usar como está** | Cobre ≥ 90% do MVP, ativo, instala fácil. Criar seria retrabalho. |
| **Fork e melhorar** | Cobre boa parte, licença permite fork e publicação, commits no último ano ou código simples de manter, stack que você aceita. |
| **Usar como biblioteca** | Existe um pacote/núcleo bom, mas o app em volta não existe ou não serve. |
| **Criar do zero** | Nada cobre o essencial, projetos abandonados ou complexos demais, licença incompatível (ex.: sem licença, ou GPL quando você quer outra) ou stack errada. |

4. Preencha `docs/PESQUISA.md` com o modelo `PESQUISA.md` desta pasta. Seja direto na recomendação e no porquê.
5. Apresente ao usuário: tabela dos candidatos + veredito + o que isso muda no trabalho. Peça aprovação.
6. Depois de aprovado:
   - **Usar como está:** explique como instalar/configurar e encerre o fluxo.
   - **Fork e melhorar:** siga o AGENTS.md (`gh repo fork`, `origin` = fork, `upstream` = original), mantenha a licença
     original e registre nos créditos o que é do autor. A `/spec` descreverá só as mudanças.
   - **Biblioteca** ou **do zero:** siga para `/spec`. Os projetos parecidos entram nos créditos se servirem de referência.

## Regras
- Sem licença = não pode reaproveitar código (só como inspiração).
- Nunca copie código de um candidato sem registrar autor, link e licença nos créditos.
- Não clone nem execute código de candidatos nesta fase; avalie pelo GitHub.
