<div align="center">

# Mutirão

**Claude Code e Gemini construindo o seu app juntos — da ideia ao Release.**
Uma metodologia em skills que gasta primeiro a cota do Google AI Pro que está parada e guarda a do Claude para o que importa.

[![Licença MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-green)](LICENSE)
[![Versão](https://img.shields.io/github/v/release/Enildo-Martins/mutirao?label=vers%C3%A3o)](https://github.com/Enildo-Martins/mutirao/releases)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757)](#como-instalar)
[![Antigravity](https://img.shields.io/badge/Antigravity-Gemini-4285f4)](#claude-e-gemini-em-mutir%C3%A3o)
[![PT-BR](https://img.shields.io/badge/idioma-pt--BR-009c3b)](README.md)

[English](README.en.md) · [Metodologia completa](docs/METODOLOGIA.md) · [Changelog](CHANGELOG.md)

</div>

> **Mutirão** é quando a vizinhança se junta para erguer uma casa num fim de semana, cada um fazendo o que sabe.
> Aqui a obra é o seu app e a vizinhança são agentes de IA: Claude Opus planeja, Gemini e Claude Sonnet constroem em
> paralelo, um revisa o trabalho do outro — e você aprova nas horas certas.

```mermaid
flowchart LR
    I[Ideia] --> R[Reaproveitar<br/>já existe pronto?]
    R --> S[Spec<br/>requisitos testáveis]
    S --> P[Plano<br/>tarefas + direção visual]
    P --> D[Desenvolver<br/>tarefas em paralelo]
    D --> V[Revisar<br/>testes · segurança · visual]
    V -- achados --> C[Corrigir<br/>até 3 rodadas]
    C --> V
    V -- aprovado --> E[Entregar<br/>versão + Release]
```

## Por que usar
- **Não começa do zero à toa.** Antes de codar, pesquisa no GitHub e diz se é melhor usar algo pronto, fazer fork,
  usar uma biblioteca ou criar.
- **Spec que dá para testar.** Requisitos no formato "Quando X, o app deve Y", conferidos em 6 critérios de qualidade
  antes de você aprovar.
- **Duas cotas trabalhando.** As tarefas vão para o Gemini e para o Claude que vêm no Google AI Pro; a cota do Claude Code
  fica para coordenar, revisar e as tarefas sensíveis.
- **Um agente revisa o outro.** O que o Gemini fez, o Claude revisa; o que o Claude fez, o Gemini revisa. Os achados
  viram uma lista e são corrigidos em no máximo 3 rodadas.
- **Mínimo, mas completo.** A menor solução que resolve tudo — sem abstração "para depois", sem cortar teste,
  validação nem segurança.
- **Nada se perde no `/clear`.** Todo o estado fica em `docs/` do projeto; dá para trocar de ferramenta (Claude Code ↔
  Antigravity) no meio do caminho.
- **Seguro por padrão.** Hook que impede os agentes de ler `.env`, certificados e chaves; push e Release só com o seu OK.
- **App sem "cara de IA".** Direção visual definida no plano e revisão visual no fim.

## Claude e Gemini em mutirão
| Trabalho | Quem faz | Cota usada |
|---|---|---|
| Spec e plano (julgamento) | Claude Opus (no Claude Code ou no Antigravity) | qualquer uma |
| Tarefa comum do plano | Claude Sonnet 5.5 via Antigravity (`executor-agy`) | Google AI Pro |
| Tarefa mecânica ou tela web `(G)` | Gemini via Antigravity (`executor-agy`) | Google AI Pro |
| Tarefa sensível `(C)`: arquitetura, segurança | Claude Sonnet do Claude Code (`implementador`) | Claude |
| Mapear código, escrever docs, pesquisar | Gemini (`executor-agy`) | Google AI Pro |
| Coordenar, ler diffs, decidir | Conversa principal do Claude Code | Claude |

Acabou uma cota? O `executor-agy` troca de grupo sozinho (Gemini ↔ Claude do Antigravity) e, sem nada no Google, a
tarefa volta para o Claude Code. Sem o Antigravity instalado, tudo funciona só com o Claude Code.

## Como instalar

**Como plugin do Claude Code (qualquer sistema):**
```
/plugin marketplace add Enildo-Martins/mutirao
/plugin install mutirao@mutirao
```
No modo plugin os comandos têm prefixo: `/mutirao:ideia`, `/mutirao:plano`...

**Windows, Claude Code + Antigravity (sem CLI):**
```powershell
git clone https://github.com/Enildo-Martins/mutirao.git
cd mutirao
.\scripts\Instalar.ps1
```
Copia as skills e agentes para `~\.claude` e, se existir, para o Antigravity (`~\.gemini\config`). Para atualizar,
rode de novo após `git pull`; para desinstalar, `-Remover`; só Claude Code, `-SemAntigravity`. Suas regras pessoais
(por padrão o `AGENTS.md` da pasta acima do repositório) vão junto para o Antigravity.

**Opcional, para usar a cota do Google:** Antigravity com o plano Google AI Pro e a CLI
`agy` no `PATH` (`agy usage` mostra a cota). Veja também as [skills de terceiros recomendadas](docs/SKILLS-TERCEIROS.md).

**Opcional, para o agente ler menos saída de terminal:** [RTK](docs/RTK.md), que resume `git status`, build e testes
no Claude Code e no Antigravity. O guia traz a configuração que o Mutirão exige (diff sempre inteiro).

## Como usar
Abra o Claude Code numa pasta vazia e digite `/novo-projeto`. Daí em diante, `/processo` sempre diz o próximo passo.

| Comando | Quando |
|---|---|
| `/processo` | "Onde parei? Qual o próximo passo?" |
| `/novo-projeto` | Começar um app do zero (pasta, Git, CI, docs) e seguir para `/ideia` |
| `/ideia` | Transformar a ideia em escopo de MVP, com perguntas curtas |
| `/reaproveitar` | Ver se já existe algo pronto antes de codar |
| `/spec` | Escrever requisitos testáveis |
| `/plano` | Stack, arquitetura, direção visual e tarefas |
| `/mudanca` | Funcionalidade nova num projeto que já existe |
| `/desenvolver` | Executar as tarefas (em paralelo quando dá) |
| `/revisar` | Testes, critérios, revisão cruzada, segurança, visual e ciclo de correção |
| `/entregar` | Versão, CHANGELOG, README, GitHub Release |

Bug pequeno não precisa de nada disso: plan mode → corrigir → testar → commit.

**Três trilhas pelo tamanho:** bug (direto), funcionalidade (`/mudanca`) e projeto novo (todas as fases).
Você aprova o escopo, o veredito de reaproveitamento, a spec, o plano e o push/Release — o resto anda sozinho.

## Estrutura do projeto
| Pasta/arquivo | O que tem |
|---|---|
| `.claude-plugin/` | Manifesto do plugin e do marketplace |
| `skills/<fase>/SKILL.md` | Uma skill por fase, com o modelo de documento ao lado (`IDEIA.md`, `SPEC.md`, `PLANO.md`...) |
| `skills/novo-projeto/modelos/` | `comum/` (README, AGENTS.md + CLAUDE.md, CHANGELOG, licença, workflow de segurança) e `stacks/` (.NET, web, Python, Flutter) |
| `agents/` | `explorador` (Haiku), `pesquisador`, `implementador`, `verificador` (Sonnet) e `executor-agy` (ponte para o Antigravity) |
| `hooks/` | Hook `protege-segredos` (Claude Code e Antigravity) |
| `regras/AGENTS.md` | Regras da metodologia para qualquer agente (instaladas no Antigravity) |
| `scripts/Instalar.ps1` | Instalação no Windows sem CLI |
| `docs/` | Metodologia completa e skills de terceiros recomendadas |

## Contribuindo
Ideias, relatos de uso e pull requests são bem-vindos. Abra uma issue contando o que funcionou e o que travou no seu
fluxo — principalmente com outras stacks e outros agentes.

## Créditos
Nenhum código foi copiado; as ideias abaixo inspiraram o processo.

| Projeto | Autor | Para que serviu | Licença |
|---|---|---|---|
| [Spec Kit](https://github.com/github/spec-kit) | GitHub | Constituição e passo de esclarecer dúvidas antes de planejar | MIT |
| [OpenSpec](https://github.com/Fission-AI/OpenSpec) | Fission AI | Mudanças em arquivos próprios que atualizam a spec ao terminar | MIT |
| [Kiro specs](https://kiro.dev/docs/specs/) | AWS | Requisitos no formato EARS e o modo rápido | — |
| [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD) | BMad Code | Trilhas por tamanho de projeto | ver repositório |
| [Superpowers](https://github.com/obra/superpowers) | Jesse Vincent | Brainstorming por perguntas e tarefas pequenas por subagente | MIT |
| [orcaADE-superpowers-skills](https://github.com/vnmartinez/orcaADE-superpowers-skills) | vnmartinez | Ciclo de correção com limite de 3 rodadas, revisor de outro fornecedor, 6 critérios SWEBOK para requisitos e merge com testes antes | MIT |
| [ponytail](https://github.com/DietrichGebert/ponytail) | Dietrich Gebert | Regra do "mínimo, mas completo" e as seções "Deixado de fora" / "Risco conhecido" | ver repositório |
| [vibe-coding-toolkit](https://github.com/soumatheusgomes/vibe-coding-toolkit) | Matheus Gomes | Indicação do RTK e cuidados com saída resumida | MIT |
| [RTK](https://github.com/rtk-ai/rtk) | rtk-ai | Ferramenta opcional recomendada para resumir a saída de comandos (não incluída no repositório) | Apache-2.0 (edição oss) |
| [Agent OS](https://github.com/buildermethods/agent-os) | Builder Methods | Usar o plan mode nativo e guardar padrões em skills | MIT |
| [Boas práticas do Claude Code](https://code.claude.com/docs/en/best-practices) | Anthropic | Fluxo explorar → planejar → codar → commitar | — |

## Licença
[MIT](LICENSE)
