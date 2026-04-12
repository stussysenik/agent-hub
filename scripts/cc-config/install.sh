#!/bin/bash
#
# cc-config — Programmable Prompt Harness for Claude Code
# Gum-powered TUI installer
#
# Interactive:
#   ./install.sh
#
# Non-interactive:
#   ./install.sh --all
#   ./install.sh --claude-md --layers core,workflow,solid
#   ./install.sh --gates lint-on-edit,format-on-edit
#   ./install.sh --preset autonomous
#   ./install.sh --skills
#   ./install.sh --commands
#   ./install.sh --diagrams
#

set -euo pipefail

CC_CONFIG_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
COMMANDS_DIR="$CLAUDE_DIR/commands"
SKILLS_DIR="$CLAUDE_DIR/skills"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"

# ─── Colors (fallback if gum unavailable) ───

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

# ─── Gum Installation ───

ensure_gum() {
  if command -v gum &>/dev/null; then
    return 0
  fi

  echo -e "${YELLOW}gum not found — installing...${RESET}"
  if command -v brew &>/dev/null; then
    brew install gum
  elif command -v go &>/dev/null; then
    go install github.com/charmbracelet/gum@latest
  else
    echo -e "${RED}Cannot install gum. Install manually: https://github.com/charmbracelet/gum${RESET}"
    echo "Or install Homebrew first: https://brew.sh"
    exit 1
  fi
}

# ─── Helpers ───

header() {
  if command -v gum &>/dev/null; then
    gum style \
      --border double \
      --border-foreground 212 \
      --padding "1 3" \
      --margin "1 0" \
      --align center \
      --bold \
      "cc-config" \
      "Programmable Prompt Harness for Claude Code"
  else
    echo ""
    echo -e "${BOLD}╔══════════════════════════════════════════════════╗${RESET}"
    echo -e "${BOLD}║          cc-config                               ║${RESET}"
    echo -e "${BOLD}║  Programmable Prompt Harness for Claude Code     ║${RESET}"
    echo -e "${BOLD}╚══════════════════════════════════════════════════╝${RESET}"
    echo ""
  fi
}

success() {
  if command -v gum &>/dev/null; then
    gum style --foreground 212 "  ✓ $1"
  else
    echo -e "  ${GREEN}✓${RESET} $1"
  fi
}

info() {
  if command -v gum &>/dev/null; then
    gum style --foreground 244 "  $1"
  else
    echo -e "  ${DIM}$1${RESET}"
  fi
}

warn() {
  if command -v gum &>/dev/null; then
    gum style --foreground 214 "  ! $1"
  else
    echo -e "  ${YELLOW}!${RESET} $1"
  fi
}

spin() {
  local title="$1"
  shift
  if command -v gum &>/dev/null; then
    gum spin --spinner dot --title "$title" -- "$@"
  else
    echo -n "  $title... "
    "$@" &>/dev/null
    echo "done"
  fi
}

# ─── Install Functions ───

install_commands() {
  mkdir -p "$COMMANDS_DIR"
  local count=0
  for cmd in "$CC_CONFIG_DIR/commands/"*.md; do
    [ -f "$cmd" ] || continue
    cp "$cmd" "$COMMANDS_DIR/"
    count=$((count + 1))
  done
  success "Installed $count slash commands to $COMMANDS_DIR"
}

