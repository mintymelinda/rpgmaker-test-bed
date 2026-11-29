#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /workspace/<project-directory>" >&2
  exit 2
fi

project="$(realpath "$1")"
game="$project/Game.exe"
if [[ ! -f "$game" ]]; then
  echo "Game.exe not found in project directory: $project" >&2
  exit 1
fi

echo "[test-bed] Launching game from $project"
cd "$project"
exec wine "$game"
