# Simple Nix wrapper for @mariozechner/pi-coding-agent
# Usage:
#   Enter shell: nix-shell pi-simple.nix
#   Then run: pi
#
#   Or install: nix profile install --file pi-simple.nix

{ pkgs ? import <nixpkgs> {} }:

pkgs.writeShellScriptBin "pi" ''
  set -e
  export HOME="''${HOME:-$TMPDIR}"
  exec ${pkgs.nodejs_22}/bin/npx --yes @mariozechner/pi-coding-agent "$@"
''