install_claude_md() {
  local layers=("$@")

  if [ ${#layers[@]} -eq 0 ]; then
    # Default: all layers
    chmod +x "$CC_CONFIG_DIR/claude-md/assemble.sh"
    "$CC_CONFIG_DIR/claude-md/assemble.sh"
  else
    chmod +x "$CC_CONFIG_DIR/claude-md/assemble.sh"
    "$CC_CONFIG_DIR/claude-md/assemble.sh" "${layers[@]}"
  fi

  # Copy assembled output to home
  if [ -f "$CC_CONFIG_DIR/claude-md/CLAUDE.md" ]; then
    cp "$CC_CONFIG_DIR/claude-md/CLAUDE.md" "$HOME/CLAUDE.md"
    success "Assembled CLAUDE.md → ~/CLAUDE.md"
  fi
}

install_gates() {
  local gates=("$@")
  mkdir -p "$CLAUDE_DIR"

  # Make gates executable
  for gate in "${gates[@]}"; do
    local gate_file="$CC_CONFIG_DIR/gates/$gate.sh"
    if [ -f "$gate_file" ]; then
      chmod +x "$gate_file"
      success "Gate ready: $gate"
    else
      warn "Gate not found: $gate"
    fi
  done

  # Show instructions (don't auto-modify settings.json — too risky)
  echo ""
  info "Add gates to ~/.claude/settings.json hooks manually:"
  info "See gates/README.md for examples"
}

install_skills() {
  mkdir -p "$SKILLS_DIR"

  for skill_dir in "$CC_CONFIG_DIR/skills/"*/; do
    [ -d "$skill_dir" ] || continue
    local name=$(basename "$skill_dir")
    cp -r "$skill_dir" "$SKILLS_DIR/$name"
    success "Skill installed: $name"
  done
}

install_preset() {
  local preset="$1"
  local preset_file="$CC_CONFIG_DIR/settings/$preset.json"

  if [ ! -f "$preset_file" ]; then
    warn "Preset not found: $preset"
    return 1
  fi

  if [ -f "$SETTINGS_FILE" ]; then
    local backup="$SETTINGS_FILE.backup.$(date +%s)"
    cp "$SETTINGS_FILE" "$backup"
    info "Backed up existing settings → $backup"
  fi

  # Merge preset with existing settings using python
  if [ -f "$SETTINGS_FILE" ]; then
    python3 -c "
import json, sys

with open('$SETTINGS_FILE') as f:
    existing = json.load(f)
with open('$preset_file') as f:
    preset = json.load(f)

# Deep merge: preset values override existing
def merge(base, override):
    for k, v in override.items():
        if k in base and isinstance(base[k], dict) and isinstance(v, dict):
            merge(base[k], v)
        else:
            base[k] = v
    return base

merged = merge(existing, preset)

with open('$SETTINGS_FILE', 'w') as f:
    json.dump(merged, f, indent=2)
" 2>/dev/null || cp "$preset_file" "$SETTINGS_FILE"
  else
    cp "$preset_file" "$SETTINGS_FILE"
  fi

  success "Settings preset applied: $preset"
}

install_diagrams() {
  info "Diagram fixtures: $CC_CONFIG_DIR/diagrams/fixtures/ ($(ls "$CC_CONFIG_DIR/diagrams/fixtures/"*.mmd 2>/dev/null | wc -l | tr -d ' ') files)"
  info "Diagram templates: $CC_CONFIG_DIR/diagrams/templates/ ($(ls "$CC_CONFIG_DIR/diagrams/templates/"*.md 2>/dev/null | wc -l | tr -d ' ') files)"
  success "Diagrams available at $CC_CONFIG_DIR/diagrams/"
}

install_analytics() {
  if [ -f "$CC_CONFIG_DIR/sync-native-logs.py" ]; then
    spin "Syncing activity logs" python3 "$CC_CONFIG_DIR/sync-native-logs.py" --reset 2>/dev/null || true
    success "Analytics synced"
  else
    info "Analytics scripts not found — skipping"
  fi
}

# ─── Non-Interactive Mode ───

run_noninteractive() {
  header

  local install_all=false
  local install_claude_md_flag=false
  local install_commands_flag=false
  local install_skills_flag=false
  local install_diagrams_flag=false
  local install_analytics_flag=false
  local layers_csv=""
  local gates_csv=""
  local preset=""

  while [[ $# -gt 0 ]]; do
    case "$1" in
      --all)
        install_all=true
        shift
        ;;
      --claude-md)
        install_claude_md_flag=true
        shift
        ;;
      --layers)
        layers_csv="$2"
        shift 2
        ;;
      --gates)
        gates_csv="$2"
        shift 2
        ;;
      --preset)
        preset="$2"
        shift 2
        ;;
      --skills)
        install_skills_flag=true
        shift
        ;;
      --commands)
        install_commands_flag=true
        shift
        ;;
      --diagrams)
        install_diagrams_flag=true
        shift
        ;;
      --analytics)
        install_analytics_flag=true
        shift
        ;;
      *)
        warn "Unknown option: $1"
        shift
        ;;
    esac
  done

  if $install_all; then
    echo -e "\n${BOLD}Installing everything...${RESET}\n"
    install_commands
    install_claude_md
    install_gates lint-on-edit test-on-edit format-on-edit block-secrets context-injector notify-complete
    install_skills
    install_preset default
    install_diagrams
    install_analytics
  else
    if $install_commands_flag; then
      install_commands
    fi

    if $install_claude_md_flag || [ -n "$layers_csv" ]; then
      if [ -n "$layers_csv" ]; then
        IFS=',' read -ra LAYER_ARRAY <<< "$layers_csv"
        install_claude_md "${LAYER_ARRAY[@]}"
      else
        install_claude_md
      fi
    fi

    if [ -n "$gates_csv" ]; then
      IFS=',' read -ra GATE_ARRAY <<< "$gates_csv"
      install_gates "${GATE_ARRAY[@]}"
    fi

    if $install_skills_flag; then
      install_skills
    fi

    if [ -n "$preset" ]; then
      install_preset "$preset"
    fi

    if $install_diagrams_flag; then
      install_diagrams
    fi

    if $install_analytics_flag; then
      install_analytics
    fi
  fi

  echo ""
  success "Installation complete!"
}

# ─── Interactive TUI Mode ───

