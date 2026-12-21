#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_TARGET="${HOME}/.claude/skills"
FORCE=false

usage() {
    echo "Usage: $(basename "$0") [-f]"
    echo ""
    echo "Install every skill under skills/ to ~/.claude/skills/<name>/"
    echo ""
    echo "Options:"
    echo "  -f    Force overwrite an existing installation"
    echo "  -h    Show this help"
}

while getopts "fh" opt; do
    case $opt in
        f) FORCE=true ;;
        h) usage; exit 0 ;;
        *) usage; exit 1 ;;
    esac
done

install_skill() {
    local source_dir="$1"
    local name
    name="$(basename "$source_dir")"
    local target_dir="${SKILLS_TARGET}/${name}"

    if [ -d "$target_dir" ]; then
        if [ "$FORCE" = false ]; then
            echo "Already installed at $target_dir (use -f to overwrite)"
            return 1
        fi
        rm -rf "$target_dir"
    fi

    mkdir -p "$SKILLS_TARGET"
    # -L resolves the shared/ and scripts/ symlinks, so the install holds real files
    cp -RL "$source_dir" "$target_dir"
    chmod +x "$target_dir/scripts/check-docs"

    echo "Installed $name to $target_dir ($(find "$target_dir" -type f | wc -l | tr -d ' ') files)"
}

status=0
for skill_dir in "$SCRIPT_DIR"/skills/*/; do
    install_skill "${skill_dir%/}" || status=1
done

echo ""
echo "Restart Claude Code, or start a new session, to pick up the skills."
exit "$status"
