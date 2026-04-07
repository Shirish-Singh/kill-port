#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="/usr/local/bin"
BINARY="kill-port"
TARGET="${INSTALL_DIR}/${BINARY}"

if [ ! -f "$TARGET" ]; then
  echo "kill-port is not installed at ${TARGET}"
  exit 0
fi

if [ -w "$INSTALL_DIR" ]; then
  rm "$TARGET"
else
  sudo rm "$TARGET"
fi

echo "✓ kill-port has been uninstalled"
