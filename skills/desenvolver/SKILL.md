---
name: desenvolver
description: Fase 3 do Mutirão. Executa as tarefas pendentes do docs/PLANO.md (ou de uma docs/mudancas/NNN-*.md) gastando primeiro a cota do Google — agente executor-agy com Gemini ou com o Claude do Antigravity, inclusive várias tarefas em paralelo em cópias separadas do repositório — e o implementador (Sonnet do Claude Code) só nas tarefas (C) ou quando o agy falha; confere, commita e marca cada tarefa. Use quando o plano estiver aprovado e o usuário pedir para implementar, começar a codar, continuar o desenvolvimento ou fazer a próxima tarefa.
---

# Desenvolvimento (fase 3)

Você (conversa principal) **coordena e confere**; os agentes **executam**. Regra de ouro: **cota do Google primeiro**.
A cota do Claude Code fica para coordenar, revisar diffs e as tarefas que precisam dele.

## Antes de começar
1. Confirme que o plano (ou a mudança) está `Status: aprovado`/`em andamento`.
2. Garanta a branch: `feat/...` ou `fix/...` (nunca trabalhe direto na `main`, exceto no esqueleto inicial do projeto).
3. `git status` limpo. Se não estiver, pergunte o que fazer com as alterações.
4. Veja a cota: `agy usage` (ou `~/.gemini/bin/agy.exe usage`). Diga em uma linha quanto sobra de "Gemini" e de
   "Claude and GPT". Sem `agy` instalado → tudo vai para o `implementador`.

## Quem faz cada tarefa
| Marca no plano | Executor | Modelo (escolhido pelo `executor-agy`) |
|---|---|---|
| `(G)` | `executor-agy`, modo `implementar` | Gemini |
| sem marca | `executor-agy`, modo `implementar` | Claude Sonnet do Antigravity (cota do Google) |
| `(C)` | `implementador` | Sonnet do Claude Code |

- **Cota do Google acabou → volta para o Claude Code, sem gastar tentativa:**
  - resposta começa com `SEM COTA NO AGY até <hora>` → mande a tarefa ao `implementador`;
  - resposta começa com `SEM COTA NO AGY (interrompido) até <hora>` → a tarefa parou no meio. Descarte o que ela
    deixou (a pasta estava limpa antes: `git restore --staged --worktree .` e `git clean -fd`, só na pasta/cópia
    daquela tarefa) e mande ao `implementador` do zero;
  - nos dois casos, avise em uma linha ("cota do Google esgotada até <hora>; seguindo no Claude Code") e **pause o
    agy até essa hora**: as próximas tarefas vão direto para o `implementador`, sem chamar o `executor-agy`. Passada
    a hora, volte a usar o agy normalmente.
- `agy não encontrado` → tudo no `implementador` pelo resto da sessão.
- Mesma tarefa falhou 2 vezes no `executor-agy` (por erro da tarefa, não de cota) → `implementador`. Falhou 2 vezes no
  `implementador` → analise você mesmo ou troque para Opus.
- Reserva: o `executor-agy` deixa 10% de cada cota do Google sem usar, para você usar o Antigravity na mão. Para
  guardar mais, diga ao chamar: "reserva: 25%".
- **No Antigravity** (sem esses subagentes): faça a tarefa você mesmo seguindo `agents/implementador.md`.

O que passar ao executor: texto da tarefa, requisitos citados (cole os `R`/`C` da SPEC ou da mudança), como conferir,
se é `(T)`, as decisões/direção visual relevantes do PLANO e a pasta onde trabalhar. Peça um resumo curto de volta.
Para o `executor-agy`, inclua os **comandos de verificação exatos** (ex.: `dotnet test`, `npm test`): sem interface,
o agy só roda os comandos liberados um a um. Se ele voltar com "comando negado", rode a verificação você mesmo.

## Em paralelo (até 3 tarefas ao mesmo tempo)
Tarefas seguidas que **não dependem uma da outra e não mexem nos mesmos arquivos** podem rodar juntas, cada uma na sua
cópia do repositório:
1. Para cada tarefa: `git worktree add ../.mutirao-wt/<projeto>-T<n> -b tarefa/T<n>` (a partir da branch atual).
2. Dispare os executores (em segundo plano), cada um com a pasta da sua cópia. Se um deles voltar sem cota, os
   outros do lote que também voltarem assim seguem a mesma regra (descartar o que ficou na cópia e passar ao
   `implementador`).
3. Ao voltar cada resultado: confira e faça o commit **dentro da cópia** (passos 3–4 do ciclo abaixo).
4. Na branch principal: `git merge --no-ff tarefa/T<n>` uma por vez. Conflito → pare e resolva com o usuário.
5. Limpe: `git worktree remove ../.mutirao-wt/<projeto>-T<n>` e `git branch -d tarefa/T<n>`.

Na dúvida se as tarefas se cruzam, rode em sequência.

## Ciclo por tarefa
1. Pegue a primeira `- [ ]` do arquivo (ou o lote para rodar em paralelo).
2. Mande ao executor certo (tabela acima).
3. Confira você mesmo o critério "Conferir" (rode o teste/comando; para interface, abra o app quando possível).
   Se falhar, devolva ao mesmo executor com o erro exato (contando a tentativa).
   **Leia o diff** antes de aceitar — inteiro quando veio do agy; desfaça o que fugir da tarefa. Para economizar,
   comece por `git diff --stat` e leia só os arquivos que a tarefa deveria tocar e os que não deveria.
   Com o **RTK** instalado, `git diff`/`git show` vêm inteiros (excluídos da reescrita); já a saída de testes e build
   vem resumida — se precisar ver uma falha completa, rode `rtk proxy <comando>`.
   **Em qualquer executor:** o diff tem abstração, opção ou código "para depois" que a tarefa não pediu? Peça para
   tirar. Faltou teste, validação ou tratamento de erro "para ficar menor"? Devolva: isso é tarefa inacabada.
   Se o executor relatou divergência do plano, decida com o usuário (ou registre nas Notas, se for trivial).
4. Commit pequeno em português no imperativo (`Adiciona ...`, `Corrige ...`), marque `- [x]` no arquivo
   acrescentando quem fez e em quantas tentativas (`feito: gemini, 1 tentativa` / `feito: claude-agy, 2 tentativas` /
   `feito: claude, 1 tentativa`) e inclua o arquivo no mesmo commit. Isso diz ao `/revisar` quem deve revisar o quê e
   mostra, com o tempo, que tipo de tarefa o Gemini resolve bem.
5. Siga para a próxima. A cada ~5 tarefas, diga em uma linha o progresso e a cota restante.

## Fora das tarefas, também na cota do Google
- Entender um trecho do código → `executor-agy` modo `explorar` (antes do `explorador`).
- README, CHANGELOG, comentários, textos de tela → `executor-agy` modo `documentar`.

## Quando parar e perguntar
- A tarefa exige uma decisão que não está no PLANO.
- A SPEC parece errada ou incompleta (anote como `[?]` e pergunte).
- Algo pede segredo, conta, pagamento ou instalação fora do projeto.

## Ao terminar
Todas `- [x]` → próximo passo `/revisar`.
