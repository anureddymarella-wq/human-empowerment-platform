@echo off
REM Human Empowerment Platform - Quick Setup Script for Windows
REM This script automates the initial setup process

echo.
echo 🚀 Human Empowerment Platform - Setup Script
echo ==========================================="
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed.
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js is installed: 
node --version
echo ✅ npm is installed: 
npm --version
echo.

REM Install dependencies
echo 📦 Installing dependencies...
call npm install

if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)

echo ✅ Dependencies installed successfully
echo.

REM Create .env file if it doesn't exist
if not exist .env (
    echo 📝 Creating .env file from template...
    copy .env.example .env >nul
    echo ✅ .env file created
) else (
    echo ✅ .env file already exists
)

echo.
echo ==========================================="
echo ✅ Setup Complete!
echo ==========================================="
echo.
echo Next steps:
echo 1. Run: npm start
echo 2. Open: http://localhost:3000
echo 3. Read: README.md for more information
echo.
echo 🎉 Happy coding!
echo.
pause
