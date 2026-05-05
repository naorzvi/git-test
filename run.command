#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
PORT=8000
URL="http://localhost:${PORT}/index.html"

echo "Starting local server in: $(pwd)"
echo "Open: ${URL}"
python3 -m http.server "${PORT}" >/tmp/date-game-server.log 2>&1 &
SERVER_PID=$!
sleep 1

if command -v open >/dev/null 2>&1; then
  open "${URL}"
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${URL}" >/dev/null 2>&1 || true
fi

echo "Server PID: ${SERVER_PID}"
echo "To stop: kill ${SERVER_PID}"
wait ${SERVER_PID}
