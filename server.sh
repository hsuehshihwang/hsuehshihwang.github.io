#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

HOST=127.0.0.1
PORT="${1:-4000}"
PY=python3

if [ ! -d .venv ]; then
  echo "Creating local virtualenv in .venv ..."
  "$PY" -m venv .venv
fi

# shellcheck disable=SC1091
source .venv/bin/activate

if [ -f requirements.txt ]; then
  pip install -q --upgrade pip
  pip install -q -r requirements.txt
fi

echo "Serving $(pwd) at http://$HOST:$PORT/  (Ctrl+C to stop)"
exec python -m http.server "$PORT" --bind "$HOST"
