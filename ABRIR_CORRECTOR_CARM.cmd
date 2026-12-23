@echo off
setlocal
cd /d "%~dp0"
set "SCRIPT_DIR=%~dp0"
if exist "%~dp0scripts\windows\instalador_guiado_windows.ps1" set "SCRIPT_DIR=%~dp0scripts\windows\"
if exist "%~dp0Corrector CARM.exe" (
  start "" "%~dp0Corrector CARM.exe" %*
  exit /b 0
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%iniciar_app_windows.ps1" -AbrirNavegador %*
if errorlevel 1 pause
