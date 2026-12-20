#!/bin/sh
# Links the shared protocol and skills into Claude Code and Codex.
# Run from the folder that holds this script (e.g. ~/research-protocol). Existing files are backed up, never deleted.
set -eu
KIT="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

backup() { [ -e "$1" ] || [ -L "$1" ] && mv "$1" "$1.bak-$STAMP" && echo "backed up $1"; return 0; }

mkdir -p "$HOME/.codex" "$HOME/.claude/skills" "$HOME/.agents/skills"

# Codex: global AGENTS.md is a symlink to the shared file
backup "$HOME/.codex/AGENTS.md"
ln -s "$KIT/global/AGENTS.md" "$HOME/.codex/AGENTS.md"

# Claude Code: global CLAUDE.md imports the shared file
backup "$HOME/.claude/CLAUDE.md"
printf '@%s\n' "$KIT/global/AGENTS.md" > "$HOME/.claude/CLAUDE.md"

# Skills for both tools
for s in "$KIT"/skills/*/; do
  name="$(basename "$s")"
  for dest in "$HOME/.claude/skills/$name" "$HOME/.agents/skills/$name"; do
    backup "$dest"; ln -s "${s%/}" "$dest"
  done
done
echo "Done. Per repository: copy projects/<repo>/AGENTS.md and add CLAUDE.md containing '@AGENTS.md'."
