#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' '# macOS development environment audit' ''
printf '%s\n' '## Platform'
printf -- '- Architecture: `%s`\n' "$(uname -m)"
printf -- '- Host: `%s`\n\n' "$(scutil --get LocalHostName 2>/dev/null || hostname -s)"

printf '%s\n' '## Homebrew formulae (top-level)'
brew leaves | LC_ALL=C sort | while IFS= read -r item; do printf -- '- `%s`\n' "$item"; done
printf '\n%s\n' '## Homebrew casks'
brew list --cask | LC_ALL=C sort | while IFS= read -r item; do printf -- '- `%s`\n' "$item"; done
printf '\n%s\n' '## Homebrew taps'
brew tap | LC_ALL=C sort | while IFS= read -r item; do printf -- '- `%s`\n' "$item"; done

printf '\n%s\n' '## mise tools'
mise ls 2>/dev/null | sed 's/^/    /'
