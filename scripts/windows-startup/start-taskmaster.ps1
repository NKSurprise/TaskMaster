# Starts the TaskMaster dev server in the background (no window).
# Launched at Windows logon by TaskMaster.cmd via the "TaskMaster" Startup shortcut (see install.ps1).
param([int]$Port = 3000)

$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$log  = Join-Path $PSScriptRoot 'dev.log'

# Already running (e.g. started from an editor)? Then do nothing.
if (Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue) { exit 0 }

Set-Location $repo
"=== $(Get-Date -Format 's') starting TaskMaster on port $Port ===" | Out-File $log -Encoding ascii
cmd.exe /c "npm.cmd run dev -- -p $Port >> `"$log`" 2>&1"
