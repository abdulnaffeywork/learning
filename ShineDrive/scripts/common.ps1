# Shared helpers for the ShineDrive scripts (setup / start / stop / export).
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # much faster downloads in Windows PowerShell
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Script:RepoDir    = Split-Path -Parent $PSScriptRoot
$Script:ConfigFile = Join-Path $PSScriptRoot 'local-config.json'

function Get-SdConfig {
	$cfg = [ordered]@{ XamppDir = 'C:\xampp'; HttpPort = 80; HttpsPort = 443; SitePort = 8080; DbPort = 3306 }
	if (Test-Path $Script:ConfigFile) {
		$j = Get-Content $Script:ConfigFile -Raw | ConvertFrom-Json
		foreach ($k in @($cfg.Keys)) { if ($null -ne $j.$k -and '' -ne $j.$k) { $cfg[$k] = $j.$k } }
	}
	return [pscustomobject]$cfg
}

function Save-SdConfig($cfg) {
	$cfg | ConvertTo-Json | Set-Content -Path $Script:ConfigFile -Encoding ASCII
}

function Write-Step($msg)  { Write-Host ''; Write-Host "==> $msg" -ForegroundColor Cyan }
function Write-Ok($msg)    { Write-Host "    OK  $msg" -ForegroundColor Green }
function Write-Info($msg)  { Write-Host "    $msg" -ForegroundColor Gray }
function Write-Warn2($msg) { Write-Host "    !   $msg" -ForegroundColor Yellow }
function Stop-WithError($msg) {
	Write-Host ''
	Write-Host "ERROR: $msg" -ForegroundColor Red
	throw $msg
}

function Test-PortListening([int]$port) {
	$c = Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue
	return [bool]$c
}

function Get-PortOwner([int]$port) {
	$c = Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue | Select-Object -First 1
	if (-not $c) { return $null }
	$p = Get-Process -Id $c.OwningProcess -ErrorAction SilentlyContinue
	if ($p) { return "$($p.ProcessName) (PID $($p.Id))" } else { return "PID $($c.OwningProcess)" }
}

function Wait-Port([int]$port, [int]$seconds = 30) {
	for ($i = 0; $i -lt ($seconds * 2); $i++) {
		if (Test-PortListening $port) { return $true }
		Start-Sleep -Milliseconds 500
	}
	return $false
}

function Get-SdProcess($name, $cfg) {
	$dir = (Resolve-Path $cfg.XamppDir -ErrorAction SilentlyContinue)
	if (-not $dir) { return @() }
	return @(Get-Process $name -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($dir.Path, [StringComparison]::OrdinalIgnoreCase) })
}

function Start-SdMySql($cfg) {
	if (Get-SdProcess 'mysqld' $cfg) { return }
	if (Test-PortListening $cfg.DbPort) { Stop-WithError "Port $($cfg.DbPort) (database) is already used by $(Get-PortOwner $cfg.DbPort). Close that program and try again." }
	$x = $cfg.XamppDir
	Start-Process -FilePath "$x\mysql\bin\mysqld.exe" -ArgumentList "--defaults-file=`"$x\mysql\bin\my.ini`"", '--standalone' -WindowStyle Hidden | Out-Null
	if (-not (Wait-Port $cfg.DbPort 40)) { Stop-WithError "The database did not start. See $x\mysql\data\mysql_error.log" }
}

function Start-SdApache($cfg) {
	if (Get-SdProcess 'httpd' $cfg) { return }
	foreach ($p in @($cfg.HttpPort, $cfg.SitePort, $cfg.HttpsPort)) {
		if (Test-PortListening $p) { Stop-WithError "Port $p is already used by $(Get-PortOwner $p). Close that program (e.g. Skype, IIS, another XAMPP) and try again." }
	}
	$x = $cfg.XamppDir
	Start-Process -FilePath "$x\apache\bin\httpd.exe" -WorkingDirectory "$x\apache" -WindowStyle Hidden | Out-Null
	if (-not (Wait-Port $cfg.HttpPort 30)) { Stop-WithError "The web server did not start. See $x\apache\logs\error.log" }
}

function Stop-SdServers($cfg) {
	$ErrorActionPreference = 'Continue'
	foreach ($p in (Get-SdProcess 'cloudflared' $cfg)) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
	foreach ($p in (Get-SdProcess 'httpd' $cfg)) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
	if (Get-SdProcess 'mysqld' $cfg) {
		& "$($cfg.XamppDir)\mysql\bin\mysqladmin.exe" -u root -h 127.0.0.1 -P $cfg.DbPort shutdown 2>$null | Out-Null
		for ($i = 0; $i -lt 20 -and (Get-SdProcess 'mysqld' $cfg); $i++) { Start-Sleep -Milliseconds 500 }
		foreach ($p in (Get-SdProcess 'mysqld' $cfg)) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue }
	}
}

function Invoke-Download($url, $dest) {
	Write-Info "Downloading $url"
	# Prefer Windows' built-in curl.exe (fast, follows mirror redirects correctly).
	$curl = Join-Path $env:SystemRoot 'System32\curl.exe'
	if (Test-Path $curl) {
		for ($try = 1; $try -le 3; $try++) {
			Invoke-Native { & $curl -L --fail --silent --show-error --retry 2 --connect-timeout 30 -o $dest $url 2>&1 | ForEach-Object { Write-Warn2 "$_" } }
			if ($LASTEXITCODE -eq 0 -and (Test-Path $dest) -and (Get-Item $dest).Length -gt 0) { return }
			Start-Sleep -Seconds (3 * $try)
		}
	}
	for ($try = 1; $try -le 3; $try++) {
		try {
			Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing -UserAgent 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)' -MaximumRedirection 10
			if ((Get-Item $dest).Length -gt 0) { return }
		} catch {
			Write-Warn2 "Attempt $try failed: $($_.Exception.Message)"
			Start-Sleep -Seconds (3 * $try)
		}
	}
	Stop-WithError "Could not download $url (check your internet connection and run SETUP again)."
}

function Test-Sha256($file, $expected) {
	if (-not $expected) { return $true }
	$h = (Get-FileHash $file -Algorithm SHA256).Hash
	return ($h -ieq $expected)
}

function Invoke-WpCli($cfg, [string[]]$wpArgs) {
	$ErrorActionPreference = 'Continue'
	$x = $cfg.XamppDir
	& "$x\php\php.exe" "$x\wp-cli\wp-cli.phar" "--path=$x\htdocs\shinedrive" @wpArgs
}

# Runs external programs without treating their normal status messages (stderr) as fatal errors.
function Invoke-Native([scriptblock]$Block) {
	$ErrorActionPreference = 'Continue'
	& $Block
}
