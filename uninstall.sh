#!/usr/bin/env bash
set -euo pipefail

PREFIX="/usr/local"
while (($#)); do
  case "$1" in
    --user) PREFIX="${HOME}/.local"; shift ;;
    --prefix)
      [[ $# -ge 2 ]] || { echo "uninstall.sh: --prefix requires a directory" >&2; exit 2; }
      PREFIX="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: ./uninstall.sh [--user] [--prefix DIR]"
      exit 0 ;;
    *) echo "uninstall.sh: unknown option: $1" >&2; exit 2 ;;
  esac
done

TARGET="${PREFIX}/bin/flines"
if [[ -e "$TARGET" ]]; then
  rm -- "$TARGET"
  echo "Removed $TARGET"
else
  echo "flines is not installed at $TARGET"
fi
