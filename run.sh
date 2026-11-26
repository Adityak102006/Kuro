#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -f "$SCRIPT_DIR/.venv/bin/kuro" ]; then
    exec "$SCRIPT_DIR/.venv/bin/kuro" "$@"
elif command -v kuro >/dev/null 2>&1; then
    exec kuro "$@"
else
    echo "Error: kuro executable not found. Please run ./install.sh first." >&2
    exit 1
fi
