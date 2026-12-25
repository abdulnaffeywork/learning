@echo off
REM Stops the ShineDrive website and its online link.
title ShineDrive - Stop
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\stop.ps1" %*
timeout /t 3 >nul
