# Removes the "TaskMaster" shortcut from the Startup folder. Does not stop a server that is already running.
$lnkPath = Join-Path ([Environment]::GetFolderPath('Startup')) 'TaskMaster.lnk'
if (Test-Path $lnkPath) { Remove-Item $lnkPath; Write-Host "Removed $lnkPath" }
else { Write-Host 'TaskMaster is not in the Startup folder.' }
