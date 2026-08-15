@echo off
REM Double-click to run Acta with voice input enabled.
REM Keep this window open while you use the app. Close it to stop.
cd /d "%~dp0"
set PORT=8123
start "" "http://localhost:%PORT%/index.html"

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server %PORT%
  goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server %PORT%
  goto :eof
)

echo.
echo Could not find Python, which is needed to run Acta with voice input.
echo Install it from https://www.python.org/downloads/ (check "Add Python to PATH"),
echo then double-click this file again.
echo For typing only, just open index.html instead.
echo.
pause
