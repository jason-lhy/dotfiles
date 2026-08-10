#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
HOST="mac-mini"

if [[ "$(id -un)" != "jasonliu" ]]; then
  echo "This configuration is for macOS user jasonliu." >&2
  exit 1
fi

if ! command -v nix >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix     | sh -s -- install --no-confirm
  # shellcheck disable=SC1091
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

ln -sfn "$DIR" /Users/jasonliu/.dotfiles

nix flake check "$DIR"
nix build "$DIR#darwinConfigurations.${HOST}.system" --dry-run

NIX_BIN="$(command -v nix)"
sudo "$NIX_BIN" run github:nix-darwin/nix-darwin/nix-darwin-26.05#darwin-rebuild --   switch --flake "$DIR#${HOST}"
