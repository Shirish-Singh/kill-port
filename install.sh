#!/usr/bin/env bash
#
# Installer for kill-port
# https://github.com/Shirish-Singh/kill-port
#
# One-line install:
#   curl -fsSL https://raw.githubusercontent.com/Shirish-Singh/kill-port/main/install.sh | bash
#

set -euo pipefail

REPO="Shirish-Singh/kill-port"
INSTALL_DIR="/usr/local/bin"
BINARY="kill-port"

# Colours
if [ -t 1 ]; then
  GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; NC='\033[0m'
else
  GREEN=''; RED=''; YELLOW=''; NC=''
fi

echo -e "${GREEN}Installing kill-port...${NC}"

# Check for curl or wget
if command -v curl &>/dev/null; then
  DOWNLOAD="curl -fsSL"
elif command -v wget &>/dev/null; then
  DOWNLOAD="wget -qO-"
else
  echo -e "${RED}Error: curl or wget required${NC}" >&2
  exit 1
fi

# Download
TMP=$(mktemp)
$DOWNLOAD "https://raw.githubusercontent.com/${REPO}/main/kill-port" > "$TMP"

# Install
if [ -w "$INSTALL_DIR" ]; then
  mv "$TMP" "${INSTALL_DIR}/${BINARY}"
  chmod +x "${INSTALL_DIR}/${BINARY}"
else
  echo -e "${YELLOW}Need sudo to install to ${INSTALL_DIR}${NC}"
  sudo mv "$TMP" "${INSTALL_DIR}/${BINARY}"
  sudo chmod +x "${INSTALL_DIR}/${BINARY}"
fi

echo -e "${GREEN}✓ kill-port installed to ${INSTALL_DIR}/${BINARY}${NC}"
echo "  Run 'kill-port --help' to get started"
