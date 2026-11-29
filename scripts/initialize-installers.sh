#!/usr/bin/env bash
set -Eeuo pipefail

export HOME=/config
export DISPLAY="${DISPLAY:-:0}"
export WINEARCH="${WINEARCH:-win32}"
export WINEPREFIX="${WINEPREFIX:-/config/wineprefix}"

editor_installer="${VXACE_INSTALLER:-/installers/vxace-setup.exe}"
rtp_installer="${VXACE_RTP_INSTALLER:-/installers/vxace-rtp-setup.exe}"
state_dir="/config/.installer-state"

mkdir -p "$state_dir"

# Supervisord starts this after Xvfb and the browser desktop processes. Wait
# for the X socket as an extra guard before opening a graphical setup wizard.
for attempt in $(seq 1 30); do
  [[ -S /tmp/.X11-unix/X0 ]] && break
  sleep 1
done
if [[ ! -S /tmp/.X11-unix/X0 ]]; then
  echo "[test-bed:init] ERROR: Xvfb display :0 did not become ready." >&2
  exit 1
fi

run_installer() {
  local label="$1"
  local installer="$2"
  local marker="$3"

  if [[ -f "$marker" ]]; then
    echo "[test-bed:init] $label already marked complete; skipping."
    return 0
  fi

  if [[ ! -f "$installer" ]]; then
    echo "[test-bed:init] $label installer not found at $installer; skipping."
    return 0
  fi

  echo "[test-bed:init] Launching $label installer: $installer"
  echo "[test-bed:init] Complete its wizard in noVNC if it is interactive."

  if wine "$installer"; then
    touch "$marker"
    echo "[test-bed:init] $label installer process exited successfully; recorded completion."
  else
    status=$?
    echo "[test-bed:init] WARNING: $label installer exited with status $status; it will be retried on the next container start." >&2
  fi
}

run_installer "RPG Maker VX Ace" "$editor_installer" "$state_dir/editor-complete"
run_installer "VX Ace RTP" "$rtp_installer" "$state_dir/rtp-complete"

echo "[test-bed:init] Installer initialization finished."
