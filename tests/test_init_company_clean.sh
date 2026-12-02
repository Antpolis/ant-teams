#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d "${TMPDIR:-/tmp/opencode}/init-company-clean.XXXXXXXX")"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/repo" "$tmp/home"
cp -R "$root/scripts" "$root/templates" "$tmp/repo/"
cp "$root/AGENTS.md" "$tmp/repo/AGENTS.md"
export HOME="$tmp/home"
target="$HOME/.config/opencode"

bash "$tmp/repo/scripts/init-company.sh" > "$tmp/first.log" 2>&1
orphan="$HOME/.agents/skills/principle-write-for-the-audience"
test -d "$orphan"
rm -rf "$tmp/repo/templates/opencode/skills/principle-write-for-the-audience"
echo local >> "$orphan/SKILL.md"
echo extra > "$orphan/extra.txt"
mkdir -p "$HOME/.agents/skills/unmanaged" "$target.bak.20260101T000000Z" \
  "$HOME/.agents/skills.bak.20260101T000000Z" "$HOME/.agents/scripts.bak.20260101T000000Z" \
  "$target.bak.not-a-timestamp"
echo keep > "$HOME/.agents/skills/unmanaged/SKILL.md"

bash "$tmp/repo/scripts/init-company.sh" > "$tmp/default.log" 2>&1
test -f "$orphan/extra.txt"
test -d "$target.bak.20260101T000000Z"
bash "$tmp/repo/scripts/init-company.sh" --clean > "$tmp/clean.log" 2>&1
test ! -e "$orphan"
test -f "$HOME/.agents/skills/unmanaged/SKILL.md"
test ! -e "$target.bak.20260101T000000Z"
test ! -e "$HOME/.agents/skills.bak.20260101T000000Z"
test ! -e "$HOME/.agents/scripts.bak.20260101T000000Z"
test -d "$target.bak.not-a-timestamp"
! jq -e '.managed_entries["principle-write-for-the-audience"]' "$HOME/.agents/skills/.manifest.json" >/dev/null
echo 'init-company --clean checks passed'
