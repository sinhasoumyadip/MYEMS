@echo off
echo Installing Python dependencies for MyEMS API...
echo.
cd /d "%~dp0myems-api"

echo Installing requirements...
pip install -r requirements.txt

echo.
echo Installing waitress (Windows web server)...
pip install waitress

echo.
echo Finding Python installation path...
where python > temp_python_path.txt
set /p PYTHON_PATH=<temp_python_path.txt
del temp_python_path.txt

echo.
echo Python found at: %PYTHON_PATH%
echo.
echo Extracting Python Lib directory...
for %%F in ("%PYTHON_PATH%") do set PYTHON_DIR=%%~dpF

echo.
echo Copying Windows compatibility files...
copy fcntl.py "%PYTHON_DIR%Lib\" > nul 2>&1
copy pwd.py "%PYTHON_DIR%Lib\" > nul 2>&1
copy cgi.py "%PYTHON_DIR%Lib\" > nul 2>&1

if errorlevel 1 (
    echo.
    echo WARNING: Could not copy compatibility files automatically.
    echo Please copy manually:
    echo   copy fcntl.py [PythonInstallPath]\Lib\
    echo   copy pwd.py [PythonInstallPath]\Lib\
    echo.
    echo Your Python path is: %PYTHON_DIR%
) else (
    echo Compatibility files copied successfully!
)

echo.
echo ========================================
echo Python dependencies installed!
echo ========================================
echo.
pause

