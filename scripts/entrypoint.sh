#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p /config /workspace /installers /artifacts
export HOME=/config
export DISPLAY="${DISPLAY:-:0}"
export WINEARCH="${WINEARCH:-win32}"
export WINEPREFIX="${WINEPREFIX:-/config/wineprefix}"

# Wine initializes its prefix on the first installer/game launch. Do not run
# wineboot here: the desktop X server is started by supervisord after entrypoint.
echo "[test-bed] Wine version: $(wine --version)"
echo "[test-bed] Wine prefix: $WINEPREFIX"
echo "[test-bed] Workspace: /workspace"
exec "$@"
