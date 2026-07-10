#!/usr/bin/env bash
set -eo pipefail

REPO="https://github.com/sumitdotml/skills.git"
START_MARKER="<!-- sumitdotml/skills guardrails start -->"
END_MARKER="<!-- sumitdotml/skills guardrails end -->"
SCOPE=""
TOOLS=""
SKILLS_INPUT=""
LIST_ONLY=0

usage() {
  cat <<'EOF'
Usage: install.sh [options]

  --scope project|user      Install for this project or the current user
  --tools codex|claude|both Choose which tools receive the skills
  --skills LIST             Comma-separated skill names, "all", or "none"
  --list                    List available skills
  --help                    Show this help
EOF
}

die() {
  echo "Error: $*" >&2
  exit 1
}

INTERACTIVE=0
if { : </dev/tty; } 2>/dev/null; then
  INTERACTIVE=1
fi

ask_yes() {
  local reply
  [ "$INTERACTIVE" -eq 1 ] || return 1
  read -r -p "$1 [y/N] " reply </dev/tty
  [[ "$reply" =~ ^[Yy]$ ]]
}

ask() {
  local reply
  read -r -p "$1" reply </dev/tty
  printf '%s' "$reply"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --scope|--tools|--skills)
      [ "$#" -ge 2 ] || die "$1 needs a value"
      case "$1" in
        --scope) SCOPE="$2" ;;
        --tools) TOOLS="$2" ;;
        --skills) SKILLS_INPUT="$2" ;;
      esac
      shift 2
      ;;
    --list) LIST_ONLY=1; shift ;;
    --help|-h) usage; exit 0 ;;
    *) die "unknown option: $1" ;;
  esac
done

if [ -n "$SCOPE" ] && [ -n "$TOOLS" ] && [ -n "$SKILLS_INPUT" ]; then
  INTERACTIVE=0
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

SOURCE_ROOT=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
  [ -d "$SCRIPT_DIR/skills" ] && SOURCE_ROOT="$SCRIPT_DIR"
fi

if [ -z "$SOURCE_ROOT" ]; then
  command -v git >/dev/null 2>&1 || die "git is required for remote installation"
  echo "Fetching skills..."
  git clone --depth 1 --quiet "$REPO" "$TMP/repo"
  SOURCE_ROOT="$TMP/repo"
fi

SKILLS_SRC="$SOURCE_ROOT/skills"
HOOKS_SRC="$SOURCE_ROOT/hooks"
[ -d "$SKILLS_SRC" ] || die "skills directory not found in $SOURCE_ROOT"

AVAILABLE=()
for dir in "$SKILLS_SRC"/*; do
  [ -f "$dir/SKILL.md" ] && AVAILABLE+=("$(basename "$dir")")
done

description() {
  awk '/^description:[[:space:]]*/ { sub(/^description:[[:space:]]*/, ""); gsub(/^"|"$/, ""); print; exit }' \
    "$SKILLS_SRC/$1/SKILL.md"
}

list_skills() {
  local i name
  for ((i = 0; i < ${#AVAILABLE[@]}; i++)); do
    name="${AVAILABLE[$i]}"
    printf '%2d. %-28s %s\n' "$((i + 1))" "$name" "$(description "$name")"
  done
}

if [ "$LIST_ONLY" -eq 1 ]; then
  list_skills
  exit 0
fi

case "$SCOPE" in
  local) SCOPE="project" ;;
  global) SCOPE="user" ;;
esac

if [ -z "$SCOPE" ]; then
  [ "$INTERACTIVE" -eq 1 ] || die "--scope is required without a terminal"
  echo "Skill scope"
  echo "  1. Project"
  echo "  2. User-wide"
  while true; do
    case "$(ask "Choose 1 or 2: ")" in
      1) SCOPE="project"; break ;;
      2) SCOPE="user"; break ;;
      *) echo "Please choose 1 or 2." ;;
    esac
  done
fi
[ "$SCOPE" = "project" ] || [ "$SCOPE" = "user" ] || die "--scope must be project or user"
[ "$SCOPE" = "project" ] || [ -n "${HOME:-}" ] || die "HOME is required for user-wide installs"

if [ -z "$TOOLS" ]; then
  [ "$INTERACTIVE" -eq 1 ] || die "--tools is required without a terminal"
  echo
  echo "Tools"
  echo "  1. Codex and Claude"
  echo "  2. Codex only"
  echo "  3. Claude only"
  while true; do
    case "$(ask "Choose 1, 2, or 3: ")" in
      1) TOOLS="both"; break ;;
      2) TOOLS="codex"; break ;;
      3) TOOLS="claude"; break ;;
      *) echo "Please choose 1, 2, or 3." ;;
    esac
  done
