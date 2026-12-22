@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Sync-Radio-Tracks.ps1" %*
pause
