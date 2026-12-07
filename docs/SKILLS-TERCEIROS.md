# Skills, plugins e ferramentas de terceiros recomendados

Escolhidos na pesquisa de dezembro/2026. **Antes de instalar qualquer um:** abra o repositório, leia o `SKILL.md` /
manifesto, confira a licença e prefira a versão oficial (não forks). Skill executa instruções no seu PC.

Os comandos com `npx` precisam do Node.js (`winget install OpenJS.NodeJS.LTS`).

## Usar

| Nome | Para quê | Fase | Licença | Como instalar |
|---|---|---|---|---|
| [frontend-design](https://github.com/anthropics/skills) (Anthropic) | Obriga a escolher uma direção visual antes de escrever interface | Plano / Desenvolvimento | ver repo | `npx skills add https://github.com/anthropics/skills --skill frontend-design` |
| [Impeccable](https://github.com/pbakaus/impeccable) (Paul Bakaus) | Revisa e dá acabamento: `/impeccable critique`, `audit`, `polish` — regras contra padrões típicos de IA | Revisar | Apache-2.0 | `/plugin marketplace add pbakaus/impeccable` e depois `/plugin install impeccable` |
| [Context7](https://context7.com) | Documentação atualizada de bibliotecas, menos API inventada | Desenvolvimento | ver site | Adicionar o servidor MCP `https://mcp.context7.com/mcp` nas configurações de conectores |
| [ccusage](https://github.com/ccusage/ccusage) | Mostra onde os tokens foram gastos | Sempre | MIT | `npx ccusage@latest` |
| [RTK](https://github.com/rtk-ai/rtk) (edição oss) | Resume a saída de `git`, build e testes antes de o agente ler (Claude Code e Antigravity) | Desenvolvimento / Revisão | Apache-2.0 | Ver [RTK.md](RTK.md) — exige excluir `git diff`/`git show` da reescrita |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Acha segredos no código e no histórico do Git | Revisar | MIT | `winget install Gitleaks.Gitleaks` |

## Talvez (testar antes de adotar)

| Nome | Por que "talvez" |
|---|---|
| [context-mode](https://github.com/mksglu/context-mode) | Corta saídas enormes de ferramentas (até 98% segundo o autor), mas licença ELv2 e sem medição de impacto na qualidade |
| [avoid-ai-design](https://github.com/funboy322/avoid-ai-design) | Scanner de padrões visuais "de IA"; útil como checagem final de sites |
| [Superpowers](https://github.com/obra/superpowers) | Fluxo completo e rígido (TDD em tudo). As ideias boas já estão neste plugin |

## Não usar (e por quê)

| Nome | Motivo |
|---|---|
| caveman | Economia real de 15–25% deixando as respostas telegráficas — perde clareza |
| UI UX Pro Max junto com Impeccable | Os guias recomendam um só "motor de estilo"; em teste, mudou a cor e não o layout |
| Roteadores/proxies de modelo de terceiros | Mandam suas requisições para outros servidores |
| wshobson/agents inteiro | Grande demais; serve de referência, não de instalação |
