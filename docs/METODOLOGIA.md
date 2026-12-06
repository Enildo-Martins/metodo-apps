# Metodologia metodo-apps

Processo enxuto para criar apps com o Claude Code e agentes de IA. Junta o que funciona nas metodologias conhecidas
(Spec Kit, OpenSpec, Kiro, BMAD, Superpowers, Agent OS e o fluxo oficial do Claude Code) sem a burocracia delas.

**Ideia central:** tudo que importa fica em arquivo (`docs/`), cada fase termina com algo verificável, você aprova nas
paradas certas e cada tarefa roda no modelo mais barato que a faz bem.

---

## 1. Trilhas: escolha pelo tamanho da mudança

| Trilha | Quando | Caminho | Documentos |
|---|---|---|---|
| **Rápida** | Bug, ajuste de texto/estilo, mudança de até ~3 arquivos | Plan mode → corrigir → testar → commit | Nenhum |
| **Funcionalidade** | Projeto já existe e a mudança tem várias tarefas | `/mudanca` → branch → `/desenvolver` → `/revisar` → merge | `docs/mudancas/NNN-nome.md` |
| **Projeto novo** | App novo, ou fork que vai mudar bastante | Todas as fases abaixo | `docs/IDEIA.md`, `PESQUISA.md`, `SPEC.md`, `PLANO.md` |

Na dúvida, use `/processo`: ele olha o que existe em `docs/` e diz qual é a próxima fase.

---

## 2. Fases do projeto novo

| # | Fase | Skill | O que fica salvo | Parada (você aprova) |
|---|---|---|---|---|
| 0 | Ideia | `/ideia` | `docs/IDEIA.md` | Escopo do MVP e o que fica de fora |
| 0.5 | Reaproveitamento | `/reaproveitar` | `docs/PESQUISA.md` | Veredito: usar, fork, biblioteca ou do zero |
| 1 | Especificação | `/spec` | `docs/SPEC.md` | Nenhum `[?]` em aberto |
| 2 | Planejamento | `/plano` | `docs/PLANO.md` | Arquitetura, direção visual e lista de tarefas |
| 3 | Desenvolvimento | `/desenvolver` | Código, testes, commits | — |
| 4–5 | Testes e segurança | `/revisar` | Checklist no PLANO | Tudo verde, nada crítico pendente |
| 6–7 | Versão e entrega | `/entregar` | Tag, CHANGELOG, Release | Você autoriza o push/Release |

O esqueleto (pasta, Git, `.gitignore`, CI, licença, README) é criado por `/novo-projeto`, que depois chama `/ideia`.

### 0. Ideia
Perguntas curtas, uma de cada vez: problema, para quem, o que o app precisa fazer no mínimo (MVP), o que fica de fora,
plataforma, restrições. Sai um `IDEIA.md` de uma página.

### 0.5. Reaproveitamento (antes de escrever qualquer código)
O agente `pesquisador` procura projetos que já resolvem a ideia (GitHub, listas *awesome*, AlternativeTo, NuGet/npm/PyPI)
e compara 3 a 5 candidatos por **licença, atividade, linguagem, cobertura da ideia e qualidade**. Veredito:

| Veredito | Quando | O que muda depois |
|---|---|---|
| **Usar como está** | Já resolve; criar seria retrabalho | Fim: você só instala/configura |
| **Fork e melhorar** | Resolve boa parte, licença permite, código saudável | `gh repo fork`, `origin`/`upstream`; a spec descreve só as mudanças |
| **Usar como biblioteca** | O núcleo existe como pacote | Spec e plano em volta do pacote |
| **Criar do zero** | Nada bom, abandonado, licença impede ou stack errada | Os parecidos viram referência (e créditos) |

### 1. Especificação
Requisitos testáveis no formato **"Quando <situação>, o app deve <comportamento>"** (estilo EARS, como no Kiro), telas,
dados, regras e restrições. Toda dúvida vira `[?]` e é perguntada antes de seguir (como o *clarify* do Spec Kit).

### 2. Planejamento
Feito em plan mode, no Opus. Stack, arquitetura, decisões com o porquê, **direção visual** (cores, fontes,
espaçamentos, referências — para o app não ter cara de IA) e tarefas pequenas, cada uma com **como conferir**. O plano
é checado contra o `CLAUDE.md` (a "constituição").

### 3. Desenvolvimento
Branch `feat/...`. Uma tarefa por vez, feita pelo agente `implementador` (Sonnet), que devolve um resumo curto.
Teste escrito **antes** do código onde houver lógica de negócio; interface é conferida abrindo o app.
Commit pequeno em português ao fim de cada tarefa, e a tarefa é marcada no PLANO.

### 4–5. Testes e segurança (`/revisar`)
1. Testes automáticos e build.
2. Agente `verificador` confere cada critério da SPEC (ou da mudança) e aponta o que falta.
3. `/code-review` e `/security-review` (nativos do Claude Code).
4. gitleaks (segredos) e conferência do `.gitignore`.
5. Se tiver interface: revisão visual com print (Impeccable / frontend-design, ver `SKILLS-TERCEIROS.md`).

### 6–7. Versão e entrega (`/entregar`)
Merge na `main`, versão `vX.Y.Z` (SemVer), `CHANGELOG.md`, script de instalação, GitHub Release com o executável/pacote,
README com print e créditos, e a linha do projeto na tabela da pasta-mãe. Push e Release só com o seu OK.

---

## 3. Modelo certo para cada papel

O Claude Code não troca de modelo sozinho de forma confiável; por isso cada agente tem o modelo **fixo** e cada skill
diz quem faz o quê.

| Papel | Modelo | Exemplos |
|---|---|---|
| Mecânico | **Haiku** | Achar arquivos, ler logs, listar repositórios (`explorador`, Explore nativo) |
| Execução | **Sonnet** | Implementar tarefa, escrever testes, avaliar candidatos, verificar critérios |
| Julgamento | **Opus** | Spec, arquitetura, plano, segurança, bug difícil |

- Na conversa principal: modelo **`opusplan`** (Opus no plan mode, Sonnet na execução) ou troque com `/model` por fase.
- Não usamos a variável `CLAUDE_CODE_SUBAGENT_MODEL`: ela pode sobrepor o modelo definido em cada agente.

## 4. Economia de tokens sem perder qualidade
- `CLAUDE.md` curto; regras ocasionais moram nas skills (só carregam quando usadas).
- `/clear` entre fases: o estado está em `docs/`, não na conversa.
- Subagentes devolvem **conclusões**, não despejos de arquivo.
- Ler só o trecho necessário de arquivos grandes; usar busca antes de abrir.
- Documentação de bibliotecas via Context7 em vez de tentativa e erro.
- Medir com `ccusage` em vez de achar.

## 5. Regras que valem sempre
- Nada de segredo no Git nem no contexto: o hook `protege-segredos` bloqueia ler/editar `.env`, `.pfx`, `.p12`, chaves.
- Skills/plugins de terceiros: ler antes de instalar, fixar versão, preferir fontes oficiais ou muito usadas.
- Push, Release, repositório público e mensagens só com o OK do dono do projeto.
