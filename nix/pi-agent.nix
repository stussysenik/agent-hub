# Nix expression for @mariozechner/pi-coding-agent
# Usage:
#   Install: nix profile install --file pi-agent.nix
#   Remove:  nix profile remove pi-coding-agent

{ pkgs ? import <nixpkgs> {} }:

pkgs.writeShellScriptBin "pi" ''
  exec ${pkgs.lib.getExe pkgs.nodejs_22} ${pkgs.nodejs_22}/lib/node_modules/npm/bin/npx-cli.js --yes @mariozechner/pi-coding-agent@0.66.1 "$@"
''
