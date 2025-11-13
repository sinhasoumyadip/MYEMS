@echo off
echo Starting MyEMS API Server...
echo.
cd /d "%~dp0myems-api"
if not exist .env (
    echo Creating .env file from example.env...
    copy example.env .env
    echo.
    echo IMPORTANT: Please edit .env file and update MySQL password if needed!
    echo Press any key to continue after editing .env file...
    pause > nul
)
echo Starting API server on port 8000...
echo.
REM Add myems-api to Python path so cgi.py can be found
set PYTHONPATH=%CD%\myems-api;%PYTHONPATH%
waitress-serve --listen=0.0.0.0:8000 app:api
pause

