#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
nix flake check "$DIR"
exec sudo darwin-rebuild switch --flake "$DIR#mac-mini"
