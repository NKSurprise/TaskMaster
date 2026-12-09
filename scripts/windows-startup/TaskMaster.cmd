@echo off
rem Launched by the "TaskMaster" shortcut in the Startup folder (Task Manager > Startup apps).
start "" /min powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%~dp0start-taskmaster.ps1"
