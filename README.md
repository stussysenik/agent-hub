# Agent Hub 🤖

**The Single Source of Truth** for all Agent configurations, MCPs, Skills, and Environments. 

Designed for **High-Speed Mobility**: Go from a fresh machine to a fully-equipped Agent environment in seconds.

---

## 🚀 Quick Setup (New Machine)

1.  **Clone the Hub:**
    ```bash
    git clone https://github.com/stussysenik/agent-hub.git ~/Desktop/agent-hub
    ```

2.  **Symlink Key Configs:**
    ```bash
    # OpenCode
    mkdir -p ~/.config/opencode
    ln -sf ~/Desktop/agent-hub/configs/opencode/opencode.json ~/.config/opencode/opencode.json

    # Gemini CLI
    mkdir -p ~/.gemini
    ln -sf ~/Desktop/agent-hub/configs/gemini/settings.json ~/.gemini/settings.json
    ln -sf ~/Desktop/agent-hub/configs/gemini/projects.json ~/.gemini/projects.json

    # Agent Skills
    mkdir -p ~/.agents/skills
    ln -sf ~/Desktop/agent-hub/skills/* ~/.agents/skills/
    ```

3.  **Install Required MCPs:**
    ```bash
    npm install -g @modelcontextprotocol/server-sequential-thinking \
                @modelcontextprotocol/server-brave-search \
                chrome-devtools-mcp@latest
    ```

---

## 🗺️ The Agent Ecosystem (References)

| Component | Location / Repository | Purpose |
| :--- | :--- | :--- |
| **Main Configs** | `stussysenik/agent-hub` | This repository (Configs, Skills, MCPs) |
| **Pi Agent** | `stussysenik/pi-agent-global` | Nix-based Pi Agent environments |
| **Pi Configs** | `~/Desktop/pi-config` | Local Pi Agent project settings |
| **Inference Swarm** | `stussysenik/private-local-inference` | MTS Inference & Nix Flakes |
| **Claude Code** | `stussysenik/cc-config` | Claude Code settings and Gates |
| **Codex** | `stussysenik/codex-claude-config` | Codex templates and sync scripts |
| **Openspec** | `@fission-ai/openspec` | Resilient full-stack rewrite specs |

---

## 🔍 Internet & Dev Tools (MCP)

### 🌎 Search
- **Brave Search:** Configured in `mcpServers.json` with API Key.
- **Exa.ai:** (Recommended) Use `@exa/mcp-server`.
  - *Setup:* `npm install -g @exa/mcp-server`
  - *Env:* `EXA_API_KEY`

### 🛠️ Chrome DevTools
- **Chrome DevTools MCP:** Enabled in both OpenCode and Gemini. 
- *Usage:* Provides direct control over browser instances for debugging and testing.

---

## 📁 Repository Structure

- `configs/`: Standardized JSON/TOML for all CLI agents.
- `skills/`: Reusable agent capabilities (React-Doctor, SwiftUI, etc.).
- `mcp/`: Shared MCP server definitions (`mcpServers.json`).
- `nix/`: Nix flakes for reproducible agent environments.
- `scripts/`: Unified automation and sync scripts.

---

**Last Updated:** Sun Apr 12 17:19:30 CEST 2026

---

## 🎨 Design & Quality Skills

The hub includes specialized skills from **Emil Kowalski** and others to maintain high interaction and visual standards:

### 🛠️ Development Health
- **React Doctor:** Automatic audit for React best practices, hook usage, and performance.
  - *Usage:* `activate_skill react-doctor`

### ✨ Motion & Interaction
- **Emil Design Eng:** Philosophical guidelines on UI polish and invisible details.
- **Design Motion Principles:** Expert motion audits (Emil Kowalski, Jakub Krehel, Jhey Tompkins).
  - *Usage:* `activate_skill design-motion-principles`

### 📐 System Architecture
- **OpenSpec:** Spec-driven development system for resilient full-stack rewrites.
  - *Config:* `configs/openspec/openspec.json`
  - *Commands:* `openspec init`, `openspec change`, `openspec instructions`

---
