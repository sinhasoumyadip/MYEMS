@echo off
echo Starting MyEMS Web Frontend...
echo.
cd /d "%~dp0myems-web"
if not exist node_modules (
    echo Installing dependencies, this may take a few minutes...
    call npm install --legacy-peer-deps
    echo.
)
echo Starting web server on port 3000...
echo.
call npm start
pause

