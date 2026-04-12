> [cc-config](../README.md) · Gates

# Gates

Programmable lifecycle hooks for Claude Code. Standalone bash scripts that run before, after, or at the end of tool calls.

## Table of Contents

- [Available Gates](#available-gates)
- [Lifecycle Events](#lifecycle-events)
- [Return Codes](#return-codes)
- [Gate Reference](#gate-reference)
  - [lint-on-edit](#lint-on-edit)
  - [test-on-edit](#test-on-edit)
  - [format-on-edit](#format-on-edit)
  - [block-secrets](#block-secrets)
  - [context-injector](#context-injector)
  - [notify-complete](#notify-complete)
- [Combining Gates](#combining-gates)
- [Testing Your Gates](#testing-your-gates)
- [Creating Custom Gates](#creating-custom-gates)

## Available Gates

| Gate | Hook | What It Does |
|------|------|-------------|
| `lint-on-edit` | PostToolUse | Auto-lint after Edit/Write — ESLint, ruff, gofmt, rustfmt |
| `test-on-edit` | PostToolUse | Run co-located tests after file edits |
| `format-on-edit` | PostToolUse | Prettier/Biome format after edits |
| `block-secrets` | PreToolUse | Block git commits containing secrets |
| `context-injector` | PreToolUse | Inject project metadata into tool calls |
| `notify-complete` | Stop | Desktop notification when session ends |

## Lifecycle Events

| Event | When It Fires | Env Vars |
|-------|--------------|----------|
| `PreToolUse` | Before a tool runs | `TOOL_NAME`, `TOOL_INPUT` |
| `PostToolUse` | After a tool completes | `TOOL_NAME`, `TOOL_INPUT`, `FILE_PATH` |
| `Stop` | Session ends | — |

## Return Codes

| Code | Meaning |
|------|---------|
| `0` | Pass — allow the tool call |
| `2` | Block — prevent the tool call (PreToolUse only) |

---

## Gate Reference

### lint-on-edit

Auto-lint files immediately after Claude edits them. Detects file type and runs the right linter.

**Hook:** `PostToolUse` — triggers on `Edit` and `Write`

**Supported languages:**

| Extension | Linter | Fallback |
|-----------|--------|----------|
| `.js` `.jsx` `.ts` `.tsx` `.mjs` `.cjs` | ESLint | — |
| `.py` | ruff | flake8 |
| `.go` | gofmt | — |
| `.rs` | rustfmt | — |

**Settings snippet:**

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Edit|Write",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/lint-on-edit.sh"
      }]
    }]
  }
}
```

> [!NOTE]
> ESLint only runs if a config file exists (`.eslintrc`, `eslint.config.js`, or `eslint.config.mjs`). No config = no lint.

**What you see:**

Nothing on success. The linter silently fixes the file in place. If the linter is missing, the gate exits cleanly.

---

### test-on-edit

Run the co-located test file after Claude edits a source file. Catches regressions immediately.

**Hook:** `PostToolUse` — triggers on `Edit` and `Write`

**How it finds tests:**

1. Gets the edited file's basename and directory
2. Looks for `<name>.test.<ext>`, `<name>.spec.<ext>`, or `__tests__/<name>.test.<ext>`
3. Runs the first match with Vitest (preferred) or Jest

**Settings snippet:**

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Edit|Write",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/test-on-edit.sh"
      }]
    }]
  }
}
```

> [!TIP]
> The gate skips test files themselves (anything matching `.test.`, `.spec.`, or `__tests__/`) to avoid infinite loops.

**What you see:**

Test output from Vitest or Jest using the dot reporter. Silent if no co-located test file exists.

---

### format-on-edit

Auto-format files after Claude edits them. Tries Biome first (faster), falls back to Prettier.

**Hook:** `PostToolUse` — triggers on `Edit` and `Write`

**Detection order:**

1. Biome — checks for `biome.json` or `biome.jsonc`
2. Prettier — checks for `.prettierrc`, `.prettierrc.json`, `prettier.config.js`, or `prettier.config.mjs`

**Settings snippet:**

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Edit|Write",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/format-on-edit.sh"
      }]
    }]
  }
}
```

> [!NOTE]
> If neither Biome nor Prettier config exists, the gate does nothing.

---

### block-secrets

Block git commits that contain secrets or sensitive files. This is a **PreToolUse** gate — it can prevent the tool call entirely.

**Hook:** `PreToolUse` — triggers on `Bash` (git commit/add only)

**What it checks:**

Pattern matches in staged files:
- `PRIVATE_KEY`, `api_key`, `secret_key`, `password`, `token`, `credential`

Sensitive filenames:
- `.env`, `.env.local`, `.env.production`
- `credentials.json`, `serviceAccountKey.json`
- `*.pem`, `*.key`

**Settings snippet:**

```json
{
  "hooks": {
    "PreToolUse": [{
      "matcher": "Bash",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/block-secrets.sh"
      }]
    }]
  }
}
```

> [!WARNING]
> This gate only scans staged files. It does not scan unstaged changes or untracked files. Always review `git diff --cached` before committing.

**What you see when it fires:**

```text
BLOCKED: Potential secret found in src/config.ts
Secret detection gate blocked this commit. Review staged files.
```

---

### context-injector

Inject project metadata before file-reading operations. Gives Claude context about the project without adding it to CLAUDE.md.

**Hook:** `PreToolUse` — triggers on `Read`, `Grep`, `Glob`

**What it injects:**

| File Detected | Output |
|--------------|--------|
| `package.json` | `Project: <name>` |
| `.nvmrc` | `Node version: <version>` |
| `tsconfig.json` | `TypeScript project` |
| `openspec/` | `OpenSpec project — check openspec/AGENTS.md` |

**Settings snippet:**

```json
{
  "hooks": {
    "PreToolUse": [{
      "matcher": "Read|Grep|Glob",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/context-injector.sh"
      }]
    }]
  }
}
```

---

### notify-complete

Send a desktop notification when a Claude Code session ends. Useful for long-running tasks.

**Hook:** `Stop`

**Platform support:**

| Platform | Method |
|----------|--------|
| macOS | `osascript` (native notification) |
| Linux | `notify-send` |
| All | Terminal bell (`\a`) |

**Settings snippet:**

```json
{
  "hooks": {
    "Stop": [{
      "matcher": "*",
      "hooks": [{
        "type": "command",
        "command": "/path/to/cc-config/gates/notify-complete.sh"
      }]
    }]
  }
}
```

---

## Combining Gates

You can stack multiple gates on the same hook. They run in order.

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          { "type": "command", "command": "/path/to/cc-config/gates/lint-on-edit.sh" },
          { "type": "command", "command": "/path/to/cc-config/gates/format-on-edit.sh" },
          { "type": "command", "command": "/path/to/cc-config/gates/test-on-edit.sh" }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [{ "type": "command", "command": "/path/to/cc-config/gates/block-secrets.sh" }]
      },
      {
        "matcher": "Read|Grep|Glob",
        "hooks": [{ "type": "command", "command": "/path/to/cc-config/gates/context-injector.sh" }]
      }
    ],
    "Stop": [
      {
        "matcher": "*",
        "hooks": [{ "type": "command", "command": "/path/to/cc-config/gates/notify-complete.sh" }]
      }
    ]
  }
}
```

> [!TIP]
> **Recommended order for PostToolUse:** lint → format → test. Lint first catches errors, format cleans up, test verifies.

## Testing Your Gates

Test gates manually by setting environment variables:

```bash
# Test lint-on-edit
TOOL_NAME=Edit FILE_PATH=./src/index.ts ./gates/lint-on-edit.sh

# Test block-secrets (stage a file first)
TOOL_NAME=Bash TOOL_INPUT="git commit -m test" ./gates/block-secrets.sh

# Test notify-complete
./gates/notify-complete.sh
```

## Creating Custom Gates

```bash
#!/bin/bash
# Gate: my-gate
# Hook: PreToolUse | PostToolUse | Stop
set -euo pipefail

# Filter by tool name
if [[ "$TOOL_NAME" != "TargetTool" ]]; then
  exit 0
fi

# Your logic here

# Exit 0 = allow, Exit 2 = block (PreToolUse only)
```

1. Save to `gates/my-gate.sh`
2. Make executable: `chmod +x gates/my-gate.sh`
3. Add to `~/.claude/settings.json` under the appropriate hook
