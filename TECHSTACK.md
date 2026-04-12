# Technical Stack & Ecosystem 🛠️

The Agent Hub coordinates a diverse range of technologies to provide a unified experience.

## Core Management
- **Version Control**: Git (GitHub Private Repo)
- **Configuration Management**: JSON, TOML, YAML
- **Environment Reproduction**: Nix (Flakes, Shells)
- **Task Automation**: Shell Scripts (Bash/Zsh), Python, Node.js

## Agent CLI Tools
- **Claude Code**: High-performance CLI agent by Anthropic.
- **OpenCode**: Flexible TUI-based agent with multi-provider support.
- **Gemini CLI**: Interactive CLI agent by Google.
- **Pi Agent**: Specialized Nix-based agents.
- **Codex**: Template-driven agent system.
- **OpenSpec**: Spec-driven development orchestrator.

## Model Context Protocol (MCP)
- **Runtime**: Node.js / Bun
- **Servers**:
  - `sequential-thinking`: Reasoning enhancement.
  - `brave-search`: Real-time web search.
  - `chrome-devtools`: Direct browser interaction.
  - `opensrc`: Package source-code context.
  - `portless`: Named localhost proxy.

## Development Environment
- **Terminal**: Ghostty / Termius (SSH)
- **Multiplexer**: Tmux (Achromatic, TrueColor-enabled)
- **Infrastructure**: NixOS (for local inference and swarm setups)
- **Remote**: Private Swarm (MTS Gemma 4 Inference)
