@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0..\..\VERSION" cd /d "%~dp0..\.."
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0iniciar_app_windows.ps1" %*
if errorlevel 1 pause
