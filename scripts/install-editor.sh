#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /installers/<VX-Ace-installer.exe>" >&2
  exit 2
fi

installer="$1"
if [[ ! -f "$installer" ]]; then
  echo "Installer not found: $installer" >&2
  echo "Place your legitimately obtained installer in ./installers on the host." >&2
  exit 1
fi

echo "[test-bed] Starting the VX Ace installer. Complete its wizard in the noVNC desktop."
wine "$installer"
