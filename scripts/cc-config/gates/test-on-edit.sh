#!/bin/bash
# Gate: test-on-edit
# Hook: PostToolUse (Edit, Write)
# Run related tests after Claude edits a source file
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
EXT="${FILE##*.}"

# Skip test files themselves to avoid loops
if [[ "$FILE" =~ \.(test|spec)\. ]] || [[ "$FILE" =~ __tests__ ]]; then
  exit 0
fi

# Find and run related test file
BASENAME=$(basename "$FILE" ".$EXT")
DIR=$(dirname "$FILE")

# Look for co-located test file
for pattern in "$DIR/$BASENAME.test.$EXT" "$DIR/$BASENAME.spec.$EXT" "$DIR/__tests__/$BASENAME.test.$EXT"; do
  if [ -f "$pattern" ]; then
    if [ -f "package.json" ]; then
      npx vitest run "$pattern" --reporter=dot 2>/dev/null || npx jest "$pattern" --silent 2>/dev/null || echo "⚠ test-on-edit: tests failed (exit $?)" >&2
    fi
    break
  fi
done
