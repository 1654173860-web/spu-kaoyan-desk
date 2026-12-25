@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8080
set URL=http://127.0.0.1:%PORT%/

netstat -ano | findstr "127.0.0.1:%PORT% " | findstr "LISTENING" >nul
if errorlevel 1 (
  where py >nul 2>nul
  if not errorlevel 1 (
    start "SPU-KaoyanDesk-Server" /min py -3 -m http.server %PORT% --bind 127.0.0.1
  ) else (
    start "SPU-KaoyanDesk-Server" /min python -m http.server %PORT% --bind 127.0.0.1
  )
  timeout /t 1 /nobreak >nul
)

set EDGE="%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist %EDGE% set EDGE="%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist %EDGE% (
  start "" %EDGE% --app=%URL%
) else (
  start "" %URL%
)
