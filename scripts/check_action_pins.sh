#!/usr/bin/env sh
# Fails if any GitHub Action is referenced by a tag or branch instead of a
# full 40-character commit SHA. Local actions (./path) are allowed.
set -eu

dir="${1:-.github/workflows}"
[ -d "$dir" ] || exit 0

bad=$(grep -RnE '^[[:space:]-]*uses:[[:space:]]*' "$dir" \
  | grep -vE 'uses:[[:space:]]*\./' \
  | grep -vE 'uses:[[:space:]]*[^@[:space:]]+@[0-9a-f]{40}([[:space:]]|$)' || true)

if [ -n "$bad" ]; then
  echo "Actions must be pinned to a full commit SHA:" >&2
  echo "$bad" >&2
  exit 1
fi
echo "action pins: ok"
