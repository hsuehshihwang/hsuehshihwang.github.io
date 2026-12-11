#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

HOST=127.0.0.1
PORT="${1:-4000}"

if command -v jekyll >/dev/null 2>&1; then
  JEKYLL=jekyll
elif [ -x "$HOME/.gem/ruby/2.6.0/bin/jekyll" ]; then
  JEKYLL="$HOME/.gem/ruby/2.6.0/bin/jekyll"
else
  echo "Jekyll was not found. Install it before running this script." >&2
  exit 1
fi

echo "Serving $(pwd) with Jekyll at http://$HOST:$PORT/  (Ctrl+C to stop)"
exec "$JEKYLL" serve --livereload --host "$HOST" --port "$PORT"
