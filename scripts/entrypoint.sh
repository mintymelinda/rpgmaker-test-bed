#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p /config /workspace /installers /artifacts
export HOME=/config
export DISPLAY="${DISPLAY:-:0}"
export WINEARCH="${WINEARCH:-win32}"
export WINEPREFIX="${WINEPREFIX:-/config/wineprefix}"

if [[ ! -f "$WINEPREFIX/system.reg" ]]; then
  echo "[test-bed] Initializing persistent Wine prefix at $WINEPREFIX"
  mkdir -p "$WINEPREFIX"
  wineboot --init
  wineserver --wait
fi

echo "[test-bed] Wine version: $(wine --version)"
echo "[test-bed] Workspace: /workspace"
exec "$@"
