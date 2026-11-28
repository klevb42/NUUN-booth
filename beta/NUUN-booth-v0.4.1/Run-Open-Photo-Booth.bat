@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 24 is needed first. Install it from https://nodejs.org/en/download/ then run this file again.
  pause
  exit /b 1
)
where git >nul 2>nul
if errorlevel 1 (
  echo Git for Windows is needed to download one project component. Install it from https://git-scm.com/download/win then run this file again.
  pause
  exit /b 1
)
echo First run: downloading the app's components. This can take a few minutes.
call npm install
if errorlevel 1 (
  echo Setup did not finish. Check your internet connection and try again.
  pause
  exit /b 1
)
call npm start
pause
