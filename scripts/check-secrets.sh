#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$repo"

# Scan tracked text for common credential assignments and token prefixes.
pattern='(API_KEY|ACCESS_TOKEN|AUTH_TOKEN|CLIENT_SECRET|PASSWORD)[[:space:]]*=[[:space:]]*[^$<{[:space:]]{8,}|(sk|ghp|github_pat|ops)_[A-Za-z0-9_-]{16,}'
if git grep -IEn "$pattern" -- . ':!scripts/check-secrets.sh'; then
  echo 'Potential secret found in tracked files.' >&2
  exit 1
fi

echo 'Secret pattern scan passed.'
