@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 22.13 or newer is required. Install it from https://nodejs.org/
  pause
  exit /b 1
)
node -e "const v=process.versions.node.split('.').map(Number);if(v[0]<22||(v[0]===22&&v[1]<13)){console.error('Node.js 22.13 or newer is required. Current: '+process.versions.node);process.exit(1)}"
if errorlevel 1 pause & exit /b 1
node --no-warnings server.js
pause
