#!/usr/bin/env bash
set -Eeuo pipefail

if [[ -n "${VXACE_EDITOR_EXE:-}" ]]; then
  editor="$VXACE_EDITOR_EXE"
else
  editor="$(find "$WINEPREFIX/drive_c" -type f -iname 'RPGVXAce.exe' -print -quit 2>/dev/null || true)"
fi

if [[ -z "$editor" || ! -f "$editor" ]]; then
  echo "Could not locate RPGVXAce.exe. Install VX Ace or set VXACE_EDITOR_EXE." >&2
  exit 1
fi

echo "[test-bed] Launching $editor"
exec wine "$editor"
