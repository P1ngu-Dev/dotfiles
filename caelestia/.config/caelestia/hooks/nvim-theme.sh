#!/usr/bin/env bash
set -euo pipefail

scheme_file="${XDG_STATE_HOME:-$HOME/.local/state}/caelestia/scheme.json"

if [[ ! -f "$scheme_file" ]]; then
  exit 0
fi

for server in /tmp/nvim.*; do
  if [[ -S "$server" ]]; then
    nvim --server "$server" --remote-send ':CaelestiaReload<CR>' 2>/dev/null || true
  fi
done

for pipe in "${XDG_RUNTIME_DIR:-/tmp}"/nvim.*; do
  if [[ -p "$pipe" ]]; then
    echo ':CaelestiaReload<CR>' > "$pipe" 2>/dev/null || true
  fi
done