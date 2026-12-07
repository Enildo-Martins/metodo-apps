---
name: revisar
description: Fases 4 e 5 da metodologia Mutirão (testes e segurança). Roda build e testes, usa o agente verificador para conferir cada requisito da SPEC ou critério da mudança, faz /code-review, /security-review, busca segredos com gitleaks e, se houver interface, revisão visual. Os achados viram uma lista numerada em docs/revisoes/ e são corrigidos num ciclo de no máximo 3 rodadas. Use quando o desenvolvimento terminar, antes de merge ou entrega, ou quando o usuário pedir para testar, revisar, checar segurança ou corrigir os achados de uma revisão.
---

# Revisão: testes e segurança (fases 4–5)

Duas partes: **achar** (passos 1–5, sem corrigir nada no meio) e **corrigir** (ciclo de correção). O resultado fica em
arquivo, para sobreviver a `/clear` e à troca para o Antigravity.

## Relatório da revisão
Crie `docs/revisoes/AAAA-MM-DD-<nome-da-branch>.md` (ou continue o mais recente da mesma branch):

```markdown
# Revisão: <branch>
Status: em andamento <!-- em andamento | aprovada | escalada -->

## Rodada 1
| # | Achado | Onde | Gravidade | Origem | Situação |
|---|---|---|---|---|---|
| A1 | <problema concreto> | `arquivo:linha` | alta/média/baixa | testes/verificador/code-review/gemini/segurança/visual | aberto |
```

Cada achado é **concreto e verificável** (o que está errado, onde, como provar). "Melhorar o código" não é achado.
Estilo só entra se houver regra no AGENTS.md. Achado da segunda opinião só entra depois de você confirmar que é real.

## 1. Build e testes
Use o comando do projeto (veja README/PLANO). Exemplos: `dotnet test`, `npm test`, `pytest`, `flutter test`.
Teste quebrado não se apaga: vira achado (corrige-se o código ou, se o teste estava errado, explica-se por quê).

## 2. Critérios da SPEC
Chame o agente **`verificador`** com o caminho da SPEC (ou da mudança) e como rodar o app/testes. Ele devolve uma
tabela requisito → atendido / parcial / não atendido / não verificável, com evidência. Cada "não atendido" ou "parcial"
vira achado.

## 3. Revisão de código (com revisor de outro fornecedor)
Quem escreveu não deve ser o único a revisar. Veja no PLANO (ou na mudança) quem fez cada tarefa (`feito:`):
`claude` e `claude-agy` são o mesmo fornecedor; `gemini` é outro.
- **Revisão do Gemini (cota do Google):** peça ao `executor-agy` (modo `revisar`, trabalho feito por Claude) uma
  revisão de `git diff main...HEAD` procurando bugs, casos não tratados e requisitos da SPEC esquecidos — com foco nos
  arquivos das tarefas `claude` e `claude-agy`. Um modelo diferente pega erros diferentes. Sem cota, siga sem ela e
  anote no relatório.
- **Revisão do Claude:** rode `/code-review` sobre a branch. Se o Claude Code estiver com pouca cota e houver tarefas
  `gemini`, peça antes ao `executor-agy` (modo `revisar`, trabalho feito pelo Gemini) e use o `/code-review` só se
  sobrar dúvida.
- No Antigravity, `/code-review` e `/security-review` não existem: faça a revisão você mesmo com o mesmo foco,
  olhando principalmente o que **não** foi feito por você.

## 4. Segurança
1. `/security-review`.
2. Segredos: `gitleaks detect --source . --redact` (se não estiver instalado: `winget install Gitleaks.Gitleaks`).
   Também `gitleaks detect --log-opts="--all" --redact` antes do primeiro push público.
3. Confira o `.gitignore`: `.env`, certificados, `bin/`, `obj/`, `node_modules/`, `app/`, `out/` fora do Git.
4. Dependências: rode o auditor da stack (`dotnet list package --vulnerable`, `npm audit`, `pip-audit`, `flutter pub outdated`).

## 5. Revisão visual (só se houver interface)
1. Abra o app (web: navegador; desktop: rode e tire print) e compare com a "Direção visual" do PLANO.
2. Se a skill **Impeccable** estiver instalada, rode `/impeccable critique` e `/impeccable polish` nas telas principais.
3. Procure "cara de IA": gradiente roxo, tudo centralizado, cards idênticos, sombra/borda em tudo, emoji como ícone,
   textos genéricos ("Unlock your potential"). Também: contraste, tamanhos de toque/clique, estados vazio/erro/carregando.

## Ciclo de correção (no máximo 3 rodadas)
Sem achados de gravidade alta ou média → pule para "Resultado". Baixa gravidade: corrija se for barato, ou anote como
pendência aceita.

1. **Corrigir:** passe ao `executor-agy` (modo `corrigir`; Gemini para achados simples e mecânicos, Claude do
   Antigravity para os demais) ou ao `implementador` (achados de segurança, ou quando o agy responder `SEM COTA NO AGY` — siga a mesma regra do
   `/desenvolver`: descartar o que ficou pela metade e pausar o agy até a hora indicada) **só a lista
   de achados abertos** da rodada, com `arquivo:linha` e como provar. Regras para quem corrige:
   - corrigir exclusivamente os itens listados — nada de refatoração ou melhoria extra;
   - para cada item com lógica: teste que falha primeiro, depois a correção;
   - corrigir a causa uma vez no código compartilhado (procure todos os chamadores) em vez de remendar cada uso;
   - discordou de um item ou achou impossível? Não pule: explique na resposta.
2. **Conferir e commitar:** rode os testes, leia o diff, um commit por achado (`Corrige <achado>`).
3. **Reavaliar:** confira **só** os achados da rodada e o que a correção pode ter quebrado (rode os testes de novo,
   peça ao `verificador` só os requisitos afetados). Escreva no relatório uma seção `## Rodada N` com: resolvidos,
   não resolvidos e novos.
4. **Decidir:**
   - tudo resolvido → `Status: aprovada`;
   - ainda há achados e foram menos de 3 rodadas → volte ao passo 1 com a nova lista;
   - 3 rodadas e ainda há achados → **pare**, marque `Status: escalada` e mostre ao usuário o que sobrou e por quê.
     Não comece uma quarta rodada nem "zere a contagem" sem o OK dele.

## Resultado
Marque o checklist "Revisão" do `docs/PLANO.md` (ou as Notas da mudança) com o link do relatório. Resumo curto: o que
passou, o que foi corrigido, o que ficou pendente (e por quê).
Revisão aprovada → próximo passo `/entregar` (ou merge, na trilha funcionalidade).
