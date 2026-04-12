#!/bin/bash
# Gate: notify-complete
# Hook: Stop
# Send desktop notification when Claude Code session ends
#
# Install: Add to settings.json hooks.Stop
# Works on macOS (osascript) and Linux (notify-send)

set -uo pipefail

TITLE="Claude Code"
MESSAGE="Session complete"

# macOS
if command -v osascript &>/dev/null; then
  osascript -e "display notification \"$MESSAGE\" with title \"$TITLE\"" 2>/dev/null || echo "⚠ notify-complete: osascript failed (exit $?)" >&2
# Linux
elif command -v notify-send &>/dev/null; then
  notify-send "$TITLE" "$MESSAGE" 2>/dev/null || echo "⚠ notify-complete: notify-send failed (exit $?)" >&2
fi

# Also try terminal bell
printf '\a' 2>/dev/null || echo "⚠ notify-complete: terminal bell failed (exit $?)" >&2
