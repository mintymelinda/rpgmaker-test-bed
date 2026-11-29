#!/usr/bin/env bash
set -Eeuo pipefail

failed=0
check() {
  if "$@" >/dev/null 2>&1; then
    echo "PASS: $*"
  else
    echo "FAIL: $*"
    failed=1
  fi
}

check wine --version
check wineserver --version
check curl -fsS http://127.0.0.1:6080/vnc.html
if [[ -f "$WINEPREFIX/system.reg" ]]; then
  echo "PASS: Wine prefix exists at $WINEPREFIX"
else
  echo "INFO: Wine prefix has not been initialized; launch an installer first"
fi

editor="$(find "$WINEPREFIX/drive_c" -type f -iname 'RPGVXAce.exe' -print -quit 2>/dev/null || true)"
if [[ -n "$editor" ]]; then
  echo "PASS: VX Ace editor found at $editor"
else
  echo "INFO: VX Ace editor is not installed yet"
fi

exit "$failed"
