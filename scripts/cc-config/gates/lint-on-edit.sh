#!/bin/bash
# Gate: lint-on-edit
# Hook: PostToolUse (Edit, Write)
# Auto-lint files after Claude edits them
#
# Install: Add to settings.json hooks.PostToolUse
# Env: TOOL_NAME, FILE_PATH (provided by Claude Code)

set -uo pipefail

: "${TOOL_NAME:?TOOL_NAME not set}"
: "${FILE_PATH:?FILE_PATH not set}"

# Only run after Edit or Write
if [[ "$TOOL_NAME" != "Edit" && "$TOOL_NAME" != "Write" ]]; then
  exit 0
fi

FILE="$FILE_PATH"
EXT="${FILE##*.}"

case "$EXT" in
  js|jsx|ts|tsx|mjs|cjs)
    if command -v npx &>/dev/null; then
      if [ -f "$(dirname "$FILE")/../.eslintrc" ] || [ -f "$(dirname "$FILE")/../eslint.config.js" ] || [ -f "$(dirname "$FILE")/../eslint.config.mjs" ]; then
        npx eslint --fix "$FILE" 2>/dev/null || echo "⚠ lint-on-edit: eslint failed (exit $?)" >&2
      fi
    fi
    ;;
  py)
    if command -v ruff &>/dev/null; then
      ruff check --fix "$FILE" 2>/dev/null || echo "⚠ lint-on-edit: ruff failed (exit $?)" >&2
    elif command -v flake8 &>/dev/null; then
      flake8 "$FILE" 2>/dev/null || echo "⚠ lint-on-edit: flake8 failed (exit $?)" >&2
    fi
    ;;
  go)
    if command -v gofmt &>/dev/null; then
      gofmt -w "$FILE" 2>/dev/null || echo "⚠ lint-on-edit: gofmt failed (exit $?)" >&2
    fi
    ;;
  rs)
    if command -v rustfmt &>/dev/null; then
      rustfmt "$FILE" 2>/dev/null || echo "⚠ lint-on-edit: rustfmt failed (exit $?)" >&2
    fi
    ;;
esac
