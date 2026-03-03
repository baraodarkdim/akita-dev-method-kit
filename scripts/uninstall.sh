#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="akita-dev-method"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
DEST_DIR="$CODEX_HOME_DIR/skills/$SKILL_NAME"

if [[ -d "$DEST_DIR" ]]; then
  rm -rf "$DEST_DIR"
  echo "Removed: $DEST_DIR"
else
  echo "Skill not installed: $DEST_DIR"
fi
