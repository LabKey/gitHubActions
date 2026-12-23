#!/usr/bin/env bash

if [ -z "$GITHUB_TOKEN" ]; then
  echo "GITHUB_TOKEN is not defined." >&2
  exit 1
fi

if [ -z "$GITHUB_WORKSPACE" ]; then
  echo "GITHUB_WORKSPACE is not available." >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$GITHUB_WORKSPACE" || exit 1

exec "${SCRIPT_DIR}/branch_release.sh" "$@"
