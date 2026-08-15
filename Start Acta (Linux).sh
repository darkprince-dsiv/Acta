#!/bin/bash
# Run to start Acta with voice input enabled:  ./"Start Acta (Linux).sh"
# Keep this window open while you use the app. Close it (or press Ctrl-C) to stop.
cd "$(dirname "$0")"
PORT=8123
URL="http://localhost:${PORT}/index.html"

echo "──────────────────────────────────────────────"
echo "   Acta is starting at $URL"
echo "   Keep this window open while you use Acta."
echo "──────────────────────────────────────────────"

( sleep 1
  if command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" >/dev/null 2>&1
  elif command -v sensible-browser >/dev/null 2>&1; then sensible-browser "$URL" >/dev/null 2>&1
  fi
) &

if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "$PORT"
elif command -v python >/dev/null 2>&1; then
  python -m http.server "$PORT"
else
  echo "Python 3 wasn't found. Install it, then run this again."
  read -p "Press Enter to close."
fi
