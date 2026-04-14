@echo off
title Multi-Agent SDLC - RUN
color 0A

echo.
echo  ============================================
echo    Multi-Agent SDLC Orchestrator
echo    Developer - Security - QA Tester
echo    Powered by Groq (FREE)
echo  ============================================
echo.

REM ── Activate virtual environment ──
if not exist "venv\Scripts\activate.bat" (
    echo  [ERROR] Virtual environment not found.
    echo  Please run setup.bat first!
    pause
    exit /b 1
)
call venv\Scripts\activate.bat

REM ── Ask for Groq API key ──
if "%GROQ_API_KEY%"=="" (
    echo  You need a FREE Groq API key to run this project.
    echo.
    echo  How to get it FREE in 1 minute:
    echo    1. Go to: https://console.groq.com
    echo    2. Sign up (free, no credit card)
    echo    3. Click API Keys - Create API Key
    echo    4. Copy and paste it below
    echo.
    set /p GROQ_API_KEY="  Paste your Groq API key and press Enter: "
    echo.
)

echo  [OK] API key set!
echo.
echo  Launching 3 agents...
echo  (Developer - Security - QA Tester)
echo.
echo  ============================================
echo.

python multi_agent_sdlc.py

echo.
echo  ============================================
echo    All agents finished!
echo  ============================================
echo.
pause
