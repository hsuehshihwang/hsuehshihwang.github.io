#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

HOST="${HOST:-127.0.0.1}"
PORT="${1:-${PORT:-4000}}"

if command -v python3 >/dev/null 2>&1; then
  PY="$(command -v python3)"
elif command -v python >/dev/null 2>&1; then
  PY="$(command -v python)"
else
  echo "Python 3 was not found. Install Python 3 before running this script." >&2
  exit 1
fi

echo "Serving $(pwd) at http://$HOST:$PORT/  (Ctrl+C to stop)"
exec "$PY" -m http.server "$PORT" --bind "$HOST"
