@echo off
setlocal
cd /d "%~dp0"

set "HUGO_DIR=C:\Users\Zibande\AppData\Local\Microsoft\WinGet\Packages\Hugo.Hugo.Extended_Microsoft.Winget.Source_8wekyb3d8bbwe"
set "GO_DIR=C:\Program Files\Go\bin"
set "PATH=%HUGO_DIR%;%GO_DIR%;%PATH%"

echo Checking tools...
node --version
call pnpm.cmd --version
hugo version
if errorlevel 1 (
  echo.
  echo ERROR: Hugo not found. Install with: winget install Hugo.Hugo.Extended
  pause
  exit /b 1
)

if not exist "node_modules\@tailwindcss\cli" (
  echo Installing dependencies...
  call pnpm.cmd install
)

echo.
echo Stopping any old server on port 1313...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":1313" ^| findstr "LISTENING"') do (
  echo Killing PID %%a
  taskkill /F /PID %%a >nul 2>&1
)

echo Clearing Hugo cache...
if exist "resources\_gen" rmdir /s /q "resources\_gen"

echo.
echo Starting preview at http://localhost:1313/
echo Wait for: Web Server is available at http://localhost:1313/
echo Keep this window open. Press Ctrl+C to stop.
echo.

call pnpm.cmd dev
