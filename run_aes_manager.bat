@echo off
rem Run aes_manager.py using the project's venv.
rem Switch to this script's folder so FastTrack.json is created/read here.
cd /d "%~dp0"

if not exist "venv\Scripts\python.exe" (
    echo venv not found. Create it with:
    echo     py -3.10 -m venv venv
    echo     venv\Scripts\python.exe -m pip install -r requirements.txt
    pause
    exit /b 1
)

"venv\Scripts\python.exe" aes_manager.py %*
pause
