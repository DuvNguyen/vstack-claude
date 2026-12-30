#!/usr/bin/env bash
# Usage: ./install.sh [project-dir]   (no argument: install for every project, in ~/.claude/skills)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
dest="${1:-$HOME}/.claude/skills"
mkdir -p "$dest"
for skill in "$here"/skills/*/; do
  name="$(basename "$skill")"
  if [ -e "$dest/$name" ]; then echo "skip (exists): $dest/$name"; continue; fi
  cp -r "$skill" "$dest/$name"
  cp "$here/LICENSE" "$dest/$name/LICENSE"
  echo "installed: $dest/$name"
done
