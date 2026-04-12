# Proper Nix derivation for @mariozechner/pi-coding-agent
# Install: nix profile install --file pi-coding-agent.nix
# Remove:  nix profile remove pi-coding-agent

{ pkgs ? import <nixpkgs> {} }:

pkgs.buildNpmPackage rec {
  pname = "pi-coding-agent";
  version = "0.66.1";
  
  src = pkgs.fetchurl {
    url = "https://registry.npmjs.org/@mariozechner/pi-coding-agent/-/pi-coding-agent-${version}.tgz";
    hash = "sha256-0psaijkmrqi581aalffw56zn5pp94hfmq38mpv63rg0pwhfffhfc=";
  };
  
  npmDepsHash = pkgs.lib.fakeSha256;
  
  dontNpmBuild = true;
  
  meta = {
    description = "Coding agent CLI with read, bash, edit, write tools and session management";
    homepage = "https://github.com/badlogic/pi-mono";
    license = "MIT";
    mainProgram = "pi";
  };
}
