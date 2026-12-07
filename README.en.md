<div align="center">

# Mutirão

**Claude Code and Gemini building your app together — from idea to release.**
A skills-based methodology that spends your idle Google AI Pro quota first and saves your Claude quota for what matters.

[![MIT License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Version](https://img.shields.io/github/v/release/Enildo-Martins/mutirao?label=version)](https://github.com/Enildo-Martins/mutirao/releases)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757)](#install)
[![Antigravity](https://img.shields.io/badge/Antigravity-Gemini-4285f4)](#claude-and-gemini-working-together)

[Português](README.md) · [Full methodology (pt-BR)](docs/METODOLOGIA.md) · [Changelog](CHANGELOG.md)

</div>

> A **mutirão** (moo-chee-RAWN) is a Brazilian tradition: neighbors get together to build a house over a weekend,
> each doing what they do best. Here the house is your app and the neighbors are AI agents: Claude Opus plans,
> Gemini and Claude Sonnet build in parallel, each one reviews the other's work — and you approve at the right moments.

> **Language note:** the skills, templates and generated documents are in Brazilian Portuguese. They work with any
> language you talk to the agent in, but the files it writes will follow the Portuguese templates.

```mermaid
flowchart LR
    I[Idea] --> R[Reuse<br/>does it already exist?]
    R --> S[Spec<br/>testable requirements]
    S --> P[Plan<br/>tasks + visual direction]
    P --> D[Develop<br/>parallel tasks]
    D --> V[Review<br/>tests · security · visual]
    V -- findings --> C[Fix<br/>up to 3 rounds]
    C --> V
    V -- approved --> E[Ship<br/>version + release]
```

## Why use it
- **Doesn't reinvent the wheel.** Before any code, it searches GitHub and tells you whether to use something that
  exists, fork it, use a library or build from scratch.
- **Specs you can test.** Requirements written as "When X, the app must Y", checked against 6 quality criteria
  (SWEBOK) before you approve them.
- **Two quotas at work.** Tasks go to Gemini and to the Claude models bundled with Google AI Pro (via Antigravity);
  your Claude Code quota is kept for coordination, review and sensitive tasks.
- **Agents review each other.** Claude reviews what Gemini wrote and vice versa. Findings become a numbered list,
  fixed in at most 3 rounds before escalating to you.
- **Smallest complete solution.** No "just in case" abstractions — and never cutting tests, validation or security.
- **Survives `/clear`.** All state lives in the project's `docs/` folder; you can switch tools (Claude Code ↔
  Antigravity) mid-project.
- **Safe by default.** A hook stops agents from reading `.env`, certificates and keys; push and release only with your OK.
- **No "AI look".** Visual direction is set in the plan and checked at the end.

## Claude and Gemini working together
| Work | Who does it | Quota |
|---|---|---|
| Spec and plan (judgment) | Claude Opus (in Claude Code or Antigravity) | either |
| Regular plan task | Claude Sonnet 5.5 via Antigravity (`executor-agy`) | Google AI Pro |
| Mechanical or web UI task `(G)` | Gemini via Antigravity (`executor-agy`) | Google AI Pro |
| Sensitive task `(C)`: architecture, security | Claude Code's Sonnet (`implementador`) | Claude |
| Map code, write docs, research | Gemini (`executor-agy`) | Google AI Pro |
| Coordinate, read diffs, decide | Main Claude Code conversation | Claude |

Out of quota? `executor-agy` switches between Gemini and Antigravity's Claude on its own and, with nothing left on
Google, the task goes back to Claude Code. Without Antigravity, everything still works on Claude Code alone.

## Install

**As a Claude Code plugin (any OS):**
```
/plugin marketplace add Enildo-Martins/mutirao
/plugin install mutirao@mutirao
```
Commands get a prefix in plugin mode: `/mutirao:ideia`, `/mutirao:plano`...

**Windows, Claude Code + Antigravity (no CLI needed):**
```powershell
git clone https://github.com/Enildo-Martins/mutirao.git
cd mutirao
.\scripts\Instalar.ps1
```
Copies skills and agents to `~\.claude` and, if present, to Antigravity (`~\.gemini\config`). Run again after
`git pull` to update; `-Remover` uninstalls; `-SemAntigravity` installs for Claude Code only.

**Optional, to use the Google quota:** Antigravity with a Google AI Pro plan and the `agy` CLI on your `PATH`
(`agy usage` shows the quota).

**Optional, to cut terminal output:** [RTK](docs/RTK.md) (guide in Portuguese) condenses `git status`, builds and
tests in Claude Code and Antigravity; Mutirão requires excluding `git diff`/`git show` from rewriting.

## Usage
Open Claude Code in an empty folder and type `/novo-projeto`. From then on, `/processo` always tells you the next step.

| Command | When |
|---|---|
| `/processo` | "Where was I? What's next?" |
| `/novo-projeto` | Start an app from scratch (folder, Git, CI, docs), then `/ideia` |
| `/ideia` | Turn an idea into an MVP scope with short questions |
| `/reaproveitar` | Check whether something ready-made exists |
| `/spec` | Write testable requirements |
| `/plano` | Stack, architecture, visual direction and tasks |
| `/mudanca` | New feature in an existing project |
| `/desenvolver` | Run the tasks (in parallel when possible) |
| `/revisar` | Tests, criteria, cross review, security, visual and fix loop |
| `/entregar` | Version, CHANGELOG, README, GitHub Release |

Small bug? Skip all of this: plan mode → fix → test → commit.

## Credits
Ideas (no code copied) from [Spec Kit](https://github.com/github/spec-kit), [OpenSpec](https://github.com/Fission-AI/OpenSpec),
[Kiro specs](https://kiro.dev/docs/specs/), [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD),
[Superpowers](https://github.com/obra/superpowers), [orcaADE-superpowers-skills](https://github.com/vnmartinez/orcaADE-superpowers-skills),
[ponytail](https://github.com/DietrichGebert/ponytail), [vibe-coding-toolkit](https://github.com/soumatheusgomes/vibe-coding-toolkit), [Agent OS](https://github.com/buildermethods/agent-os) and
[Claude Code best practices](https://code.claude.com/docs/en/best-practices). Details in the [Portuguese README](README.md#créditos).

## License
[MIT](LICENSE)
