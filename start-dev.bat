@echo off
REM Startup script for Vibely on Windows

echo.
echo ================================================
echo  🚀 VIBELY - Social Photo/Video Platform
echo ================================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed!
    echo.
    echo Please download Node.js 18+ from: https://nodejs.org/
    echo And add it to your PATH
    pause
    exit /b 1
)

echo ✅ Node.js is installed
node --version

echo.
echo 📦 Installing dependencies...
echo This may take 3-5 minutes on first run...
echo.

npm install --legacy-peer-deps

if errorlevel 1 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo ✅ Dependencies installed successfully
echo.
echo 🎯 Starting Vibely development servers...
echo.
echo Frontend will be available at: http://localhost:3000
echo Backend API will be available at: http://localhost:3001
echo.
echo Press Ctrl+C to stop the servers
echo.

npm run dev

pause
