{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-darwin" ];
      perSystem = { pkgs, ... }:
        let
          # Not on cache.nixos.org, so a rebuild is visible in the logs.
          custom = name: pkgs.runCommand name { } ''
            sleep 5
            mkdir -p $out/bin
            printf '#!/bin/sh\necho ${name} ok\n' > $out/bin/${name}
            chmod +x $out/bin/${name}
          '';
        in
        {
          devShells.ci = pkgs.mkShellNoCC {
            packages = [
              pkgs.biome
              pkgs.clang-tools
              pkgs.fd
              pkgs.ffmpeg-headless
              pkgs.gh
              pkgs.jq
              pkgs.just
              pkgs.nodejs_24
              pkgs.prek
              pkgs.python314
              pkgs.ripgrep
              pkgs.rsync
              pkgs.unzip
              pkgs.uv
              (custom "custom-one")
              (custom "custom-two")
              (custom "custom-three")
            ];
          };
        };
    };
}
