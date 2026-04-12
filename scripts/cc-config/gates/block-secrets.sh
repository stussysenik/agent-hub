#!/bin/bash
# Gate: block-secrets
# Hook: PreToolUse (Bash)
# Block git commits that contain secrets or sensitive data
#
# Install: Add to settings.json hooks.PreToolUse
# Env: TOOL_NAME, TOOL_INPUT
# Exit 2 to block the tool call

set -uo pipefail

: "${TOOL_NAME:?TOOL_NAME not set}"
: "${TOOL_INPUT:?TOOL_INPUT not set}"

if [[ "$TOOL_NAME" != "Bash" ]]; then
  exit 0
fi

INPUT="$TOOL_INPUT"

# Only check git commit commands
if ! echo "$INPUT" | grep -q "git commit\|git add"; then
  exit 0
fi

# Check staged files for secrets
SECRETS_FOUND=0

while IFS= read -r file; do
  if [ -z "$file" ]; then continue; fi

  # Check for common secret patterns
  if grep -qEi '(PRIVATE.KEY|api[_-]?key|secret[_-]?key|password|token|credential)s?\s*[:=]\s*["\x27][^\s]+' "$file" 2>/dev/null; then
    echo "BLOCKED: Potential secret found in $file" >&2
    SECRETS_FOUND=1
  fi

  # Check for common secret files
  BASENAME=$(basename "$file")
  case "$BASENAME" in
    .env|.env.local|.env.production|credentials.json|serviceAccountKey.json|*.pem|*.key)
      echo "BLOCKED: Sensitive file staged: $file" >&2
      SECRETS_FOUND=1
      ;;
  esac
done < <(git diff --cached --name-only 2>/dev/null || echo "⚠ block-secrets: git diff failed (exit $?)" >&2)

if [ "$SECRETS_FOUND" -eq 1 ]; then
  echo "Secret detection gate blocked this commit. Review staged files." >&2
  exit 2
fi
