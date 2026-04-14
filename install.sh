#!/bin/sh
set -e

REPO="heliopaivajr/myskills"
BRANCH="main"
DEFAULT_DIR="${HOME}/.claude/skills/myskills"
INSTALL_DIR="${MYSKILLS_DIR:-$DEFAULT_DIR}"

# ---------------------------------------------------------------------------
# Output helpers
# ---------------------------------------------------------------------------

BOLD="\033[1m"
RESET="\033[0m"
BLUE="\033[1;34m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"

info()    { printf "${BLUE}info${RESET}  %s\n" "$*"; }
success() { printf "${GREEN}done${RESET}  %s\n" "$*"; }
warn()    { printf "${YELLOW}warn${RESET}  %s\n" "$*"; }
error()   { printf "${RED}error${RESET} %s\n" "$*" >&2; exit 1; }

# ---------------------------------------------------------------------------
# Dependency check
# ---------------------------------------------------------------------------

HAS_GIT=0
HAS_CURL=0
HAS_WGET=0

command -v git  >/dev/null 2>&1 && HAS_GIT=1
command -v curl >/dev/null 2>&1 && HAS_CURL=1
command -v wget >/dev/null 2>&1 && HAS_WGET=1

if [ "$HAS_GIT" -eq 0 ] && [ "$HAS_CURL" -eq 0 ] && [ "$HAS_WGET" -eq 0 ]; then
    error "Neither git, curl, nor wget found. Please install one of them and retry."
fi

# ---------------------------------------------------------------------------
# Download / update
# ---------------------------------------------------------------------------

info "Installing MySkills to: ${INSTALL_DIR}"

if [ "$HAS_GIT" -eq 1 ]; then
    if [ -d "${INSTALL_DIR}/.git" ]; then
        info "Directory already exists — updating via git pull..."
        git -C "$INSTALL_DIR" pull --ff-only origin "$BRANCH"
    else
        mkdir -p "$(dirname "$INSTALL_DIR")"
        git clone --depth=1 --branch "$BRANCH" \
            "https://github.com/${REPO}.git" "$INSTALL_DIR"
    fi
else
    # Fallback: download tarball from GitHub
    TARBALL_URL="https://github.com/${REPO}/archive/refs/heads/${BRANCH}.tar.gz"
    TMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TMP_DIR"' EXIT

    info "git not found — downloading archive..."
    if [ "$HAS_CURL" -eq 1 ]; then
        curl -fsSL "$TARBALL_URL" -o "${TMP_DIR}/myskills.tar.gz"
    else
        wget -qO "${TMP_DIR}/myskills.tar.gz" "$TARBALL_URL"
    fi

    tar -xzf "${TMP_DIR}/myskills.tar.gz" -C "$TMP_DIR"
    EXTRACTED="$(find "$TMP_DIR" -maxdepth 1 -mindepth 1 -type d | grep -v '^$' | head -n1)"

    if [ -d "$INSTALL_DIR" ]; then
        info "Directory already exists — overwriting..."
        rm -rf "$INSTALL_DIR"
    fi

    mkdir -p "$(dirname "$INSTALL_DIR")"
    mv "$EXTRACTED" "$INSTALL_DIR"
fi

success "Skills installed to: ${INSTALL_DIR}"

# ---------------------------------------------------------------------------
# Build the CLAUDE.md snippet
# ---------------------------------------------------------------------------

build_snippet() {
    printf '\n## MySkills\n\n'
    printf 'The following skills are available in `%s`:\n\n' "$INSTALL_DIR"
    for skill_file in "${INSTALL_DIR}"/*/SKILL.md; do
        [ -f "$skill_file" ] || continue
        skill_dir="$(dirname "$skill_file")"
        skill_name="$(basename "$skill_dir")"
        printf -- '- **%s**: `%s/SKILL.md`\n' "$skill_name" "$skill_dir"
    done
    printf '\n'
}

SNIPPET="$(build_snippet)"

# ---------------------------------------------------------------------------
# Auto-append to ~/.claude/CLAUDE.md (global) if present and not yet wired up
# ---------------------------------------------------------------------------

GLOBAL_CLAUDE="${HOME}/.claude/CLAUDE.md"

if [ -f "$GLOBAL_CLAUDE" ]; then
    if grep -q "MySkills" "$GLOBAL_CLAUDE" 2>/dev/null; then
        info "~/.claude/CLAUDE.md already references MySkills — skipping auto-append."
    else
        printf '%s' "$SNIPPET" >> "$GLOBAL_CLAUDE"
        success "Skills block appended to ${GLOBAL_CLAUDE}"
    fi
else
    warn "No ${GLOBAL_CLAUDE} found — add the snippet below to your CLAUDE.md manually:"
    printf '%s\n' "$SNIPPET"
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------

printf '\n'
printf "${BOLD}MySkills installed successfully!${RESET}\n"
printf '\n'
printf 'Location : %s\n' "$INSTALL_DIR"
printf 'Override : MYSKILLS_DIR=/custom/path sh install.sh\n'
printf '\n'
printf 'Add the following to any project CLAUDE.md to enable skills:\n'
printf '%s\n' "$SNIPPET"
