#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd -P)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
SOURCE_STATUS=$(git -C "$ROOT" status --porcelain)

HOME_DIR="$TMP/home"
PROJECT="$TMP/project"
mkdir -p "$HOME_DIR" "$PROJECT/.claude"
printf 'keep-me\n' > "$PROJECT/.claude/existing.txt"
git -C "$PROJECT" init -q

run_in_project() {
  (cd "$PROJECT" && HOME="$HOME_DIR" "$ROOT/install.sh" "$@")
}

run_in_project --scope project --tools both --skills writing-style,commit,yasashii-nihongo,learning-diagrams,socratic-tutor > "$TMP/project-install.log"

cmp "$ROOT/skills/writing-style/SKILL.md" "$PROJECT/.agents/skills/writing-style/SKILL.md"
cmp "$ROOT/skills/learning-diagrams/references/figjam-helpers.js" "$PROJECT/.agents/skills/learning-diagrams/references/figjam-helpers.js"
cmp "$ROOT/skills/learning-diagrams/references/style-reference.png" "$PROJECT/.claude/skills/learning-diagrams/references/style-reference.png"
cmp "$ROOT/skills/commit/SKILL.md" "$PROJECT/.claude/skills/commit/SKILL.md"
cmp "$ROOT/skills/yasashii-nihongo/agents/openai.yaml" "$PROJECT/.agents/skills/yasashii-nihongo/agents/openai.yaml"
cmp "$ROOT/skills/yasashii-nihongo/scripts/validate_audit.py" "$PROJECT/.claude/skills/yasashii-nihongo/scripts/validate_audit.py"
cmp "$ROOT/skills/socratic-tutor/citation.txt" "$PROJECT/.agents/skills/socratic-tutor/citation.txt"
test -f "$PROJECT/.claude/existing.txt"
test ! -e "$PROJECT/.agents/skills/tinygrad"

run_in_project --scope project --tools both --skills writing-style,commit,yasashii-nihongo,learning-diagrams,socratic-tutor > "$TMP/rerun.log"
grep -Fq "Nothing needs to be changed." "$TMP/rerun.log"

run_in_project --scope project --tools codex --skills none > "$TMP/none.log"
grep -Fq "Skills: none" "$TMP/none.log"

mkdir -p "$HOME_DIR/.codex/skills/commit"
cp "$ROOT/skills/commit/SKILL.md" "$HOME_DIR/.codex/skills/commit/SKILL.md"
run_in_project --scope user --tools both --skills commit,writing-style > "$TMP/user-install.log"

test ! -e "$HOME_DIR/.agents/skills/commit"
test -f "$HOME_DIR/.claude/skills/commit/SKILL.md"
test -f "$HOME_DIR/.agents/skills/writing-style/SKILL.md"
grep -Fq "already exists at $HOME_DIR/.codex/skills/commit" "$TMP/user-install.log"

if run_in_project --scope project --tools codex --skills does-not-exist >/dev/null 2>&1; then
  echo "invalid skill selection unexpectedly succeeded" >&2
  exit 1
fi

test "$SOURCE_STATUS" = "$(git -C "$ROOT" status --porcelain)"

echo "Installer tests passed."