fi
case "$TOOLS" in codex|claude|both) ;; *) die "--tools must be codex, claude, or both" ;; esac

SELECTED=()
add_skill() {
  local name existing
  name="$1"
  for existing in "${SELECTED[@]}"; do
    [ "$existing" = "$name" ] && return
  done
  SELECTED+=("$name")
}

parse_skills() {
  local raw token index
  SELECTED=()
  raw="${1//,/ }"
  [ -n "${raw// /}" ] || return 1
  [ "$raw" = "none" ] && return 0
  if [ "$raw" = "all" ]; then
    SELECTED=("${AVAILABLE[@]}")
    return 0
  fi
  for token in $raw; do
    if [[ "$token" =~ ^[0-9]+$ ]]; then
      index=$token
      [ "$index" -ge 1 ] && [ "$index" -le "${#AVAILABLE[@]}" ] || return 1
      add_skill "${AVAILABLE[$((index - 1))]}"
    elif [ -f "$SKILLS_SRC/$token/SKILL.md" ]; then
      add_skill "$token"
    else
      return 1
    fi
  done
}

if [ -z "$SKILLS_INPUT" ]; then
  [ "$INTERACTIVE" -eq 1 ] || die "--skills is required without a terminal"
  echo
  list_skills
  echo
  echo "Enter numbers, names, all, or none."
  while true; do
    SKILLS_INPUT=$(ask "Skills to install: ")
    parse_skills "$SKILLS_INPUT" && break
    echo "That selection was not valid."
  done
else
  parse_skills "$SKILLS_INPUT" || die "invalid --skills selection: $SKILLS_INPUT"
fi

PROJECT_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
INSTALL_AGENTS=0
INSTALL_MISTAKES=0
CONNECT_CLAUDE=0
INSTALL_HOOKS=0

if [ "$INTERACTIVE" -eq 1 ]; then
  echo
  echo "Optional project files in $PROJECT_ROOT"
  ask_yes "Install or update AGENTS.md guardrails?" && INSTALL_AGENTS=1
  ask_yes "Create AGENT_MISTAKES.md if missing?" && INSTALL_MISTAKES=1
  ask_yes "Connect CLAUDE.md to AGENTS.md?" && CONNECT_CLAUDE=1
  ask_yes "Install Claude safety hooks?" && INSTALL_HOOKS=1
fi

PLAN="$TMP/copies"
WARNINGS="$TMP/warnings"
HOOK_NAMES="$TMP/hooks"
: > "$PLAN"
: > "$WARNINGS"
: > "$HOOK_NAMES"

warn() {
  echo "$*" >> "$WARNINGS"
}

plan_copy() {
  local source destination label replace
  source="$1"
  destination="$2"
  label="$3"
  PLAN_RESULT="available"

  if { [ -d "$source" ] && [ -d "$destination" ] && diff -qr "$source" "$destination" >/dev/null 2>&1; } ||
     { [ -f "$source" ] && [ -f "$destination" ] && cmp -s "$source" "$destination"; }; then
    return
  fi

  replace=0
  if [ -e "$destination" ] || [ -L "$destination" ]; then
    if ask_yes "Replace existing $destination?"; then
      replace=1
    else
      warn "skipped $label because $destination already exists"
      PLAN_RESULT="skipped"
      return
    fi
  fi

  printf '%s\t%s\t%s\t%s\n' "$replace" "$source" "$destination" "$label" >> "$PLAN"
}

if [ "$SCOPE" = "project" ]; then
  CODEX_DEST="$PROJECT_ROOT/.agents/skills"
  CLAUDE_DEST="$PROJECT_ROOT/.claude/skills"
else
  CODEX_DEST="$HOME/.agents/skills"
  CLAUDE_DEST="$HOME/.claude/skills"
fi

plan_skill() {
  local tool destination skill legacy
  tool="$1"
  destination="$2"
  skill="$3"

  if [ "$SCOPE" = "user" ] && [ "$tool" = "Codex" ]; then
    legacy="$HOME/.codex/skills/$skill"
    if { [ -e "$legacy" ] || [ -L "$legacy" ]; } && [ ! -e "$destination/$skill" ] && [ ! -L "$destination/$skill" ]; then
      warn "skipped Codex skill $skill because it already exists at $legacy"
      return
    fi
  fi
  plan_copy "$SKILLS_SRC/$skill" "$destination/$skill" "$tool skill $skill"
}

