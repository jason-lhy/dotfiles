# Jason's macOS development environment

Public, declarative configuration for one Apple Silicon Mac, built with nix-darwin, Home Manager, nix-homebrew, and mise.

## Policy

- Nix/Home Manager owns portable development tools when practical.
- Homebrew owns GUI apps and packages that are unavailable or unsuitable in Nix.
- mise owns language and project runtime versions.
- Credentials, sessions, caches, machine-local auth, and Hermes runtime state remain local.
- Homebrew cleanup is disabled during migration.

## Current adoption stage

This branch is a non-destructive foundation. The Homebrew lists mirror the existing machine so activation does not remove software. Home Manager initially adds only `jq`, `mise`, and a minimal zsh configuration that activates mise.

## Validate without applying

```sh
bash -n bootstrap.sh rebuild.sh scripts/*.sh tests/*.sh
./tests/check-secrets.sh
git diff --check
nix flake check --no-build
nix build .#darwinConfigurations.mac-mini.system --dry-run
```

## First application

Review the diff and Homebrew inventory first, then run:

```sh
./bootstrap.sh
```

The existing `.zshrc` is backed up with the `.hm-backup` suffix when Home Manager first takes ownership.

## Later rebuilds

```sh
./rebuild.sh
```

## Upstream

This repository started as a fork of `kunchenguid/dotfiles`. The `upstream` remote is retained for selective review; upstream personal policy is not merged blindly.
