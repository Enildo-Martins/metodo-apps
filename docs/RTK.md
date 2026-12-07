# RTK no Mutirão (opcional)

O [RTK — Rust Token Killer](https://github.com/rtk-ai/rtk) intercepta os comandos que o agente roda (`git status`,
`git log`, build, testes) e entrega uma saída resumida. O agente lê menos texto de terminal; o raciocínio do modelo
não muda. Funciona no Claude Code e no Antigravity (inclusive no `agy -p` usado pelo `executor-agy`).

## Instalar (Windows)
Recomendamos a edição **oss** (só Apache-2.0): tem a reescrita de comandos e todos os filtros. A edição padrão
(`winget install rtk-ai.rtk`) inclui também um motor em licença BUSL-1.1, que o Mutirão não usa.

1. Baixe `rtk-oss-x86_64-pc-windows-msvc.zip` e `checksums.txt` do [Release mais recente](https://github.com/rtk-ai/rtk/releases)
   e confira o SHA-256 (`Get-FileHash .\rtk-oss-x86_64-pc-windows-msvc.zip`).
2. Extraia o `rtk.exe` para `%USERPROFILE%\.local\bin` e ponha essa pasta no `PATH` do usuário.
3. Integre só o hook (sem `RTK.md` no `CLAUDE.md` global, que seria lido em toda sessão):
   ```powershell
   rtk init -g --hook-only --auto-patch
   rtk init -g --agent antigravity
   ```
4. **Configuração obrigatória para o Mutirão** — a revisão precisa do diff inteiro, e o `rtk git diff` corta linhas
   alteradas. Crie a configuração e exclua `git diff` e `git show` da reescrita:
   ```powershell
   rtk config --create
   notepad "$env:APPDATA\rtk\config.toml"
   ```
   Na seção `[hooks]`: `exclude_commands = ["git diff", "git show"]`. Confira: `rtk rewrite -- "git diff"` não deve
   imprimir nada, e `rtk rewrite -- "git status"` deve imprimir `rtk git status`.
5. Abra sessões novas do Claude Code e do Antigravity. `rtk gain` mostra quanto foi economizado.

Telemetria vem desligada (`[telemetry] enabled = false` no `config.toml`).

## Regras que o Mutirão segue com o RTK
- **Resumo não é prova.** Quando a decisão depende da saída completa (teste falhando, aviso, uma linha que "não
  existe"), rode `rtk proxy <comando>`.
- **`git diff`/`git show` sempre inteiros** (exclusão acima).
- **`executor-agy`:** o plugin do RTK no Antigravity reescreve o comando **antes** da checagem de permissão, então
  cada comando liberado vai nas duas formas: `command(npm test)` e `command(rtk npm test)`.
- O hook do RTK cobre só o terminal. Quem impede o agente de ler `.env` e chaves continua sendo o `protege-segredos`
  (ferramentas de arquivo).

## Desinstalar
```powershell
rtk init -g --uninstall
rtk init -g --agent antigravity --uninstall
```
e apague `%USERPROFILE%\.local\bin\rtk.exe`.
