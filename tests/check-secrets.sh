#!/usr/bin/env bash
set -euo pipefail

source_repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d -t dotfiles-secret-test.XXXXXX)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/scripts"
cp "$source_repo/scripts/check-secrets.sh" "$tmp/scripts/check-secrets.sh"
git -C "$tmp" init -q
git -C "$tmp" add scripts/check-secrets.sh

assert_rejected() {
  local name="$1"
  local key="$2"
  local value="$3"
  printf '%s=%s\n' "$key" "$value" > "$tmp/fixture.env"
  git -C "$tmp" add fixture.env
  if "$tmp/scripts/check-secrets.sh" >/dev/null 2>&1; then
    echo "Secret fixture was not rejected: $name" >&2
    exit 1
  fi
  git -C "$tmp" reset -q fixture.env
  rm -f "$tmp/fixture.env"
}

assert_rejected npm-token NPM_TOKEN abcdefghijklmnop
assert_rejected aws-secret AWS_SECRET_ACCESS_KEY abcdefghijklmnop
assert_rejected private-key PRIVATE_KEY abcdefghijklmnop
assert_rejected github-token TOKEN_PREFIX ghp_abcdefghijklmnopqrstuvwxyz

printf '%s\n' 'PUBLIC_SETTING=${FROM_RUNTIME}' > "$tmp/safe.env"
git -C "$tmp" add safe.env
"$tmp/scripts/check-secrets.sh" >/dev/null

echo 'Secret scanner fixtures passed.'