for skill in "${SELECTED[@]}"; do
  case "$TOOLS" in
    codex) plan_skill "Codex" "$CODEX_DEST" "$skill" ;;
    claude) plan_skill "Claude" "$CLAUDE_DEST" "$skill" ;;
    both)
      plan_skill "Codex" "$CODEX_DEST" "$skill"
      plan_skill "Claude" "$CLAUDE_DEST" "$skill"
      ;;
  esac
done

AGENTS_FILE="$PROJECT_ROOT/AGENTS.md"
MISTAKES_FILE="$PROJECT_ROOT/AGENT_MISTAKES.md"
CLAUDE_FILE="$PROJECT_ROOT/CLAUDE.md"
AGENTS_ACTION=""
MISTAKES_ACTION=""
CLAUDE_ACTION=""
SETTINGS_ACTION=""

if [ "$INSTALL_AGENTS" -eq 1 ]; then
  if [ -L "$AGENTS_FILE" ] || { [ -e "$AGENTS_FILE" ] && [ ! -f "$AGENTS_FILE" ]; }; then
    warn "kept $AGENTS_FILE because it is not a regular file"
  elif [ ! -e "$AGENTS_FILE" ]; then
    AGENTS_ACTION="create"
  else
    starts=$(grep -Fxc "$START_MARKER" "$AGENTS_FILE" || true)
    ends=$(grep -Fxc "$END_MARKER" "$AGENTS_FILE" || true)
    if [ "$starts" -eq 1 ] && [ "$ends" -eq 1 ]; then
      AGENTS_ACTION="update"
    elif [ "$starts" -eq 0 ] && [ "$ends" -eq 0 ]; then
      AGENTS_ACTION="append"
    else
      warn "kept $AGENTS_FILE because its managed markers are incomplete"
    fi
  fi
fi

if [ "$INSTALL_MISTAKES" -eq 1 ] && [ ! -e "$MISTAKES_FILE" ] && [ ! -L "$MISTAKES_FILE" ]; then
  MISTAKES_ACTION="create"
fi

if [ "$CONNECT_CLAUDE" -eq 1 ]; then
  if [ ! -e "$AGENTS_FILE" ] && [ -z "$AGENTS_ACTION" ]; then
    warn "skipped CLAUDE.md because AGENTS.md will not exist"
  elif [ -L "$CLAUDE_FILE" ]; then
    [ "$(readlink "$CLAUDE_FILE")" = "AGENTS.md" ] || warn "kept the existing $CLAUDE_FILE symlink"
  elif [ -e "$CLAUDE_FILE" ] && [ ! -f "$CLAUDE_FILE" ]; then
    warn "kept $CLAUDE_FILE because it is not a regular file"
  elif [ ! -e "$CLAUDE_FILE" ]; then
    CLAUDE_ACTION="create"
  elif ! grep -Fqx '@AGENTS.md' "$CLAUDE_FILE"; then
    CLAUDE_ACTION="append"
  fi
fi

