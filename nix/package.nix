# Alternative: Use node2nix or npmlock2nix for better compatibility
# Quick setup script for pi-coding-agent

{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "pi-coding-agent-wrapper";
  
  nativeBuildInputs = [ pkgs.makeWrapper ];
  propagatedBuildInputs = [ pkgs.nodejs_22 ];
  
  dontUnpack = true;
  
  installPhase = ''
    mkdir -p $out/bin
    makeWrapper ${pkgs.nodejs_22}/bin/npx $out/bin/pi-coding-agent \
      --argv0 pi-coding-agent \
      --add-flags "@mariozechner/pi-coding-agent"
  '';
}
