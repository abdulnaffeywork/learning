# Stops the ShineDrive online link, web server and database.
. "$PSScriptRoot\common.ps1"
$cfg = Get-SdConfig
Write-Step 'Stopping ShineDrive'
Stop-SdServers $cfg
$linkFile = Join-Path $Script:RepoDir 'ONLINE-LINK.txt'
if (Test-Path $linkFile) { Remove-Item $linkFile -Force -ErrorAction SilentlyContinue }
Write-Ok 'Online link, web server and database stopped. The site is offline.'
