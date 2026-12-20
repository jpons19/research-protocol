# research-protocol

Single source for the working protocol of the jpons19 research repositories.

- `global/AGENTS.md` — rules for every project (Claude Code, Codex, Copilot, humans).
- `skills/` — on-demand procedures: `scientific-writing`, `source-audit`, `numerical-experiment`.
- `projects/<repo>/AGENTS.md` — drafts of each project's own rules (the live copy is in the repo).
- `chat-instructions.md` — short version to paste into claude.ai Settings → Your Claude.
- `install.sh` — once per computer: links the global file and skills into `~/.codex`, `~/.claude`, `~/.agents`.
- `sync.sh` — after changing rules or skills: copies them into repositories, so cloud sessions see them.

## Where the rules reach

| Where you work | Global rules | Project rules | Skills |
|---|---|---|---|
| Claude Code / Codex on your Mac | via `install.sh` links (and the repo copy) | repo `AGENTS.md` | links + repo copy |
| Claude Code in the browser or phone (cloud) | repo copy from `sync.sh` | repo `AGENTS.md` | repo copy |
| Ordinary claude.ai chat | `chat-instructions.md` in Settings | not read | not read |

## Changing a rule

1. Edit here, commit, push.
2. `./sync.sh ~/urca-research ~/PINNs ...` then commit `CLAUDE.md` and `.claude/` in each repo.
