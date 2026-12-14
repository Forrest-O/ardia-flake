#!/usr/bin/env bash
set -euo pipefail
nix run github:Mic92/nix-update -- --flake --use-github-releases default
