@echo off
REM One-time setup: installs everything needed to run the ShineDrive website on this computer.
title ShineDrive Setup
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\setup.ps1" %*
echo.
pause
