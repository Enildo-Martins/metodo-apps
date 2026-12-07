# metodo-apps

Metodologia enxuta para criar apps com o **Claude Code** e agentes de IA — da ideia à entrega — empacotada como plugin:
skills para cada fase, agentes com modelo fixo (para não gastar Opus em tarefa de Haiku), modelos de documentos e de
projeto, e um hook que protege segredos.

```
Ideia → Reaproveitamento → Spec → Plano → Desenvolvimento → Revisão (testes, segurança, visual) → Entrega
```

## O que faz
- **Três trilhas** pelo tamanho da mudança: rápida (bug), funcionalidade (projeto existente) e projeto novo.
- **Reaproveitamento antes de codar:** pesquisa no GitHub e diz se é melhor usar algo pronto, fazer fork, usar uma
  biblioteca ou criar do zero.
- **Spec testável** ("Quando X, o app deve Y") e **plano** com direção visual e tarefas pequenas, cada uma com como conferir.
- **Agentes com o modelo certo:** `explorador` (Haiku), `pesquisador`, `implementador` e `verificador` (Sonnet); Opus só
  para spec, plano e problemas difíceis.
- **Revisão completa:** testes, conferência requisito a requisito, `/code-review`, `/security-review`, gitleaks e revisão
  visual contra "cara de IA".
- **Entrega:** SemVer, CHANGELOG, README com créditos, script de instalação e GitHub Release.
- **Modelos de projeto** para .NET desktop, Web (Node), Python e Mobile (Flutter): `.gitignore`, CI, Dependabot e busca
  de segredos no GitHub Actions.
- **Hook `protege-segredos`:** impede o Claude e o Antigravity de ler ou editar `.env`, certificados e chaves.
- **Funciona também no Antigravity (Gemini):** as mesmas skills e regras (`AGENTS.md`) valem lá, e o agente
  `executor-gemini` deixa o Claude Code delegar tarefas ao Gemini pela CLI `agy`, gastando a cota do Google AI Pro.

A metodologia completa está em [docs/METODOLOGIA.md](docs/METODOLOGIA.md).

## Como instalar

**Opção 1 — Windows, sem CLI (copia para `~\.claude` e, se existir, para o Antigravity em `~\.gemini\config`):**
```powershell
git clone https://github.com/Enildo-Martins/metodo-apps.git
cd metodo-apps
.\scripts\Instalar.ps1
```
Para atualizar, rode de novo após `git pull`. Para desinstalar: `.\scripts\Instalar.ps1 -Remover`.
Suas regras pessoais (por padrão o `AGENTS.md` da pasta acima do repositório) são copiadas para o Antigravity junto
com as da metodologia; rode o script de novo sempre que editá-las. Só Claude Code: `-SemAntigravity`.

**Opção 2 — como plugin (Claude Code no terminal):**
```
/plugin marketplace add Enildo-Martins/metodo-apps
/plugin install metodo-apps@metodo-apps
```
No modo plugin os comandos ficam com prefixo: `/metodo-apps:ideia`, `/metodo-apps:plano`...

Depois, veja as [skills de terceiros recomendadas](docs/SKILLS-TERCEIROS.md) (frontend-design, Impeccable, Context7...).

## Como usar
| Comando | Quando |
|---|---|
| `/processo` | "Onde parei? Qual o próximo passo?" |
| `/novo-projeto` | Começar um app do zero (cria pasta, Git, CI, docs e chama `/ideia`) |
| `/ideia` | Transformar a ideia em escopo de MVP |
| `/reaproveitar` | Ver se já existe algo pronto antes de codar |
| `/spec` | Escrever requisitos testáveis |
| `/plano` | Stack, arquitetura, direção visual e tarefas |
| `/mudanca` | Funcionalidade nova num projeto que já existe |
| `/desenvolver` | Executar as tarefas uma a uma |
| `/revisar` | Testes, critérios, revisão de código, segurança e visual |
| `/entregar` | Versão, CHANGELOG, README, Release |

Bug pequeno não precisa de nada disso: plan mode → corrigir → testar → commit.

## Estrutura do projeto
| Pasta/arquivo | O que tem |
|---|---|
| `.claude-plugin/` | Manifesto do plugin e do marketplace |
| `skills/<fase>/SKILL.md` | Uma skill por fase, com o modelo de documento ao lado (`IDEIA.md`, `SPEC.md`...) |
| `skills/novo-projeto/modelos/` | `comum/` (README, AGENTS.md + CLAUDE.md, CHANGELOG, licença, workflow de segurança) e `stacks/` (dotnet, web, python, mobile) |
| `agents/` | Agentes com modelo fixo, incluindo o `executor-gemini` |
| `hooks/` | Hook `protege-segredos` (Claude Code e Antigravity) |
| `regras/AGENTS.md` | Regras da metodologia para qualquer agente (instaladas no Antigravity) |
| `scripts/Instalar.ps1` | Instalação no Windows sem CLI |
| `docs/` | Metodologia e skills de terceiros recomendadas |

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
| [Agent OS](https://github.com/buildermethods/agent-os) | Builder Methods | Usar o plan mode nativo e guardar padrões em skills | MIT |
| [Boas práticas do Claude Code](https://code.claude.com/docs/en/best-practices) | Anthropic | Fluxo explorar → planejar → codar → commitar | — |

## Licença
[MIT](LICENSE)
