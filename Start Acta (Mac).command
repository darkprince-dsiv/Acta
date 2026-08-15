#!/bin/bash
# Double-click to run Acta with voice input enabled.
# Keep this window open while you use the app. Close it (or press Ctrl-C) to stop.
cd "$(dirname "$0")"
PORT=8123
URL="http://localhost:${PORT}/index.html"

echo "──────────────────────────────────────────────"
echo "   Acta is starting."
echo "   Opening:  $URL"
echo ""
echo "   • Keep THIS window open while you use Acta."
echo "   • The first time the mic is used, click Allow."
echo "   • Close this window to stop."
echo "──────────────────────────────────────────────"

( sleep 1
  if open -a "Google Chrome" "$URL" 2>/dev/null; then :
  else open "$URL"
  fi
) &

if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "$PORT"
elif command -v python >/dev/null 2>&1; then
  python -m SimpleHTTPServer "$PORT"
else
  echo ""
  echo "   Python wasn't found. Install it from https://www.python.org/downloads/"
  echo "   and double-click this file again. (For typing only, just open index.html.)"
  echo ""
  read -p "   Press Return to close."
fi
