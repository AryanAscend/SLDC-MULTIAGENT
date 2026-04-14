@echo off
title Multi-Agent SDLC - SETUP
color 0A

echo.
echo  ============================================
echo    Multi-Agent SDLC Orchestrator
echo    SETUP - Please wait...
echo  ============================================
echo.

py --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found. Install from:
    echo  https://www.python.org/downloads/release/python-3119/
    echo  Check "Add Python to PATH" during install!
    pause
    exit /b 1
)
for /f "tokens=2 delims= " %%v in ('py --version 2^>^&1') do set PYVER=%%v
echo  [OK] Python %PYVER% found!
echo.

echo  [1/3] Creating virtual environment...
py -m venv venv
if errorlevel 1 ( echo [ERROR] venv failed. & pause & exit /b 1 )
echo  [OK] Done!
echo.

echo  [2/3] Upgrading pip...
call venv\Scripts\activate.bat
python -m pip install --upgrade pip --quiet
echo  [OK] Done!
echo.

echo  [3/3] Installing packages (3-5 mins)...
pip install -r requirements.txt
if errorlevel 1 ( echo [ERROR] Install failed. Check internet. & pause & exit /b 1 )

echo.
echo  ============================================
echo    SETUP COMPLETE! Run run.bat next.
echo  ============================================
echo.
pause