SETTINGS_FILE="$PROJECT_ROOT/.claude/settings.local.json"
if [ "$INSTALL_HOOKS" -eq 1 ]; then
  if ! command -v jq >/dev/null 2>&1; then
    warn "skipped Claude hooks because jq is not installed"
  elif [ -e "$PROJECT_ROOT/.claude" ] && [ ! -d "$PROJECT_ROOT/.claude" ]; then
    warn "skipped Claude hooks because .claude is not a directory"
  elif [ -f "$SETTINGS_FILE" ] && ! jq -e '
    (.hooks == null or (.hooks | type) == "object") and
    (.hooks.PreToolUse == null or (.hooks.PreToolUse | type) == "array") and
    all(.hooks.PreToolUse[]?; type == "object") and
    all(.hooks.PreToolUse[]?.hooks?; . == null or type == "array")
  ' "$SETTINGS_FILE" >/dev/null 2>&1; then
    warn "skipped Claude hooks because $SETTINGS_FILE has an unsupported structure"
  else
    for hook in "$HOOKS_SRC"/*.sh; do
      [ -f "$hook" ] || continue
      name=$(basename "$hook")
      plan_copy "$hook" "$PROJECT_ROOT/.claude/hooks/$name" "Claude hook $name"
      [ "$PLAN_RESULT" = "available" ] && echo "$name" >> "$HOOK_NAMES"
    done
    [ -s "$HOOK_NAMES" ] && SETTINGS_ACTION="update"
  fi
fi

echo
echo "Installation plan"
echo "  Project: $PROJECT_ROOT"
echo "  Scope: $SCOPE"
echo "  Tools: $TOOLS"
echo "  Skills: ${SELECTED[*]:-none}"
while IFS=$'\t' read -r replace source destination label; do
  [ -n "$destination" ] && echo "  Install: $label"
done < "$PLAN"
[ -n "$AGENTS_ACTION" ] && echo "  $AGENTS_ACTION: $AGENTS_FILE"
[ -n "$MISTAKES_ACTION" ] && echo "  $MISTAKES_ACTION: $MISTAKES_FILE"
[ -n "$CLAUDE_ACTION" ] && echo "  $CLAUDE_ACTION: $CLAUDE_FILE"
[ -n "$SETTINGS_ACTION" ] && echo "  update: $SETTINGS_FILE"
while IFS= read -r warning; do
  [ -n "$warning" ] && echo "  Warning: $warning"
done < "$WARNINGS"

actions=$(wc -l < "$PLAN" | tr -d ' ')
[ -n "$AGENTS_ACTION" ] && actions=$((actions + 1))
[ -n "$MISTAKES_ACTION" ] && actions=$((actions + 1))
[ -n "$CLAUDE_ACTION" ] && actions=$((actions + 1))
[ -n "$SETTINGS_ACTION" ] && actions=$((actions + 1))

if [ "$actions" -eq 0 ]; then
  echo "Nothing needs to be changed."
  exit 0
fi

if [ "$INTERACTIVE" -eq 1 ] && ! ask_yes "Proceed?"; then
  echo "Aborted."
  exit 1
fi

while IFS=$'\t' read -r replace source destination label; do
  [ -n "$destination" ] || continue
  mkdir -p "$(dirname "$destination")"
  [ "$replace" -eq 1 ] && rm -rf "$destination"
  cp -R "$source" "$destination"
done < "$PLAN"

if [ -n "$AGENTS_ACTION" ]; then
  BLOCK="$TMP/agents-block"
  { echo "$START_MARKER"; cat "$SOURCE_ROOT/AGENTS.md"; echo "$END_MARKER"; } > "$BLOCK"
  case "$AGENTS_ACTION" in
    create) cp "$BLOCK" "$AGENTS_FILE" ;;
    append) printf '\n' >> "$AGENTS_FILE"; cat "$BLOCK" >> "$AGENTS_FILE" ;;
    update)
      out=$(mktemp "$PROJECT_ROOT/.AGENTS.md.XXXXXX")
      awk -v start="$START_MARKER" -v end="$END_MARKER" -v block="$BLOCK" '
        BEGIN { while ((getline line < block) > 0) managed = managed line ORS; close(block) }
        $0 == start { printf "%s", managed; skip = 1; next }
        $0 == end && skip { skip = 0; next }
        !skip { print }
      ' "$AGENTS_FILE" > "$out"
      mv "$out" "$AGENTS_FILE"
      ;;
  esac
fi

[ -n "$MISTAKES_ACTION" ] && cp "$SOURCE_ROOT/AGENT_MISTAKES.md" "$MISTAKES_FILE"
case "$CLAUDE_ACTION" in
  create) printf '@AGENTS.md\n' > "$CLAUDE_FILE" ;;
  append) printf '\n@AGENTS.md\n' >> "$CLAUDE_FILE" ;;
esac

if [ -n "$SETTINGS_ACTION" ]; then
  mkdir -p "$(dirname "$SETTINGS_FILE")"
  while IFS= read -r name; do
    printf '$CLAUDE_PROJECT_DIR/.claude/hooks/%s\n' "$name"
  done < "$HOOK_NAMES" | jq -Rn '[inputs | {type: "command", command: .}]' > "$TMP/new-hooks.json"
  [ -f "$SETTINGS_FILE" ] && cp "$SETTINGS_FILE" "$TMP/settings.json" || echo '{}' > "$TMP/settings.json"
  out=$(mktemp "$PROJECT_ROOT/.claude/.settings.local.json.XXXXXX")
  jq --slurpfile added "$TMP/new-hooks.json" '
    .hooks = (.hooks // {}) |
    .hooks.PreToolUse = ((.hooks.PreToolUse // []) as $old |
      if any($old[]?; .matcher == "Bash") then
        $old | map(if .matcher == "Bash" then
          .hooks = (((.hooks // []) + $added[0]) | unique_by([.type, .command]))
        else . end)
      else $old + [{matcher: "Bash", hooks: $added[0]}] end)
  ' "$TMP/settings.json" > "$out"
  mv "$out" "$SETTINGS_FILE"
fi

echo
echo "Installation complete."
