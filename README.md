# Agent Hub

Central repository for all Agent configurations (MCP, Skills, Providers, etc.).

## Structure

- `configs/`: Application-specific configurations.
  - `opencode/`: configurations for opencode CLI.
  - `gemini/`: configurations for gemini CLI.
- `skills/`: Shared agent skills (React Doctor, etc.).
- `mcp/`: Shared MCP server configurations.

## Setup

To synchronize these configurations with your system, you can symlink them back to their original locations.

Example for opencode:
```bash
ln -sf ~/Desktop/agent-hub/configs/opencode/opencode.json ~/.config/opencode/opencode.json
```

Example for gemini skills:
```bash
ln -sf ~/Desktop/agent-hub/skills/* ~/.agents/skills/
```

