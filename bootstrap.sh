#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
HOST="mac-mini"
NIX_BIN="/nix/var/nix/profiles/default/bin/nix"
PKG_URL="https://install.determinate.systems/determinate-pkg/stable/Universal"
PKG_PATH="/Users/jasonliu/Downloads/Determinate-Nix.pkg"

if [[ "$(id -un)" != "jasonliu" ]]; then
  echo "This configuration is for macOS user jasonliu." >&2
  exit 1
fi

if [[ ! -x "$NIX_BIN" ]]; then
  echo "Determinate Nix is not installed. Downloading its signed macOS package..."
  curl --proto '=https' --tlsv1.2 -fL "$PKG_URL" -o "$PKG_PATH"
  signature="$(pkgutil --check-signature "$PKG_PATH")"
  printf '%s\n' "$signature"
  if [[ "$signature" != *"Developer ID Installer: Determinate Systems, Inc. (X3JQ4VPJZ6)"* ]] ||
     [[ "$signature" != *"Notarization: trusted by the Apple notary service"* ]]; then
    echo "Determinate package signature or notarization check failed." >&2
    exit 1
  fi
  open "$PKG_PATH"
  echo "Complete the native installer, then run ./bootstrap.sh again."
  exit 2
fi

# Make Nix available to child processes in shells opened before installation.
# shellcheck disable=SC1091
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

ln -sfn "$DIR" /Users/jasonliu/.dotfiles

"$NIX_BIN" flake check "$DIR"
"$NIX_BIN" build "$DIR#darwinConfigurations.${HOST}.system" --dry-run

sudo "$NIX_BIN" run \
  github:nix-darwin/nix-darwin/nix-darwin-26.05#darwin-rebuild -- \
  switch --flake "$DIR#${HOST}"
