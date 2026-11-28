#!/usr/bin/env bash
# Serve the dashboard locally (no build step). Edit config.js to point at your backend.
#   ./serve.sh            -> http://localhost:5173
cd "$(dirname "$0")"
PORT="${PORT:-5173}"
echo "Fleet Guardian dashboard -> http://localhost:$PORT   (backend: see config.js)"
exec python3 -m http.server "$PORT"
