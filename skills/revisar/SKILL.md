---
name: revisar
description: Fases 4 e 5 da metodologia metodo-apps (testes e segurança). Roda build e testes, usa o agente verificador para conferir cada requisito da SPEC ou critério da mudança, faz /code-review, /security-review, busca segredos com gitleaks e, se houver interface, revisão visual. Use quando o desenvolvimento terminar, antes de merge ou entrega, ou quando o usuário pedir para testar, revisar ou checar segurança.
---

# Revisão: testes e segurança (fases 4–5)

Rode na ordem; corrija o que for importante antes de passar para o próximo item. Registre o resultado no checklist
"Revisão" do `docs/PLANO.md` (ou nas Notas da mudança).

## 1. Build e testes
Use o comando do projeto (veja README/PLANO). Exemplos: `dotnet test`, `npm test`, `pytest`, `flutter test`.
Tudo precisa passar. Teste quebrado não se apaga: corrige-se o código ou, se o teste estava errado, explique por quê.

## 2. Critérios da SPEC
Chame o agente **`verificador`** com o caminho da SPEC (ou da mudança) e como rodar o app/testes. Ele devolve uma
tabela requisito → atendido / não atendido / não verificável, com evidência. Corrija os "não atendidos".

## 3. Revisão de código
Rode `/code-review` sobre a branch. Corrija os achados importantes; ignore estilo se não houver regra no AGENTS.md.

**Segunda opinião (Gemini):** se o agente `executor-gemini` existir, peça a ele (modo `revisar`) uma revisão de
`git diff main...HEAD` procurando bugs, casos não tratados e requisitos da SPEC esquecidos. Um modelo diferente pega
erros diferentes. Confira cada achado antes de corrigir — descarte os que não se confirmam.
No Antigravity, `/code-review` e `/security-review` não existem: faça a revisão você mesmo com o mesmo foco.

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

## Resultado
Resumo curto: o que passou, o que foi corrigido, o que ficou pendente (e por quê). Marque o checklist.
Tudo verde → próximo passo `/entregar` (ou merge, na trilha funcionalidade).
