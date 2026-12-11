#!/usr/bin/env bash
# skills/ 配下の各スキルを ~/.claude/skills/ にシンボリックリンクする（Claude Code 用）。
# 使い方: scripts/link.sh
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
dest="${HOME}/.claude/skills"
mkdir -p "$dest"

for d in "$root"/skills/*/; do
  [ -f "$d/SKILL.md" ] || continue
  name="$(basename "$d")"
  ln -sfn "${d%/}" "$dest/$name"
  echo "リンク: $dest/$name -> ${d%/}"
done
