# Agent Hub 🤖

**The Standard Operating Environment for AI-Native Engineering.**

[![Vision](https://img.shields.io/badge/Vision-Autonomous_Agent_OS-blueviolet)](VISION.md)
[![Stack](https://img.shields.io/badge/Stack-Multi--Agent_Ecosystem-blue)](TECHSTACK.md)

---

## 📖 Table of Contents
1. [Concepts](#-concepts-mcps-vs-skills-vs-cli)
2. [Quick Setup](#-quick-setup-new-machine)
3. [Ecosystem Map](#-the-agent-ecosystem-references)
4. [MCP Configuration](#-tools--mcps)
5. [Agent Skills](#-design--quality-skills)
6. [Color Science](#-color-science--calibration-dcal)
7. [Terminal Optimization](#-runtime--terminal-tmux--termius)

---

## 🧠 Concepts: MCPs vs. Skills vs. CLI

| Concept | What it is | When to use it |
| :--- | :--- | :--- |
| **MCP (Protocol)** | **Standardized Data Bridge.** Connects agents to external tools (Brave, DevTools, DBs). | When the agent needs **access** to specific APIs or system capabilities. |
| **Skills (Prompt-based)** | **Expert Knowledge & Patterns.** Custom instructions/workflows (React-Doctor, SwiftUI-Pro). | When the agent needs **domain expertise** or a specific "way of working." |
| **MCP + Skills** | **The Power Combo.** Knowledge (Skill) + Real-world action (MCP). | Example: Using `react-doctor` (Skill) + `chrome-devtools` (MCP) to audit a live site. |
| **CLI / Shell** | **Direct Control.** Running commands manually in the terminal. | When you know exactly what to do and need **immediate execution**. |

---

## 🚀 Quick Setup (New Machine)

### 1. Initialize
```bash
git clone https://github.com/stussysenik/agent-hub.git ~/Desktop/agent-hub
cd ~/Desktop/agent-hub
```

### 2. Symlink Configs
```bash
# Run the core setup
mkdir -p ~/.config/opencode ~/.gemini ~/.agents/skills ~/.pi ~/.codex ~/.config/openspec

ln -sf ~/Desktop/agent-hub/configs/opencode/opencode.json ~/.config/opencode/opencode.json
ln -sf ~/Desktop/agent-hub/configs/gemini/settings.json ~/.gemini/settings.json
ln -sf ~/Desktop/agent-hub/configs/claude-code/claude-code.json ~/.claude.json
ln -sf ~/Desktop/agent-hub/configs/pi/pi-config.settings.json ~/.pi/settings.json
ln -sf ~/Desktop/agent-hub/configs/codex/codex-config.toml ~/.codex/config.toml
ln -sf ~/Desktop/agent-hub/configs/openspec/openspec.json ~/.config/openspec/config.json
ln -sf ~/Desktop/agent-hub/configs/tmux/.tmux.conf ~/.tmux.conf
ln -sf ~/Desktop/agent-hub/skills/* ~/.agents/skills/
```

### 3. Global Dependencies
```bash
npm install -g portless opensrc \
                @modelcontextprotocol/server-sequential-thinking \
                @modelcontextprotocol/server-brave-search \
                chrome-devtools-mcp@latest
```

---

## 🗺️ The Agent Ecosystem (References)

| Component | Location / Repository | Purpose |
| :--- | :--- | :--- |
| **Main Configs** | `stussysenik/agent-hub` | Central Configs, Skills, MCPs |
| **Pi Agent** | `stussysenik/pi-agent-global` | Nix-based Pi Agent environments |
| **Inference Swarm** | `stussysenik/private-local-inference` | MTS Inference & Nix Flakes |
| **Claude Code** | `stussysenik/cc-config` | Claude Code settings and Gates |
| **Openspec** | `@fission-ai/openspec` | Resilient full-stack rewrite specs |

---

## 🔍 Tools & MCPs

### 🌎 Search & Context
- **Brave Search:** Configured in `mcpServers.json` with API Key.
- **Exa.ai:** (Recommended) High-precision AI search server.
- **OpenSrc:** Fetch package source for deep context. (`npx opensrc mcp`)

### 🛠️ Developer Experience
- **Portless:** Local development proxy (`named.localhost` URLs).
- **Chrome DevTools MCP:** Universal debugging bridge.
- **Sequential Thinking:** **Universal Reasoning Standard** for all agents.

---

## 🎨 Design & Quality Skills

### 🛠️ Development Health
- **React Doctor:** Automatic audit for React best practices.
- **OpenSpec:** Spec-driven development system.

### ✨ Motion & Interaction
- **Emil Design Eng:** UI polish and invisible details.
- **Design Motion Principles:** Expert motion audits (Emil Kowalski, Jhey Tompkins).

---

## 🌈 Color Science & Calibration (dcal)

The hub incorporates professional display standards from **dcal**:
- **Principles:** Achromatic UI design per **SMPTE ST 2080-3**.
- **Math:** Bradford transforms, CIEDE2000, and Transfer Functions (Rec.709, PQ, HLG).
- **Knowledge:** `knowledge/color-science/dcal-principles.md`

---

## 🖥️ Runtime & Terminal (tmux + Termius)

Always run agents inside **tmux** to avoid formatting issues and "infinite scroll" loops.

### 🛠️ Tmux Optimization
1.  **Link config:** `ln -sf ~/Desktop/agent-hub/configs/tmux/.tmux.conf ~/.tmux.conf`
2.  **Key Fixes:**
    - **TrueColor:** Proper diagnostic rendering.
    - **Scroll Fix:** Disables alternate-screen scroll-lock (`smcup@`).
    - **Mouse Mode:** Natural scrolling in Termius.

---

**Last Updated:** Sun Apr 12 17:56:10 CEST 2026
