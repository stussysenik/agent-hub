# Nix shell for pi-coding-agent
# Usage: nix-shell

{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "pi-coding-agent-env";
  
  buildInputs = with pkgs; [
    nodejs_22
    (writeShellScriptBin "pi-coding-agent" ''
      exec ${nodejs_22}/bin/npx @mariozechner/pi-coding-agent "$@"
    '')
  ];
  
  shellHook = ''
    echo "=== Pi Coding Agent Environment ==="
    echo "Node.js: $(node --version)"
    echo "Use: pi-coding-agent [args]"
    echo "Or: npx @mariozechner/pi-coding-agent [args]"
    echo "===================================="
  '';
}
