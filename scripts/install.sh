#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="akita-dev-method"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC="$REPO_ROOT/skills/$SKILL_NAME"

if [[ ! -d "$SRC" ]]; then
  echo "Skill source not found: $SRC" >&2
  exit 1
fi

CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
DEST_DIR="$CODEX_HOME_DIR/skills/$SKILL_NAME"
mkdir -p "$CODEX_HOME_DIR/skills"

if [[ -d "$DEST_DIR" ]]; then
  echo "Updating existing skill at: $DEST_DIR"
  rm -rf "$DEST_DIR"
else
  echo "Installing skill at: $DEST_DIR"
fi

cp -R "$SRC" "$DEST_DIR"
echo "Installed: $SKILL_NAME"
echo "Restart Codex session to ensure metadata refresh."
