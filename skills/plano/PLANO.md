# Plano: <nome do app>

Status: rascunho <!-- rascunho | aprovado -->
Data: <AAAA-MM-DD>

## Stack
| Parte | Escolha | Por quê |
|---|---|---|
| Linguagem/framework | <...> | <...> |
| Testes | <xUnit / Vitest / pytest / flutter_test> | <...> |
| Empacotamento | <script, instalador, Release, Pages, APK> | <...> |

## Arquitetura
<Pastas/camadas e fluxo de dados em poucas linhas. Um diagrama simples se ajudar.>

## Decisões
| Decisão | Alternativa descartada | Motivo |
|---|---|---|

## Direção visual
- Referências: <apps/sites que servem de inspiração>
- Paleta: <cores com hex e papel de cada uma>
- Tipografia: <fontes e tamanhos>
- Espaçamento e forma: <grade, raio de borda, densidade>
- Tom: <sóbrio, divertido, técnico...>
- Evitar: <padrões genéricos de IA que não queremos>

## Tarefas
<!-- (T) = teste antes do código. Executor: sem marca = Claude do Antigravity, (G) = Gemini, (C) = Claude Code.
     Cada tarefa diz como conferir.
     Ao concluir: marque [x] e acrescente "feito: gemini|claude-agy|claude, N tentativa(s)". -->
- [ ] **T1** — Esqueleto que compila e abre. *Conferir:* <comando> roda sem erro. (R—)
- [ ] **T2** (T) — <...>. *Conferir:* <teste>. (R1)

## Deixado de fora
<O que a SPEC não justifica fazer agora, em uma linha.>

## Risco conhecido
<O que pode dar errado e como perceber, em uma linha.>

## Revisão (preenchido por /revisar)
- Relatório: <docs/revisoes/AAAA-MM-DD-branch.md>
- [ ] Build e testes automáticos
- [ ] Critérios da SPEC conferidos pelo verificador
- [ ] /code-review sem pendência importante
- [ ] /security-review e gitleaks sem pendência
- [ ] Revisão visual (se houver interface)
