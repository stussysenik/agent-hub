#!/bin/bash
# Gate: format-on-edit
# Hook: PostToolUse (Edit, Write)
# Auto-format files after Claude edits them
#
# Install: Add to settings.json hooks.PostToolUse
# Env: TOOL_NAME, FILE_PATH

set -uo pipefail

: "${TOOL_NAME:?TOOL_NAME not set}"
: "${FILE_PATH:?FILE_PATH not set}"

if [[ "$TOOL_NAME" != "Edit" && "$TOOL_NAME" != "Write" ]]; then
  exit 0
fi

FILE="$FILE_PATH"

# Try Biome first (faster), then Prettier
if command -v npx &>/dev/null; then
  if [ -f "biome.json" ] || [ -f "biome.jsonc" ]; then
    npx @biomejs/biome format --write "$FILE" 2>/dev/null || echo "⚠ format-on-edit: biome failed (exit $?)" >&2
  elif [ -f ".prettierrc" ] || [ -f ".prettierrc.json" ] || [ -f "prettier.config.js" ] || [ -f "prettier.config.mjs" ]; then
    npx prettier --write "$FILE" 2>/dev/null || echo "⚠ format-on-edit: prettier failed (exit $?)" >&2
  fi
fi
