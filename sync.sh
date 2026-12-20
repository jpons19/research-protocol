#!/bin/sh
# Copy the shared protocol and skills into one or more repositories, so that
# cloud sessions (claude.ai/code, phone, Codex cloud) see them too.
# Usage: ./sync.sh ~/urca-research ~/PINNs ...   then review and commit in each repo.
# The copies are generated: edit them here in research-protocol, never in the repos.
set -eu
KIT="$(cd "$(dirname "$0")" && pwd)"
VERSION="$(git -C "$KIT" rev-parse --short HEAD 2>/dev/null || echo unversioned)"
[ $# -ge 1 ] || { echo "usage: $0 REPO_DIR [REPO_DIR ...]"; exit 1; }

for repo in "$@"; do
  [ -d "$repo/.git" ] || { echo "skip $repo: not a git repository"; continue; }
  dest="$repo/.claude"
  mkdir -p "$dest/protocol" "$dest/skills"
  {
    echo "<!-- Generated from jpons19/research-protocol @ $VERSION by sync.sh. Do not edit here. -->"
    echo
    cat "$KIT/global/AGENTS.md"
  } > "$dest/protocol/GLOBAL.md"
  for s in "$KIT"/skills/*/; do
    name="$(basename "$s")"
    rm -rf "$dest/skills/$name"
    cp -R "${s%/}" "$dest/skills/$name"
  done
  # One-line-per-import CLAUDE.md: shared rules, then the project's AGENTS.md
  printf '@.claude/protocol/GLOBAL.md\n@AGENTS.md\n' > "$repo/CLAUDE.md"
  echo "synced $repo (protocol $VERSION)"
done