run_interactive() {
  ensure_gum
  header

  # Component picker
  echo ""
  COMPONENTS=$(gum choose --no-limit --height 10 \
    --header "Select components to install:" \
    "Commands       (slash commands: /summary, /stats, etc.)" \
    "CLAUDE.md      (composable prompt layers)" \
    "Gates          (lifecycle hook scripts)" \
    "Skills         (on-demand intelligence)" \
    "Settings       (permission presets)" \
    "Diagrams       (18 Mermaid templates + fixtures)" \
    "Analytics      (activity log sync)")

  # ── Commands ──
  if echo "$COMPONENTS" | grep -q "Commands"; then
    echo ""
    gum style --bold --foreground 212 "Commands"
    install_commands
  fi

  # ── CLAUDE.md Layers ──
  if echo "$COMPONENTS" | grep -q "CLAUDE.md"; then
    echo ""
    gum style --bold --foreground 212 "CLAUDE.md Layers"

    SELECTED_LAYERS=$(gum choose --no-limit --height 16 \
      --header "Select layers to include:" \
      --selected "core,mcp-tools,code-quality,workflow" \
      "core                        (Ralph autonomous loop)" \
      "mcp-tools                   (chrome-devtools, brave-search)" \
      "code-quality                (linting, types, testing standards)" \
      "code-quality-tools          (Prettier, Husky, ESLint, Biome)" \
      "workflow                    (spec-first, TDD, small commits)" \
      "testing                     (Playwright, Cypress, Maestro)" \
      "documentation               (VitePress, Astro, JSDoc)" \
      "diagrams                    (18-type Mermaid mapping table)" \
      "project-detection           (openspec, package.json detection)" \
      "principles-solid            (SOLID + Clean Architecture)" \
      "principles-simplicity       (KISS / DRY / YAGNI)" \
      "principles-patterns         (GoF Design Patterns)" \
      "principles-parallel         (agent parallelism + SRP)")

    # Extract layer names (first word of each line)
    LAYER_NAMES=()
    while IFS= read -r line; do
      name=$(echo "$line" | awk '{print $1}')
      LAYER_NAMES+=("$name")
    done <<< "$SELECTED_LAYERS"

    if [ ${#LAYER_NAMES[@]} -gt 0 ]; then
      install_claude_md "${LAYER_NAMES[@]}"
    fi
  fi

  # ── Gates ──
  if echo "$COMPONENTS" | grep -q "Gates"; then
    echo ""
    gum style --bold --foreground 212 "Gates"

    SELECTED_GATES=$(gum choose --no-limit --height 9 \
      --header "Select gates to install:" \
      "lint-on-edit     (auto-lint after edits)" \
      "test-on-edit     (run tests after edits)" \
      "format-on-edit   (Prettier/Biome after edits)" \
      "block-secrets    (block commits with secrets)" \
      "context-injector (inject project context)" \
      "notify-complete  (desktop notification on stop)")

    GATE_NAMES=()
    while IFS= read -r line; do
      name=$(echo "$line" | awk '{print $1}')
      GATE_NAMES+=("$name")
    done <<< "$SELECTED_GATES"

    if [ ${#GATE_NAMES[@]} -gt 0 ]; then
      install_gates "${GATE_NAMES[@]}"
    fi
  fi

  # ── Skills ──
  if echo "$COMPONENTS" | grep -q "Skills"; then
    echo ""
    gum style --bold --foreground 212 "Skills"
    install_skills
  fi

  # ── Settings ──
  if echo "$COMPONENTS" | grep -q "Settings"; then
    echo ""
    gum style --bold --foreground 212 "Settings Preset"

    PRESET=$(gum choose --height 6 \
      --header "Select a settings preset:" \
      "default      (MCP servers + basic permissions)" \
      "autonomous   (Ralph mode — broad permissions)" \
      "minimal      (CI/headless — no hooks, no MCP)")

    PRESET_NAME=$(echo "$PRESET" | awk '{print $1}')
    install_preset "$PRESET_NAME"
  fi

  # ── Diagrams ──
  if echo "$COMPONENTS" | grep -q "Diagrams"; then
    echo ""
    gum style --bold --foreground 212 "Diagrams"
    install_diagrams
  fi

  # ── Analytics ──
  if echo "$COMPONENTS" | grep -q "Analytics"; then
    echo ""
    gum style --bold --foreground 212 "Analytics"
    install_analytics
  fi

  # ── Summary ──
  echo ""
  gum style \
    --border rounded \
    --border-foreground 212 \
    --padding "1 2" \
    --margin "1 0" \
    --bold \
    "Installation complete!"

  echo ""
  info "Run 'claude' to start Claude Code with your new configuration."
  info "Run './install.sh --all' for non-interactive full install."
  echo ""
}

# ─── Main ───

if [ $# -gt 0 ]; then
  run_noninteractive "$@"
else
  run_interactive
fi
