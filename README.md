# Agent Hub 🤖

**The Single Source of Truth** for all Agent configurations, MCPs, Skills, and Environments. 

Designed for **High-Speed Mobility**: Go from a fresh machine to a fully-equipped Agent environment in seconds.

---

## 🧠 Concepts: MCPs vs. Skills vs. CLI

Understanding your toolkit:

| Concept | What it is | When to use it |
| :--- | :--- | :--- |
| **MCP (Protocol)** | **Standardized Data Bridge.** Connects agents to external data/tools (Brave, DevTools, DBs). | When the agent needs **access** to specific APIs or system capabilities. |
| **Skills (Prompt-based)** | **Expert Knowledge & Patterns.** Custom instructions/workflows (React-Doctor, SwiftUI-Pro). | When the agent needs **domain expertise** or a specific "way of working." |
| **MCP + Skills** | **The Power Combo.** Knowledge (Skill) + Real-world action (MCP). | Example: Using `react-doctor` (Skill) + `chrome-devtools` (MCP) to audit a live site. |
| **CLI / Shell** | **Direct Control.** Running commands manually in the terminal. | When you know exactly what to do and need **immediate execution** without LLM reasoning. |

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

    # Claude Code
    ln -sf ~/Desktop/agent-hub/configs/claude-code/claude-code.json ~/.claude.json

    # Pi Agent
    mkdir -p ~/.pi
    ln -sf ~/Desktop/agent-hub/configs/pi/pi-config.settings.json ~/.pi/settings.json

    # Codex
    mkdir -p ~/.codex
    ln -sf ~/Desktop/agent-hub/configs/codex/codex-config.toml ~/.codex/config.toml

    # Agent Skills
    mkdir -p ~/.agents/skills
    ln -sf ~/Desktop/agent-hub/skills/* ~/.agents/skills/
    ```

3.  **Install Required Tools:**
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
| **Main Configs** | `stussysenik/agent-hub` | This repository (Configs, Skills, MCPs) |
| **Pi Agent** | `stussysenik/pi-agent-global` | Nix-based Pi Agent environments |
| **Inference Swarm** | `stussysenik/private-local-inference` | MTS Inference & Nix Flakes |
| **Claude Code** | `stussysenik/cc-config` | Claude Code settings and Gates |
| **Codex** | `stussysenik/codex-claude-config` | Codex templates and sync scripts |
| **Openspec** | `@fission-ai/openspec` | Resilient full-stack rewrite specs |

---

## 🔍 Tools & MCPs

### 🌎 Internet & Search
- **Brave Search:** Configured in `mcpServers.json` with API Key.
- **Exa.ai:** (Recommended) Use `@exa/mcp-server`.
- **OpenSrc:** Fetch package source for deep context. (`npx opensrc mcp`)

### 🛠️ Developer Experience
- **Portless:** Local development proxy (`named.localhost` URLs).
- **Chrome DevTools MCP:** Universal debugging bridge.
- **Sequential Thinking:** Universal reasoning standard for all agents.

---

## 🎨 Design & Quality Skills

The hub includes specialized skills to maintain high standards:

### 🛠️ Development Health
- **React Doctor:** Automatic audit for React best practices and performance.
  - *Usage:* `activate_skill react-doctor`

### ✨ Motion & Interaction
- **Emil Design Eng:** UI polish and invisible details.
- **Design Motion Principles:** Expert motion audits (Emil Kowalski, Jhey Tompkins).
  - *Usage:* `activate_skill design-motion-principles`

### 📐 System Architecture
- **OpenSpec:** Spec-driven development system for full-stack rewrites.

---

**Last Updated:** Sun Apr 12 17:31:42 CEST 2026

---

## 🖥️ Runtime & Terminal (tmux + Termius)

To avoid formatting issues, "infinite scroll" loops, and lost agent processes, always run your agents inside **tmux**.

### 🛠️ Tmux Optimization
We use a specialized `.tmux.conf` optimized for high-volume agent output and **Termius** compatibility.

1.  **Link the config:**
    ```bash
    ln -sf ~/Desktop/agent-hub/configs/tmux/.tmux.conf ~/.tmux.conf
    ```
2.  **Key Fixes Applied:**
    - **TrueColor Support:** Enables proper syntax highlighting for `react-doctor` and `design-motion-principles`.
    - **Scroll Fix:** Disables alternate-screen scroll-lock (`smcup@`) to prevent "infinite scroll positions" in Termius.
    - **Mouse Mode:** Essential for natural scrolling through long agent thought-chains.

### ⚡ Workflow
- **Start session:** `tmux new -s agents`
- **Detach:** `Ctrl+b, d`
- **Reattach:** `tmux attach -t agents` (Great for switching computers via Termius).

---

---

## 🌈 Color Science & Calibration (dcal)

The hub incorporates professional display calibration standards from **dcal**:

- **Principles:** Achromatic UI design per **SMPTE ST 2080-3** to prevent color perception bias.
- **Math:** Bradford transforms, CIEDE2000 Delta-E, and industry-standard Transfer Functions (sRGB, BT.1886, PQ).
- **Knowledge Base:** `knowledge/color-science/dcal-principles.md`

---
