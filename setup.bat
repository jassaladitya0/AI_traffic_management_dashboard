@echo off
echo ============================================================
echo Intelligent Traffic Light Control System - Setup Script
echo Developed by: Aditya Jassal, Akshita Pathania, Ankita Mankotia, Akshit Kumar
echo ============================================================
echo.

echo Installing Python dependencies...
cd backend
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo Error installing Python dependencies!
    pause
    exit /b 1
)

echo.
echo Installing Node.js dependencies...
cd ..\frontend
call npm install
if %errorlevel% neq 0 (
    echo Error installing Node.js dependencies!
    pause
    exit /b 1
)

echo.
echo ============================================================
echo Setup completed successfully!
echo ============================================================
echo.
echo To run the system:
echo   1. Open Terminal 1: cd backend && python app.py
echo   2. Open Terminal 2: cd frontend && npm start
echo.
echo Then open http://localhost:3000 in your browser
echo.
pause

