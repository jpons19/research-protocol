# research-protocol

Single source for the working protocol of the jpons19 research repositories.

- `global/AGENTS.md` — rules for every project (Claude Code, Codex, Copilot, humans).
- `skills/` — on-demand procedures: `scientific-writing`, `source-audit`, `numerical-experiment`.
- `projects/<repo>/AGENTS.md` — drafts of each project's own rules (the live copy is in the repo).
- `chat-instructions.md` — short version to paste into claude.ai Settings → Your Claude.
- `install.sh` — once per computer: links the global file and skills into `~/.codex`, `~/.claude`, `~/.agents`.
- `sync.sh` — after changing rules or skills: copies them into repositories, so cloud sessions see them.
- `templates/github-actions-tests.yml` — manual-only test workflow example (adapt dependencies and test command per repository).

## Where the rules reach

| Where you work | Global rules | Project rules | Skills |
|---|---|---|---|
| Claude Code / Codex on your Mac | via `install.sh` links (and the repo copy) | repo `AGENTS.md` | links + repo copy |
| Claude Code in the browser or phone (cloud) | repo copy from `sync.sh` | repo `AGENTS.md` | repo copy |
| Ordinary claude.ai chat | `chat-instructions.md` in Settings | not read | not read |

## Changing a rule

1. Edit here, commit, push.
2. `./sync.sh ~/urca-research ~/PINNs ...` then commit `CLAUDE.md` and `.claude/` in each repo.

## GitHub Actions (G3.9)

Every GitHub test battery and rerun needs explicit owner approval, requested only for essential correctness checks. Repositories without CI need no workflow. Where CI is useful, copy/adapt the template to `.github/workflows/tests.yml`; never enable automatic push, pull-request or scheduled test triggers. Existing branches may have their own legacy workflow and must be checked before pushing. Use `[skip ci]` during migration. `sync.sh` copies protocol/skills, not workflows: review and migrate each existing repository deliberately. Training and parameter sweeps are separate from CI.
