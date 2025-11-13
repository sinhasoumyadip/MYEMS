@echo off
echo MyEMS Database Setup Script
echo ============================
echo.
echo This script will help you set up all MyEMS databases.
echo.
echo IMPORTANT: Make sure MySQL is running and you know the root password!
echo.

REM Try to find MySQL installation
set MYSQL_CMD=mysql
where mysql >nul 2>&1
if %errorlevel% neq 0 (
    echo MySQL command line tool not found in PATH.
    echo Trying common MySQL installation paths...
    
    REM Check common MySQL installation locations
    if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
        set "MYSQL_CMD=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
        echo Found MySQL at: C:\Program Files\MySQL\MySQL Server 8.0\bin\
    ) else if exist "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" (
        set "MYSQL_CMD=C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe"
        echo Found MySQL at: C:\Program Files\MySQL\MySQL Server 8.4\bin\
    ) else (
        echo.
        echo ERROR: Could not find MySQL command line tool!
        echo Please either:
        echo   1. Add MySQL bin folder to your PATH environment variable
        echo   2. Or edit this batch file and set MYSQL_CMD to full path of mysql.exe
        echo.
        echo Common paths:
        echo   C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe
        echo   C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe
        echo   C:\Program Files\MariaDB\MariaDB 10.X\bin\mysql.exe
        echo.
        echo You can find your MySQL path by:
        echo   - Opening MySQL Workbench and checking Help ^> About
        echo   - Or searching for mysql.exe in File Explorer
        echo.
        pause
        exit /b 1
    )
) else (
    echo MySQL command line tool found in PATH.
)

echo.
pause

echo.
echo Enter MySQL root password (default is !MyEMS1):
set /p MYSQL_PASSWORD=sinha@2003

if "%MYSQL_PASSWORD%"=="" set MYSQL_PASSWORD=!MyEMS1

echo.
echo Setting up databases...
echo.

cd /d "%~dp0database\install"

echo Creating myems_system_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_system_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_system_db
    pause
    exit /b 1
)

echo Creating myems_user_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_user_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_user_db
    pause
    exit /b 1
)

echo Creating myems_historical_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_historical_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_historical_db
    pause
    exit /b 1
)

echo Creating myems_energy_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_energy_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_energy_db
    pause
    exit /b 1
)

echo Creating myems_billing_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_billing_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_billing_db
    pause
    exit /b 1
)

echo Creating myems_carbon_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_carbon_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_carbon_db
    pause
    exit /b 1
)

echo Creating myems_energy_baseline_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_energy_baseline_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_energy_baseline_db
    pause
    exit /b 1
)

echo Creating myems_energy_model_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_energy_model_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_energy_model_db
    pause
    exit /b 1
)

echo Creating myems_energy_plan_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_energy_plan_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_energy_plan_db
    pause
    exit /b 1
)

echo Creating myems_energy_prediction_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_energy_prediction_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_energy_prediction_db
    pause
    exit /b 1
)

echo Creating myems_fdd_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_fdd_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_fdd_db
    pause
    exit /b 1
)

echo Creating myems_reporting_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_reporting_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_reporting_db
    pause
    exit /b 1
)

echo Creating myems_production_db...
%MYSQL_CMD% -u root -p%MYSQL_PASSWORD% < myems_production_db.sql
if errorlevel 1 (
    echo ERROR: Failed to create myems_production_db
    pause
    exit /b 1
)

echo.
echo ========================================
echo All databases created successfully!
echo ========================================
echo.
pause

