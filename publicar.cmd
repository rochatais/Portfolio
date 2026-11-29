@echo off
rem Clique duas vezes para publicar as mudancas no GitHub.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0publicar.ps1" %*
echo.
pause
