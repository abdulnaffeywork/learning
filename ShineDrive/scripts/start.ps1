# Starts the ShineDrive website (database + web server) and the Cloudflare online link.
param([switch]$NoBrowser, [switch]$Offline)
. "$PSScriptRoot\common.ps1"
$cfg = Get-SdConfig
$x = $cfg.XamppDir
if (-not (Test-Path "$x\apache\bin\httpd.exe") -or -not (Test-Path "$x\htdocs\shinedrive\wp-config.php")) {
	Stop-WithError 'ShineDrive is not set up on this computer yet. Double-click SETUP.bat first.'
}
$base = if ($cfg.HttpPort -eq 80) { 'http://localhost' } else { "http://localhost:$($cfg.HttpPort)" }
$linkFile = Join-Path $Script:RepoDir 'ONLINE-LINK.txt'

Write-Step 'Starting database'
Start-SdMySql $cfg
Write-Ok 'Database running'
Write-Step 'Starting web server'
Start-SdApache $cfg
Write-Ok "Website running at $base/shinedrive/"

$online = $null
if (-not $Offline) {
	Write-Step 'Starting the online link (Cloudflare Tunnel)'
	$log = "$x\cloudflared\tunnel.log"
	$existing = Get-SdProcess 'cloudflared' $cfg
	if ($existing -and (Test-Path $linkFile)) {
		$online = (Get-Content $linkFile | Select-String -Pattern 'https://[a-z0-9-]+\.trycloudflare\.com' | Select-Object -First 1).Matches.Value
	}
	if (-not $online) {
		foreach ($p in $existing) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
		if (Test-Path $log) { Remove-Item $log -Force -ErrorAction SilentlyContinue }
		Start-Process -FilePath "$x\cloudflared\cloudflared.exe" `
			-ArgumentList 'tunnel', '--no-autoupdate', '--url', "http://127.0.0.1:$($cfg.SitePort)", '--logfile', "`"$log`"" `
			-WindowStyle Hidden | Out-Null
		for ($i = 0; $i -lt 60 -and -not $online; $i++) {
			Start-Sleep -Seconds 1
			if (Test-Path $log) {
				$m = Select-String -Path $log -Pattern 'https://[a-z0-9-]+\.trycloudflare\.com' -ErrorAction SilentlyContinue | Select-Object -First 1
				if ($m) { $online = $m.Matches[0].Value }
			}
		}
		# Give Cloudflare a few seconds to finish connecting before people open the link.
		if ($online) { for ($i = 0; $i -lt 15; $i++) { if (Select-String -Path $log -Pattern 'Registered tunnel connection' -Quiet) { break }; Start-Sleep -Seconds 1 } }
	}
	if ($online) {
		$shop = "$online/shinedrive/"
		@(
			'ShineDrive online link (changes every time you start):',
			$shop,
			'',
			"Dashboard: $online/shinedrive/wp-admin/",
			"Started: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
		) | Set-Content -Path $linkFile -Encoding UTF8
		try { Set-Clipboard -Value $shop } catch {}
		Write-Ok 'Online link ready (copied to clipboard)'
	} else {
		Write-Warn2 'Could not create the online link (no internet, or Cloudflare is busy). The site still works on this computer.'
		Write-Warn2 "Details: $log"
	}
}

if (-not $NoBrowser) {
	Start-Process "$base/shinedrive/"
	Start-Process "$base/shinedrive/wp-admin/"
}

Write-Host ''
Write-Host '=====================================================' -ForegroundColor Green
Write-Host '   ShineDrive is RUNNING' -ForegroundColor Green
Write-Host "   On this computer : $base/shinedrive/" -ForegroundColor White
Write-Host "   Dashboard        : $base/shinedrive/wp-admin/" -ForegroundColor White
if ($online) {
	Write-Host "   ONLINE LINK      : $online/shinedrive/" -ForegroundColor Yellow
	Write-Host '   (open it on any phone/laptop; it is also saved in ONLINE-LINK.txt)' -ForegroundColor Gray
}
Write-Host '   You can close this window - the site keeps running.' -ForegroundColor Gray
Write-Host '   Use "Stop ShineDrive.bat" to turn it off.' -ForegroundColor Gray
Write-Host '=====================================================' -ForegroundColor Green
