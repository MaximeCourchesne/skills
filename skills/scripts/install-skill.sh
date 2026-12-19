#!/usr/bin/env bash
# Usage: scripts/install-skill.sh <path-to-skill-folder>
# Symlinks the skill into ~/.claude/skills so Claude Code can use it everywhere.
set -e

src="$(cd "$1" && pwd)"
ln -s "$src" ~/.claude/skills/"$(basename "$src")"
echo "Linked $(basename "$src")"
