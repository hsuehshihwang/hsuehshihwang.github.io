#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

HOST="${HOST:-127.0.0.1}"
PORT="${1:-${PORT:-4000}}"

if [ -n "${JEKYLL:-}" ] && [ -x "$JEKYLL" ]; then
  :
elif command -v jekyll >/dev/null 2>&1; then
  JEKYLL="$(command -v jekyll)"
elif command -v gem >/dev/null 2>&1; then
  # User-installed gems use different paths on macOS and Linux. Ask RubyGems
  # for the correct path instead of relying on a machine-specific version.
  USER_GEM_HOME="$(gem env user_gemhome 2>/dev/null || true)"
  if [ -n "$USER_GEM_HOME" ] && [ -x "$USER_GEM_HOME/bin/jekyll" ]; then
    JEKYLL="$USER_GEM_HOME/bin/jekyll"
  else
    JEKYLL=""
  fi
else
  JEKYLL=""
fi

if [ -z "$JEKYLL" ]; then
  cat >&2 <<'EOF'
Jekyll was not found.

Install Ruby and Jekyll, then run this script again. For example:
  macOS:  gem install --user-install jekyll
  Ubuntu: sudo apt install ruby-full build-essential zlib1g-dev
          gem install --user-install jekyll
EOF
  exit 1
fi

echo "Serving $(pwd) with Jekyll at http://$HOST:$PORT/  (Ctrl+C to stop)"
exec "$JEKYLL" serve --livereload --host "$HOST" --port "$PORT"
