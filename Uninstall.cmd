@echo off
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0setup.ps1" -Remove
if errorlevel 1 echo Operation failed.
pause
