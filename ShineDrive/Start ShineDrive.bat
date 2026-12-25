@echo off
REM Starts the ShineDrive website and its online link.
title ShineDrive - Start
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start.ps1" %*
echo.
pause
