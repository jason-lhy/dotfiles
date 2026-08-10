# Project notes for agents

- This is Jason's public, single-host macOS configuration. Never commit credentials, auth state, sessions, caches, or private Hermes configuration.
- Package policy is Nix/Home Manager first. Use Homebrew for casks and packages that are unavailable or materially unsuitable in Nix.
- Homebrew cleanup must remain disabled during migration. Do not introduce `cleanup = "zap"`.
- Ghostty is the terminal. mise owns project/runtime versions.
- Keep zsh minimal: preserve mise activation and add features only for demonstrated needs.
- Run `tests/check-secrets.sh`, `gitleaks git --redact .` when available, shell syntax checks, `git diff --check`, and both Nix validation commands from the README before pushing.
