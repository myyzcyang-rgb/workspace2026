@echo off
setlocal
set "SKILL_DIR=%~dp0..\.agents\skills\easyeda-api"

if not exist "%SKILL_DIR%\scripts\bridge-server.mjs" (
  echo [ERROR] EasyEDA skill not found: "%SKILL_DIR%"
  echo Please use a complete, up-to-date workspace2026 checkout.
  pause
  exit /b 1
)

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed or not in PATH. Node.js 18+ is required.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo [ERROR] npm is not installed or not in PATH.
  pause
  exit /b 1
)

cd /d "%SKILL_DIR%"
if not exist "node_modules\ws\package.json" (
  echo Installing EasyEDA bridge dependency...
  call npm ci --ignore-scripts --no-audit --no-fund
  if errorlevel 1 (
    echo [ERROR] npm ci failed. Keep this window open and report the error.
    pause
    exit /b 1
  )
)

echo Starting EasyEDA bridge. Keep this window open.
echo After startup, in EasyEDA click API Gateway - Reconnect.
node "scripts\bridge-server.mjs"
echo [INFO] Bridge stopped. Review the message above.
pause
