#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
HOST="mac-mini"

if [[ "$(id -un)" != "jasonliu" ]]; then
  echo "This configuration is for macOS user jasonliu." >&2
  exit 1
fi

if ! command -v nix >/dev/null 2>&1; then
  installer="$(mktemp -t determinate-nix-installer.XXXXXX)"
  trap 'rm -f "$installer"' EXIT
  curl --proto '=https' --tlsv1.2 -sSfL \
    https://install.determinate.systems/nix \
    -o "$installer"
  sh "$installer" install --no-confirm
  # shellcheck disable=SC1091
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

ln -sfn "$DIR" /Users/jasonliu/.dotfiles

nix flake check "$DIR"
nix build "$DIR#darwinConfigurations.${HOST}.system" --dry-run

NIX_BIN="/nix/var/nix/profiles/default/bin/nix"
if [[ ! -x "$NIX_BIN" ]]; then
  echo "Expected Nix executable not found at $NIX_BIN" >&2
  exit 1
fi
sudo /nix/var/nix/profiles/default/bin/nix run \
  github:nix-darwin/nix-darwin/nix-darwin-26.05#darwin-rebuild -- \
  switch --flake "$DIR#${HOST}"
