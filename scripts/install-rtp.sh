#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /installers/<VX-Ace-RTP-installer.exe>" >&2
  exit 2
fi

installer="$1"
if [[ ! -f "$installer" ]]; then
  echo "RTP installer not found: $installer" >&2
  exit 1
fi

echo "[test-bed] Starting the VX Ace RTP installer. Complete its wizard in the noVNC desktop."
wine "$installer"
