#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.claude/skills/repo-docs"
FORCE=false

usage() {
    echo "Usage: $(basename "$0") [-f]"
    echo ""
    echo "Install the repo-docs skill to ~/.claude/skills/repo-docs/"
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

echo "repo-docs Skill Installer"
echo "=========================="
echo ""
echo "Source:  $SCRIPT_DIR"
echo "Target:  $TARGET_DIR"
echo ""

if [ -d "$TARGET_DIR" ]; then
    if [ "$FORCE" = false ]; then
        echo "Already installed at $TARGET_DIR (use -f to overwrite)"
        exit 1
    fi
    rm -rf "$TARGET_DIR"
fi

mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/SKILL.md" "$TARGET_DIR/"
cp -R "$SCRIPT_DIR/references" "$TARGET_DIR/"
cp -R "$SCRIPT_DIR/assets" "$TARGET_DIR/"
cp -R "$SCRIPT_DIR/scripts" "$TARGET_DIR/"
chmod +x "$TARGET_DIR/scripts/check-docs"

echo "Installed:"
echo "  SKILL.md"
echo "  references/ ($(find "$SCRIPT_DIR/references" -type f | wc -l | tr -d ' ') files)"
echo "  assets/ ($(find "$SCRIPT_DIR/assets" -type f | wc -l | tr -d ' ') files)"
echo "  scripts/check-docs"
echo ""
echo "Restart Claude Code, or start a new session, to pick up the skill."
