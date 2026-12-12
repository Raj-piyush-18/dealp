@echo off
cd /d "%~dp0"
rem Reuse the current instance instead of spawning duplicate listeners.
curl.exe --silent --fail http://127.0.0.1:8081/api/health 2>nul | findstr /C:"premium-ui-v1" >nul
if not errorlevel 1 goto ready
if not exist backend\server.exe goto build_backend
start "DealFlow Backend" /D "%~dp0" "%~dp0backend\server.exe"
goto wait_for_server
:build_backend
call build.bat
if errorlevel 1 goto failed
start "DealFlow Backend" /D "%~dp0" "%~dp0backend\server.exe"
:wait_for_server
for /L %%i in (1,1,25) do (
  curl.exe --silent --fail http://127.0.0.1:8081/api/health 2>nul | findstr /C:"premium-ui-v1" >nul
  if not errorlevel 1 goto ready
  ping -n 2 127.0.0.1 >nul
)
echo DealFlow did not respond on port 8081. Check the backend window for its error.
pause
exit /b 1
:ready
start "" "http://127.0.0.1:8081/"
echo DealFlow is running.
exit /b 0
:failed
echo DealFlow build failed. Review the compiler output above.
pause
exit /b 1
