---
name: novo-projeto
description: Cria um projeto novo no padrão metodo-apps — pasta, git init na main, .gitignore e CI da stack (.NET desktop, Web, Python ou Mobile/Flutter), Dependabot, varredura de segredos, licença MIT, README, CHANGELOG, AGENTS.md/CLAUDE.md e docs/ — e segue para /ideia. Use quando o usuário quiser começar um app, site, ferramenta ou projeto novo do zero.
---

# Novo projeto

Os modelos estão na pasta `modelos/` desta skill: `comum/` vale para todos, `stacks/<stack>/` muda por tecnologia.

## 1. Perguntar (uma vez, com opções)
- Nome do projeto (pasta e repositório em `kebab-case` ou `PascalCase`, como o usuário preferir).
- Stack: **dotnet** (desktop Windows), **web**, **python** ou **mobile** (Flutter). Se ainda não souber, use `comum/`
  agora e aplique a stack depois do `/plano`.
- Onde criar: padrão é a pasta de projetos do usuário definida no AGENTS.md/CLAUDE.md (ex.: `C:\Users\<user>\Claude\<Nome>`).

Se a ideia talvez já exista pronta, avise que `/reaproveitar` vem logo depois de `/ideia` e pode trocar o caminho por um
fork. Nesse caso, ainda dá para criar só a pasta e os docs agora.

## 2. Criar
1. Pasta do projeto, com `docs/`, `docs/mudancas/`, `scripts/` e `src/`.
2. Copiar de `modelos/comum/`:
   - `AGENTS.md` (regras do projeto, lidas pelo Claude Code e pelo Antigravity), `CLAUDE.md` (só importa o AGENTS.md),
     `README.md`, `CHANGELOG.md` → raiz (troque `<nome>`, `<descrição>`, `<stack>`, a data e o ano).
   - `LICENSE-MIT.txt` → `LICENSE` (ano atual e nome do autor do Git: `git config user.name`).
   - `seguranca.yml` → `.github/workflows/seguranca.yml`.
3. Copiar de `modelos/stacks/<stack>/`:
   - `gitignore.txt` → `.gitignore`
   - `ci.yml` → `.github/workflows/ci.yml`
   - `dependabot.yml` → `.github/dependabot.yml`
   - `Instalar.ps1` → `scripts/Instalar.ps1` (se existir na stack; salvar em **UTF-8 com BOM**).
4. `git init -b main`, `git add -A`, `git commit -m "Cria estrutura inicial do projeto"`.
   Não crie o repositório no GitHub ainda; isso acontece no `/entregar` (ou antes, se o usuário pedir).

## 3. Seguir
Diga em 2 linhas o que foi criado e continue direto com a skill `/ideia`.
