{
  description = "Pi Coding Agent - Nix package";
  
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        
        pi-coding-agent = pkgs.stdenvNoCC.mkDerivation {
          pname = "pi-coding-agent";
          version = "0.66.1";
          
          src = pkgs.fetchurl {
            url = "https://registry.npmjs.org/@mariozechner/pi-coding-agent/-/pi-coding-agent-0.66.1.tgz";
            sha256 = lib.fakeSha256;
          };
          
          nativeBuildInputs = [ 
            pkgs.makeWrapper
            pkgs.nodejs_22
          ];
          
          unpackPhase = ''
            tar -xzf $src
          '';
          
          installPhase = ''
            mkdir -p $out
            cp -r package/* $out/
            
            # Create wrapper
            mkdir -p $out/bin
            makeWrapper ${pkgs.nodejs_22}/bin/node $out/bin/pi \
              --add-flags "$out/bin/pi"
            
            ln -s pi $out/bin/pi-coding-agent
          '';
        };
        
      in {
        packages.default = pi-coding-agent;
        apps.default = flake-utils.lib.mkApp { drv = pi-coding-agent; exePath = "/bin/pi"; };
        devShells.default = pkgs.mkShell {
          buildInputs = [ 
            (pkgs.writeShellScriptBin "pi" ''
              exec ${pkgs.nodejs_22}/bin/npx --yes @mariozechner/pi-coding-agent "$@"
            '')
          ];
        };
      });
      
  inputs.lib = nixpkgs.lib;
}
