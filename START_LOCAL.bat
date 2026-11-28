@echo off
cd /d "%~dp0"
where py >nul 2>&1 || (echo Optional Python needed for this local HTTP test. Use WAMP or GitHub Pages instead. & pause & exit /b 1)
start "" http://localhost:8765
py -3 -m http.server 8765 --bind 127.0.0.1
pause
