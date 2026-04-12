#!/bin/bash
# Gate: context-injector
# Hook: PreToolUse (Read, Grep, Glob)
# Inject project context hints before file operations
#
# Install: Add to settings.json hooks.PreToolUse
# Env: TOOL_NAME, TOOL_INPUT

set -uo pipefail

: "${TOOL_NAME:?TOOL_NAME not set}"

# Only inject context for file-reading tools
if [[ "$TOOL_NAME" != "Read" && "$TOOL_NAME" != "Grep" && "$TOOL_NAME" != "Glob" ]]; then
  exit 0
fi

# Inject project metadata if available
if [ -f "package.json" ]; then
  PROJECT_NAME=$(python3 -c "import json; print(json.load(open('package.json')).get('name', 'unknown'))" 2>/dev/null || echo "unknown")
  echo "Project: $PROJECT_NAME"
fi

if [ -f ".nvmrc" ]; then
  echo "Node version: $(cat .nvmrc)"
fi

if [ -f "tsconfig.json" ]; then
  echo "TypeScript project"
fi

if [ -d "openspec" ]; then
  echo "OpenSpec project — check openspec/AGENTS.md"
fi
