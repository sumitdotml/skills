#!/usr/bin/env bash
# Install the wispr-live skill for Codex and Claude, and put the command on PATH.
#
#   ./install.sh              install or update
#   ./install.sh --uninstall  remove the skill and the command
#
# Skill:   ~/.agents/skills/wispr-live (Codex; Claude too when its skills folder
#          links there, otherwise also copied to <claude config>/skills/wispr-live;
#          the Claude config folder is $CLAUDE_CONFIG_DIR, else ~/.claude)
# Command: ~/.local/bin/wispr-live -> the installed skill's script
# The install is a copy, so re-run this after editing the repo.
set -eo pipefail

NAME="wispr-live"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
AGENTS_DEST="$HOME/.agents/skills/$NAME"
CLAUDE_SKILLS="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
BIN_DIR="$HOME/.local/bin"
LINK="$BIN_DIR/$NAME"
WISPR_DIR="$HOME/Library/Application Support/Wispr Flow/meetings"

if [ -t 1 ] && command -v tput >/dev/null 2>&1 && [ "$(tput colors 2>/dev/null || echo 0)" -ge 8 ]; then
    BOLD="$(tput bold)"; DIM="$(tput dim)"; RESET="$(tput sgr0)"
    RED="$(tput setaf 1)"; GREEN="$(tput setaf 2)"; YELLOW="$(tput setaf 3)"; BLUE="$(tput setaf 4)"
else
    BOLD=""; DIM=""; RESET=""; RED=""; GREEN=""; YELLOW=""; BLUE=""
fi

section() { printf "\n%s%s%s\n" "$BOLD$BLUE" "$1" "$RESET"; }
info()    { printf "%s%s%s\n" "$DIM" "$1" "$RESET"; }
success() { printf "%s✓%s %s\n" "$GREEN" "$RESET" "$1"; }
warn()    { printf "%s!%s %s\n" "$YELLOW" "$RESET" "$1"; }
die()     { printf "%sError:%s %s\n" "$RED" "$RESET" "$1" >&2; exit 1; }

# sharing one copy when Claude's skills folder links to ~/.agents/skills
claude_shares_agents() {
    [ -L "$CLAUDE_SKILLS" ] && [ "$(cd "$CLAUDE_SKILLS" && pwd -P)" = "$(cd "$HOME/.agents/skills" 2>/dev/null && pwd -P)" ]
}

install_skill() {
    local dest=$1 label=$2
    if [ "$(cd "$dest" 2>/dev/null && pwd -P)" = "$SRC" ]; then
        success "$label skill: running from $dest"
    elif [ -d "$dest" ] && diff -qr "$SRC" "$dest" >/dev/null 2>&1; then
        success "$label skill: up to date"
    else
        local verb="installed"; [ -e "$dest" ] && verb="updated"
        mkdir -p "$(dirname "$dest")"
        rm -rf "$dest"
        cp -R "$SRC" "$dest"
        chmod +x "$dest/$NAME" "$dest/install.sh"
        success "$label skill: $verb at $dest"
    fi
}

link_command() {
    local target="$AGENTS_DEST/$NAME"
    mkdir -p "$BIN_DIR"
    if [ -L "$LINK" ] && [ "$(readlink "$LINK")" = "$target" ]; then
        success "command: $LINK already links to the skill"
    elif [ -e "$LINK" ] && [ ! -L "$LINK" ]; then
        warn "command: $LINK is a real file, not a link; left it alone"
        return
    else
        ln -sf "$target" "$LINK"
        success "command: $LINK -> $target"
    fi
    case ":$PATH:" in
        *":$BIN_DIR:"*) ;;
        *) warn "$BIN_DIR is not on PATH; add it to your shell profile" ;;
    esac
}

uninstall() {
    section "Uninstall $NAME"
    [ "$SRC" = "$(cd "$AGENTS_DEST" 2>/dev/null && pwd -P)" ] && die "run --uninstall from the repo copy, not from $AGENTS_DEST"
    if [ -L "$LINK" ]; then rm "$LINK"; success "removed $LINK"; else info "no command link at $LINK"; fi
    if [ -d "$AGENTS_DEST" ]; then rm -rf "$AGENTS_DEST"; success "removed $AGENTS_DEST"; fi
    if ! claude_shares_agents && [ -d "$CLAUDE_SKILLS/$NAME" ]; then
        rm -rf "${CLAUDE_SKILLS:?}/$NAME"; success "removed $CLAUDE_SKILLS/$NAME"
    fi
}

case "${1:-}" in
    -h|--help) sed -n '2,11p' "$0"; exit 0 ;;
    --uninstall) uninstall; exit 0 ;;
    "") ;;
    *) die "unknown option: $1 (try --help)" ;;
esac

section "Checks"
[ "$(uname -s)" = "Darwin" ] || die "Wispr Flow's local transcripts are macOS only"
command -v jq >/dev/null 2>&1 || die "jq is required (brew install jq)"
success "macOS and jq found"
if [ -d "$WISPR_DIR" ]; then
    success "Wispr Flow meetings folder found"
else
    warn "no Wispr Flow meetings folder yet; it appears after the first notetaker recording"
fi

section "Skill"
install_skill "$AGENTS_DEST" "Codex"
if claude_shares_agents; then
    info "Claude reads the same folder ($CLAUDE_SKILLS links to ~/.agents/skills)"
else
    install_skill "$CLAUDE_SKILLS/$NAME" "Claude"
fi

section "Command"
link_command

printf "\n%sDone.%s Try: %swispr-live --once --since 5m%s\n" "$BOLD" "$RESET" "$BOLD" "$RESET"
info "The skill is a copy; re-run this installer after editing the repo."
