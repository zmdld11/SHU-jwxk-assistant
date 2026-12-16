@echo off
cd /d "%~dp0"
echo ========================================
echo     ShangDa Course Monitor - Starting...
echo ========================================
echo.
echo Waiting for the web service, the browser will open automatically...
echo.
".venv\Scripts\python.exe" app.py
if %errorlevel% neq 0 (
    echo.
    echo FAILED! Please check:
    echo 1. Run: .venv\Scripts\python.exe -m pip install -r requirements.txt
    echo 2. Cookies in .env are valid
    echo 3. Port 5000 is free (close any running instance first)
    pause
)