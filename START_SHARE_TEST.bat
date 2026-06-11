@echo off
setlocal

set "APP_DIR=C:\Users\zombi\Documents\Work with AAM\aam_financial_flutter"
set "CLOUDFLARED=C:\Users\zombi\Documents\On my work\tools\cloudflared.exe"
set "LOCAL_URL=http://127.0.0.1:5177/?v=aam-share-test"

title AAM Financial - Share Test Link
cd /d "%APP_DIR%"

echo.
echo ============================================================
echo  AAM Financial - Share Test
echo ============================================================
echo.

if not exist "%CLOUDFLARED%" (
  echo ERROR: cloudflared.exe not found:
  echo "%CLOUDFLARED%"
  echo.
  pause
  exit /b 1
)

netstat -ano | findstr /R /C:":5177 .*LISTENING" >nul
if errorlevel 1 (
  echo Starting local preview server on port 5177...
  start "AAM Financial Local Server" /min "%APP_DIR%\start_mobile_server_5177.bat"
  timeout /t 4 >nul
) else (
  echo Local preview server is already running on port 5177.
)

echo.
echo Local preview:
echo %LOCAL_URL%
echo.
echo Cloudflare Tunnel is starting...
echo.
echo Copy the https://*.trycloudflare.com link below and send it to testers.
echo Testers can open the link directly in Safari/Chrome.
echo.
echo Keep this window open while testing.
echo Close this window when you want to stop sharing.
echo.
echo ============================================================
echo.

"%CLOUDFLARED%" tunnel --url http://127.0.0.1:5177

echo.
echo Tunnel stopped. The shared link is no longer available.
echo.
pause
