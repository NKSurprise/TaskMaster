# Adds TaskMaster to Windows startup: a "TaskMaster" shortcut in the Startup folder,
# which shows up in Task Manager > Startup apps where it can be disabled or enabled.
$startup  = [Environment]::GetFolderPath('Startup')
$lnkPath  = Join-Path $startup 'TaskMaster.lnk'
$repo     = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path

$shell = New-Object -ComObject WScript.Shell
$lnk = $shell.CreateShortcut($lnkPath)
$lnk.TargetPath       = Join-Path $PSScriptRoot 'TaskMaster.cmd'
$lnk.WorkingDirectory = $repo
$lnk.WindowStyle      = 7   # minimized
$lnk.Description      = 'TaskMaster dev server (localhost:3000)'
$lnk.Save()
Write-Host "Created $lnkPath"
Write-Host 'TaskMaster will start at the next logon. Manage it in Task Manager > Startup apps.'
