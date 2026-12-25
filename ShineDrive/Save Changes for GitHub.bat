@echo off
REM Saves the current shop data (database) into the project folder so you can push it to GitHub.
title ShineDrive - Save changes
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\export-db.ps1" %*
echo.
pause
