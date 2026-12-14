#!/usr/bin/env sh
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
TARGET="$SCRIPT_DIR/index.html"

if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$TARGET" >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  open "$TARGET"
else
  echo "Open this file in your browser: $TARGET"
fi
