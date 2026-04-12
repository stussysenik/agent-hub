# Nix shell for @mariozechner/pi-coding-agent
# Usage: nix-shell pi-shell.nix

{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "pi-coding-agent";
  
  buildInputs = [ 
    pkgs.nodejs_22 
  ];
  
  shellHook = ''
    export PATH="$PATH:"
    echo "=== Pi Coding Agent Shell ==="
    node --version
    echo "Usage: npx --yes @mariozechner/pi-coding-agent"
    echo "Or just: pi"
    echo "=============================="
  '';
}
