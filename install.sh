#!/usr/bin/env bash
set -euo pipefail

# Install flines to /usr/local/bin by default.
# Usage: ./install.sh [--user] [--prefix DIR]
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="/usr/local"
MODE="system"

while (($#)); do
  case "$1" in
    --user) MODE="user"; shift ;;
    --prefix)
      [[ $# -ge 2 ]] || { echo "install.sh: --prefix requires a directory" >&2; exit 2; }
      PREFIX="$2"; MODE="custom"; shift 2 ;;
    -h|--help)
      echo "Usage: ./install.sh [--user] [--prefix DIR]"
      echo "  default     install to /usr/local/bin (may require sudo)"
      echo "  --user      install to ~/.local/bin"
      echo "  --prefix D  install to D/bin"
      exit 0 ;;
    *) echo "install.sh: unknown option: $1" >&2; exit 2 ;;
  esac
done

if [[ "$MODE" == "user" ]]; then
  PREFIX="${HOME}/.local"
fi
DEST="${PREFIX}/bin"
mkdir -p "$DEST"
install -m 0755 "${SCRIPT_DIR}/flines" "${DEST}/flines"

echo "Installed flines to ${DEST}/flines"
if [[ ":${PATH}:" != *":${DEST}:"* ]]; then
  echo "Note: ${DEST} is not currently in PATH."
  if [[ "$MODE" == "user" ]]; then
    echo 'Add this to ~/.bashrc (or your shell profile):'
    echo '  export PATH="$HOME/.local/bin:$PATH"'
  fi
fi
