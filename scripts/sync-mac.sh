#!/usr/bin/env bash
# macOS 一键同步脚本：将个人通用 Skill 总库与全局规则同步至 Antigravity / Claude Code / Codex
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"
RULES_SRC="$REPO_ROOT/global-rules/AGENTS.md"

sync_agent() {
  local name="$1"
  local skills_dir="$2"
  local rules_file="$3"

  mkdir -p "$(dirname "$rules_file")" "$skills_dir"
  cp -f "$RULES_SRC" "$rules_file"

  # Remove stale symlinks pointing into our repo
  for link in "$skills_dir"/*; do
    [ -L "$link" ] || continue
    target="$(readlink "$link")"
    if [[ "$target" == "$SKILLS_SRC/"* ]] && [ ! -d "$target" ]; then
      rm -f "$link"
      echo "[$name] Removed stale skill link: $(basename "$link")"
    fi
  done

  local count=0
  for skill_path in "$SKILLS_SRC"/*/; do
    [ -d "$skill_path" ] || continue
    skill_name="$(basename "$skill_path")"
    ln -sfn "$skill_path" "$skills_dir/$skill_name"
    count=$((count + 1))
  done

  echo "[$name] Synced rules + $count skills -> $skills_dir"
}

sync_agent "Antigravity" "$HOME/.gemini/config/skills" "$HOME/.gemini/AGENTS.md"
sync_agent "Claude Code" "$HOME/.claude/skills"        "$HOME/.claude/CLAUDE.md"
sync_agent "Codex"       "$HOME/.codex/skills"         "$HOME/.codex/AGENTS.md"
