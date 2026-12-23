#!/usr/bin/env bash
# Installs direnv through Nix, then loads the dev shell the way direnv would locally.
set -euo pipefail
nix profile add --inputs-from . nixpkgs#direnv
direnv allow .
direnv export gha >> "$GITHUB_ENV"
