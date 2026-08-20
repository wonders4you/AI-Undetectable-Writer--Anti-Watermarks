#!/usr/bin/env bash
# Link this skill into user-global dirs so Grok, Codex, Claude, and Cursor
# pick up /anti-watermarks in every project.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILL="$ROOT/skills/anti-watermarks"

if [[ ! -f "$SKILL/SKILL.md" ]]; then
  echo "missing $SKILL/SKILL.md" >&2
  exit 1
fi

link_into() {
  local dest="$1"
  mkdir -p "$dest"
  ln -sfn "$SKILL" "$dest/anti-watermarks"
  echo "linked $dest/anti-watermarks"
}

GROK_HOME="${GROK_HOME:-$HOME/.grok}"
link_into "$GROK_HOME/skills"
link_into "$HOME/.codex/skills"
link_into "$HOME/.agents/skills"
link_into "$HOME/.claude/skills"
link_into "$HOME/.cursor/skills"

echo
echo "Grok:  /anti-watermarks   (new session, or grok inspect)"
echo "Codex: \$anti-watermarks or /skills"
echo "Rules copies (optional, per project): AGENTS.md CLAUDE.md GEMINI.md"
