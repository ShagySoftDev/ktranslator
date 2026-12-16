@echo off
setlocal
cd /d "%~dp0"
if exist "C:\xampp\php\php.exe" (
  set "PHP=C:\xampp\php\php.exe"
) else (
  set "PHP=php"
)
start "Kare-Kare Translator Server" cmd /k ""%PHP%" -S 127.0.0.1:8000 -t ."
timeout /t 2 >nul
start "" http://127.0.0.1:8000/
echo.
echo Kare-Kare Translator is starting at http://127.0.0.1:8000/
echo Keep the server window open while using the application.
echo Close that window to stop the local server.
endlocal
