# Saves the current shop database into database\shinedrive.sql (so it can be pushed to GitHub).
. "$PSScriptRoot\common.ps1"
$ErrorActionPreference = 'Continue'   # mysqldump status messages are not errors; exit codes are checked
$cfg = Get-SdConfig
$x = $cfg.XamppDir
$out = Join-Path $Script:RepoDir 'database\shinedrive.sql'
$wasRunning = [bool](Get-SdProcess 'mysqld' $cfg)

Write-Step 'Saving the shop database for GitHub'
Start-SdMySql $cfg
$dump = "$x\mysql\bin\mysqldump.exe"
$common = @('-u', 'root', '-h', '127.0.0.1', '-P', "$($cfg.DbPort)", '--default-character-set=utf8mb4', '--skip-dump-date', '--single-transaction', '--skip-extended-insert', '--routines')
# Logs, caches and sessions are saved as empty tables (they are rebuilt automatically).
$noData = @('wfhits', 'wflogins', 'wfstatus', 'wfblockediplog', 'wfcrawlers', 'wffilechanges', 'wfknownfilelist', 'wfissues',
	'wfpendingissues', 'wfreversecache', 'wftrafficrates', 'wffilemods', 'wfsnipcache', 'wflivetraffichuman', 'wfnotifications',
	'woocommerce_sessions', 'wpml_mails', 'actionscheduler_logs') | ForEach-Object { "wp_$_" }
$existing = & "$x\mysql\bin\mysql.exe" -u root -h 127.0.0.1 -P $cfg.DbPort -N -e 'SHOW TABLES' shinedrive
$skip = $noData | Where-Object { $existing -contains $_ }
$tmp = "$out.tmp"
& $dump @common --no-data shinedrive --result-file="$tmp.schema"
if ($LASTEXITCODE -ne 0) { Stop-WithError 'Could not export the database structure.' }
$ignore = $skip | ForEach-Object { "--ignore-table=shinedrive.$_" }
& $dump @common --no-create-info @ignore shinedrive --result-file="$tmp.data"
if ($LASTEXITCODE -ne 0) { Stop-WithError 'Could not export the database data.' }
# Clear transients/cached values that are machine-specific.
$data = Get-Content "$tmp.data" -Encoding UTF8 | Where-Object { $_ -notmatch "^INSERT INTO ``wp_options`` VALUES \(\d+,'_(site_)?transient_" }
$schema = Get-Content "$tmp.schema" -Encoding UTF8
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllLines($out, [string[]]($schema + $data), $utf8)
Remove-Item "$tmp.schema", "$tmp.data" -Force
if (-not $wasRunning) { Stop-SdServers $cfg }
$mb = [math]::Round((Get-Item $out).Length / 1MB, 2)
Write-Ok "Saved database\shinedrive.sql ($mb MB)"
Write-Host ''
Write-Host 'Next: push to GitHub, for example:' -ForegroundColor White
Write-Host '    git add .' -ForegroundColor Gray
Write-Host '    git commit -m "Update shop"' -ForegroundColor Gray
Write-Host '    git push' -ForegroundColor Gray
