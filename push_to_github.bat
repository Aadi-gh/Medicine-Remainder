@echo off
echo ========================================
echo Medicine Reminder - Git Push Script
echo ========================================
echo.

REM Check if Git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Git is not installed or not in PATH!
    echo.
    echo Please install Git first:
    echo 1. Download from: https://git-scm.com/download/win
    echo 2. Install with default settings
    echo 3. Restart this terminal
    echo.
    pause
    exit /b 1
)

echo Git found! Proceeding with push...
echo.

REM Navigate to project directory
cd /d "%~dp0"

REM Check if .git exists
if not exist ".git" (
    echo Initializing Git repository...
    git init
    echo.
)

REM Check if remote exists
git remote get-url origin >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Adding GitHub remote...
    git remote add origin https://github.com/Aadi-gh/Medicine-Remainder.git
    echo.
)

REM Add all files
echo Adding all files...
git add .
echo.

REM Commit
echo Creating commit...
set /p commit_msg="Enter commit message (or press Enter for default): "
if "%commit_msg%"=="" set commit_msg=Update: Medicine Reminder app
git commit -m "%commit_msg%"
echo.

REM Push to GitHub
echo Pushing to GitHub...
echo.
echo NOTE: You may be prompted to authenticate.
echo Use your GitHub Personal Access Token as the password.
echo.
git branch -M main
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo SUCCESS! Code pushed to GitHub!
    echo ========================================
    echo.
    echo Your repository: https://github.com/Aadi-gh/Medicine-Remainder
    echo.
) else (
    echo.
    echo ========================================
    echo PUSH FAILED!
    echo ========================================
    echo.
    echo Common issues:
    echo 1. Authentication failed - Use Personal Access Token
    echo 2. Repository doesn't exist - Create it on GitHub first
    echo 3. No internet connection
    echo.
    echo See GIT_PUSH_GUIDE.md for detailed instructions.
    echo.
)

pause
