@echo off
setlocal
set "PY=C:\Users\柠溪\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe"
if not exist "%PY%" set "PY=python"
echo Serving the church download page on:
echo   http://127.0.0.1:8080/
echo   (LAN: http://YOUR-LAN-IP:8080/ )
echo Press Ctrl+C to stop.
"%PY%" -m http.server 8080 --bind 0.0.0.0 --directory "%~dp0."
