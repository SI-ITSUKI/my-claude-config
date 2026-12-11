#!/usr/bin/env bash
# skills/ 配下の各スキルを claude.ai アップロード用 ZIP にする。
# ZIP の最上位はスキルフォルダ自身（<name>/SKILL.md）になる。
# 使い方: scripts/package.sh [スキル名...]  （省略時は全スキル）
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
mkdir -p "$out"

if [ "$#" -gt 0 ]; then
  names=("$@")
else
  names=()
  for d in "$root"/skills/*/; do
    [ -f "$d/SKILL.md" ] && names+=("$(basename "$d")")
  done
fi

for name in "${names[@]}"; do
  [ -f "$root/skills/$name/SKILL.md" ] || { echo "SKILL.md がありません: $name" >&2; exit 1; }
  rm -f "$out/$name.zip"
  (cd "$root/skills" && zip -rq "$out/$name.zip" "$name" -x '*/.DS_Store')
  echo "作成: dist/$name.zip"
done
