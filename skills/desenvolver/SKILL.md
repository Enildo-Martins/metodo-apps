---
name: desenvolver
description: Fase 3 da metodologia metodo-apps. Executa as tarefas pendentes do docs/PLANO.md (ou de uma docs/mudancas/NNN-*.md) uma por vez com o agente implementador (Sonnet), conferindo cada uma, commitando e marcando a tarefa. Use quando o plano estiver aprovado e o usuário pedir para implementar, começar a codar, continuar o desenvolvimento ou fazer a próxima tarefa.
---

# Desenvolvimento (fase 3)

Você (conversa principal) **coordena**; o agente `implementador` **executa**. Isso mantém a conversa leve e põe o
trabalho repetitivo no Sonnet.

## Antes de começar
1. Confirme que o plano (ou a mudança) está `Status: aprovado`/`em andamento`.
2. Garanta a branch: `feat/...` ou `fix/...` (nunca trabalhe direto na `main`, exceto no esqueleto inicial do projeto).
3. `git status` limpo. Se não estiver, pergunte o que fazer com as alterações.

## Ciclo por tarefa
1. Pegue a primeira `- [ ]` do arquivo.
2. Escolha o executor e passe: texto da tarefa, requisitos citados (cole os `R`/`C` da SPEC ou da mudança), como
   conferir, se é `(T)`, e as decisões/direção visual relevantes do PLANO. Peça um resumo curto de volta.
   - Tarefa marcada `(G)` → agente **`executor-gemini`** (modo `implementar`), que usa a cota do Google. Se ele responder
     "sem cota" ou "agy não encontrado", use o `implementador`.
   - Demais tarefas → agente **`implementador`** (Sonnet).
   - Tarefas independentes e que não mexem nos mesmos arquivos podem rodar em paralelo — exceto duas do Gemini
     ao mesmo tempo na mesma pasta.
   - **No Antigravity** (sem esses subagentes): faça a tarefa você mesmo seguindo `agents/implementador.md`.
3. Confira você mesmo o critério "Conferir" (rode o teste/comando; para interface, abra o app quando possível).
   Se falhar, devolva ao mesmo executor com o erro exato. Depois de 2 falhas, passe a tarefa para o `implementador`
   (se estava no Gemini) ou analise você mesmo / troque para Opus.
   **Trabalho do Gemini:** leia o diff inteiro (`git diff`) antes de aceitar; desfaça o que fugir da tarefa.
   **Em qualquer executor:** o diff tem abstração, opção ou código "para depois" que a tarefa não pediu? Peça para
   tirar. Faltou teste, validação ou tratamento de erro "para ficar menor"? Devolva: isso é tarefa inacabada.
   Se o executor relatou divergência do plano, decida com o usuário (ou registre nas Notas, se for trivial).
4. Commit pequeno em português no imperativo (`Adiciona ...`, `Corrige ...`), marque `- [x]` no arquivo
   acrescentando quem fez e em quantas tentativas (`feito: claude, 1 tentativa` / `feito: gemini, 2 tentativas`) e
   inclua o arquivo no mesmo commit. Isso diz ao `/revisar` quem deve revisar o quê e, com o tempo, mostra que tipo
   de tarefa vale marcar com `(G)`.
5. Siga para a próxima. A cada ~5 tarefas, diga em uma linha o progresso.

## Quando parar e perguntar
- A tarefa exige uma decisão que não está no PLANO.
- A SPEC parece errada ou incompleta (anote como `[?]` e pergunte).
- Algo pede segredo, conta, pagamento ou instalação fora do projeto.

## Ao terminar
Todas `- [x]` → próximo passo `/revisar`.
