@echo off
echo Starting MyEMS Admin UI...
echo.
cd /d "%~dp0myems-admin"
echo Starting admin UI on port 8001...
echo.
echo Access Admin UI at: http://localhost:8001
echo.
python -m http.server 8001
pause

