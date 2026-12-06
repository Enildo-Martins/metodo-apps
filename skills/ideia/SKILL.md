---
name: ideia
description: Fase 0 da metodologia metodo-apps. Transforma uma ideia solta de app em docs/IDEIA.md (problema, público, MVP, fora do escopo, plataforma) com perguntas curtas, uma de cada vez. Use quando o usuário disser que quer criar um app/site/ferramenta, tiver uma ideia nova, ou depois de /novo-projeto.
---

# Ideia (fase 0)

Objetivo: uma página que deixa claro **o que** será feito e **o que não** será. Nada de tecnologia ainda.

## Passos
1. Se já houver texto do usuário sobre a ideia, extraia dele o que der antes de perguntar.
2. Pergunte só o que faltar, **uma pergunta por vez**, de preferência com opções (use a ferramenta de perguntas quando existir):
   - Qual problema resolve e para quem?
   - Como a pessoa resolve isso hoje?
   - O que o app precisa fazer no mínimo para já ser útil (MVP)? Máximo ~5 itens.
   - O que fica **de fora** desta primeira versão?
   - Plataforma: desktop Windows, web, mobile, linha de comando, script?
   - Restrições: offline, gratuito, dados sensíveis, idioma, prazo.
   - É só para você ou para outras pessoas também?
3. Preencha `docs/IDEIA.md` usando o modelo `IDEIA.md` que está na pasta desta skill. Seja curto: uma página.
4. Mostre o resumo (MVP + fora do escopo) e peça aprovação. Ajuste até aprovar e marque `Status: aprovado`.
5. Próximo passo: `/reaproveitar` — sempre, antes de qualquer código.

## Regras
- Não sugira stack, biblioteca nem arquitetura aqui.
- Se a ideia for grande demais, proponha cortar o MVP e mover o resto para "Depois".
