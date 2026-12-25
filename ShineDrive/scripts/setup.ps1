# ShineDrive one-time setup (safe to run again).
# Installs: Visual C++ runtime (if missing), XAMPP portable, PHP 8.3, WP-CLI, Cloudflare tunnel tool,
# WordPress core, links the site files from this repo, and imports the database.
param(
	[string]$XamppDir = '',
	[int]$HttpPort = 0,
	[int]$HttpsPort = 0,
	[int]$SitePort = 0,
	[int]$DbPort = 0,
	[switch]$Yes,          # answer "yes" to the database re-import question
	[switch]$SkipVcRuntime
)
. "$PSScriptRoot\common.ps1"

$WP_VERSION   = '7.2'
$XAMPP_URL    = 'https://downloads.sourceforge.net/project/xampp/XAMPP%20Windows/8.2.12/xampp-portable-windows-x64-8.2.12-0-VS16.zip'
$XAMPP_SHA256 = ''   # filled in below after verification (empty = size check only)
$CLOUDFLARED_URL = 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe'
$WPCLI_URL    = 'https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar'
$VC_URL       = 'https://aka.ms/vs/17/release/vc_redist.x64.exe'

# ---------- Settings ----------
$cfg = Get-SdConfig
if ($XamppDir)  { $cfg.XamppDir  = $XamppDir }
if ($HttpPort)  { $cfg.HttpPort  = $HttpPort }
if ($HttpsPort) { $cfg.HttpsPort = $HttpsPort }
if ($SitePort)  { $cfg.SitePort  = $SitePort }
if ($DbPort)    { $cfg.DbPort    = $DbPort }
$x = $cfg.XamppDir.TrimEnd('\')
$cfg.XamppDir = $x
$repo = $Script:RepoDir
$tmp = Join-Path $env:TEMP 'shinedrive-setup'
New-Item -ItemType Directory -Force $tmp | Out-Null

Write-Host ''
Write-Host '=====================================================' -ForegroundColor White
Write-Host '   ShineDrive website - setup' -ForegroundColor White
Write-Host '=====================================================' -ForegroundColor White
Write-Info "Project folder : $repo"
Write-Info "Server folder  : $x"
Write-Info "Ports          : web $($cfg.HttpPort), online $($cfg.SitePort), database $($cfg.DbPort)"

# ---------- 1. Checks ----------
Write-Step 'Checking this computer'
if (-not [Environment]::Is64BitOperatingSystem) { Stop-WithError 'A 64-bit version of Windows is required.' }
if (-not (Test-Path "$repo\site\wp-content\themes") -or -not (Test-Path "$repo\database\shinedrive.sql")) {
	Stop-WithError "Site files not found in $repo. Run SETUP.bat from inside the downloaded project folder."
}
$drive = (Split-Path -Qualifier $x)
$free = (Get-PSDrive ($drive.TrimEnd(':'))).Free
if ($free -lt 2GB) { Stop-WithError "Not enough disk space on $drive (need about 2 GB free)." }
$marker = "$x\.shinedrive"
if ((Test-Path $x) -and -not (Test-Path $marker) -and (Test-Path "$x\apache")) {
	Stop-WithError "$x already exists (another XAMPP?). Rename or remove it, or run: SETUP.bat -XamppDir D:\shinedrive-xampp"
}
Write-Ok 'Windows 64-bit, disk space OK'

# ---------- 2. Visual C++ runtime ----------
Write-Step 'Checking Microsoft Visual C++ runtime (needed by Apache/PHP)'
$vc = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64' -ErrorAction SilentlyContinue
if (-not $SkipVcRuntime -and (-not $vc -or $vc.Installed -ne 1 -or $vc.Minor -lt 29)) {
	$vcExe = "$tmp\vc_redist.x64.exe"
	Invoke-Download $VC_URL $vcExe
	$sig = Get-AuthenticodeSignature $vcExe
	if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'Microsoft') { Stop-WithError 'The Visual C++ installer signature could not be verified.' }
	Write-Warn2 'Windows will ask for permission (Yes) to install the Microsoft runtime.'
	$p = Start-Process -FilePath $vcExe -ArgumentList '/install', '/quiet', '/norestart' -Verb RunAs -Wait -PassThru
	if ($p.ExitCode -notin 0, 1638, 3010) { Stop-WithError "Visual C++ runtime install failed (code $($p.ExitCode))." }
	Write-Ok 'Visual C++ runtime installed'
} else {
	Write-Ok 'Already installed'
}

# ---------- 3. XAMPP portable ----------
Write-Step 'Installing XAMPP (web server + database)'
if (-not (Test-Path "$x\apache\bin\httpd.exe")) {
	$zip = "$tmp\xampp-portable.zip"
	if (-not (Test-Path $zip) -or (Get-Item $zip).Length -lt 200MB) { Invoke-Download $XAMPP_URL $zip }
	if ((Get-Item $zip).Length -lt 200MB) { Remove-Item $zip -Force; Stop-WithError 'XAMPP download was incomplete. Run SETUP again.' }
	if (-not (Test-Sha256 $zip $XAMPP_SHA256)) { Remove-Item $zip -Force; Stop-WithError 'XAMPP download failed the security check. Run SETUP again.' }
	Write-Info 'Extracting (this takes a minute or two)...'
	$ex = "$tmp\xampp-extract"
	if (Test-Path $ex) { Remove-Item $ex -Recurse -Force }
	New-Item -ItemType Directory -Force $ex | Out-Null
	Invoke-Native { & tar.exe -xf $zip -C $ex 2>&1 | Out-Null }
	if ($LASTEXITCODE -ne 0) { Expand-Archive -Path $zip -DestinationPath $ex -Force }
	New-Item -ItemType Directory -Force (Split-Path $x) -ErrorAction SilentlyContinue | Out-Null
	if (Test-Path $x) { Copy-Item "$ex\xampp\*" $x -Recurse -Force; Remove-Item $ex -Recurse -Force } else { Move-Item "$ex\xampp" $x }
	Push-Location $x
	Invoke-Native { & "$x\php\php.exe" -n -d output_buffering=0 -q install\install.php 2>&1 | Out-Null }
	Pop-Location
	Write-Ok "XAMPP installed in $x"
} else {
	Write-Ok 'Already installed'
}
Set-Content -Path $marker -Value 'Installed by ShineDrive setup' -Encoding ASCII

# ---------- 4. PHP 8.3 ----------
Write-Step 'Installing PHP 8.3'
$phpOk = $false
if (Test-Path "$x\php\php.exe") { $v = & "$x\php\php.exe" -n -r 'echo PHP_VERSION;'; $phpOk = $v -like '8.3.*' }
if (-not $phpOk) {
	$relFile = "$tmp\php-releases.json"
	Invoke-Download 'https://windows.php.net/downloads/releases/releases.json' $relFile
	$rel = (Get-Content $relFile -Raw | ConvertFrom-Json).'8.3'.'ts-vs16-x64'.zip
	$phpZip = "$tmp\$($rel.path)"
	if (-not (Test-Path $phpZip) -or -not (Test-Sha256 $phpZip $rel.sha256)) {
		try { Invoke-Download "https://windows.php.net/downloads/releases/$($rel.path)" $phpZip }
		catch { Invoke-Download "https://windows.php.net/downloads/releases/archives/$($rel.path)" $phpZip }
	}
	if (-not (Test-Sha256 $phpZip $rel.sha256)) { Remove-Item $phpZip -Force; Stop-WithError 'PHP download failed the security check. Run SETUP again.' }
	foreach ($p in (Get-SdProcess 'httpd' $cfg)) { Stop-Process -Id $p.Id -Force }
	if (Test-Path "$x\php82") { Remove-Item "$x\php" -Recurse -Force -ErrorAction SilentlyContinue } else { Rename-Item "$x\php" 'php82' }
	Expand-Archive -Path $phpZip -DestinationPath "$x\php" -Force
	Write-Ok "PHP $($rel.path) installed (old PHP kept in $x\php82)"
} else {
	Write-Ok 'Already installed'
}
# php.ini (always rewritten so settings are correct)
$ini = Get-Content "$x\php\php.ini-production"
$xe = $x -replace '\\', '\\'
$exts = 'bz2|curl|fileinfo|gd|gettext|intl|mbstring|exif|mysqli|openssl|pdo_mysql|pdo_sqlite|sodium|sqlite3|zip|xsl'
$ini = $ini | ForEach-Object {
	$l = $_
	if ($l -match '^;?extension_dir = "ext"') { $l = "extension_dir = `"$x\php\ext`"" }
	elseif ($l -match "^;(extension=($exts))$") { $l = $Matches[1] }
	elseif ($l -match '^memory_limit = ') { $l = 'memory_limit = 512M' }
	elseif ($l -match '^max_execution_time = ') { $l = 'max_execution_time = 300' }
	elseif ($l -match '^post_max_size = ') { $l = 'post_max_size = 64M' }
	elseif ($l -match '^upload_max_filesize = ') { $l = 'upload_max_filesize = 64M' }
	elseif ($l -match '^;?max_input_vars = ') { $l = 'max_input_vars = 5000' }
	elseif ($l -match '^;upload_tmp_dir =') { $l = "upload_tmp_dir = `"$x\tmp`"" }
	elseif ($l -match '^;session.save_path = "/tmp"') { $l = "session.save_path = `"$x\tmp`"" }
	elseif ($l -match '^;date.timezone =') { $l = 'date.timezone = Asia/Karachi' }
	elseif ($l -match '^;?curl.cainfo =') { $l = "curl.cainfo = `"$x\apache\bin\curl-ca-bundle.crt`"" }
	elseif ($l -match '^;?openssl.cafile=') { $l = "openssl.cafile = `"$x\apache\bin\curl-ca-bundle.crt`"" }
	elseif ($l -match '^;opcache.enable=') { $l = 'opcache.enable=1' }
	$l
}
$ini += 'zend_extension=opcache'
Set-Content -Path "$x\php\php.ini" -Value $ini -Encoding ASCII
New-Item -ItemType Directory -Force "$x\tmp" | Out-Null
$v = & "$x\php\php.exe" -r 'echo PHP_VERSION, chr(32), (extension_loaded(chr(105).chr(110).chr(116).chr(108)) && extension_loaded(chr(109).chr(121).chr(115).chr(113).chr(108).chr(105)) && extension_loaded(chr(103).chr(100))) ? chr(111).chr(107) : chr(110).chr(111);'
if ($v -notmatch ' ok$') { Stop-WithError "PHP is not working correctly: $v" }
Write-Ok "php.ini written (PHP $v)"

# ---------- 5. Apache + MySQL configuration ----------
Write-Step 'Configuring the web server and database'
$httpd = "$x\apache\conf\httpd.conf"
$c = Get-Content $httpd -Raw
$c = [regex]::Replace($c, '(?m)^Listen \d+\s*$', "Listen $($cfg.HttpPort)")
$c = [regex]::Replace($c, '(?m)^ServerName localhost:\d+', "ServerName localhost:$($cfg.HttpPort)")
if ($c -notmatch 'httpd-shinedrive\.conf') { $c = $c.TrimEnd() + "`r`n`r`n# ShineDrive online port`r`nInclude `"conf/extra/httpd-shinedrive.conf`"`r`n" }
Set-Content -Path $httpd -Value $c -Encoding ASCII -NoNewline
$ssl = "$x\apache\conf\extra\httpd-ssl.conf"
if (Test-Path $ssl) {
	$s = Get-Content $ssl -Raw
	$s = [regex]::Replace($s, '(?m)^Listen \d+', "Listen $($cfg.HttpsPort)")
	$s = [regex]::Replace($s, '_default_:\d+', "_default_:$($cfg.HttpsPort)")
	$s = [regex]::Replace($s, 'ServerName www\.example\.com:\d+', "ServerName www.example.com:$($cfg.HttpsPort)")
	Set-Content -Path $ssl -Value $s -Encoding ASCII -NoNewline
}
$xf = $x -replace '\\', '/'
# PHP 8.3's intl and sodium extensions need helper DLLs that Apache can't find on its own: preload them.
$xc = "$x\apache\conf\extra\httpd-xampp.conf"
if (Test-Path $xc) {
	$t = Get-Content $xc -Raw
	$t = [regex]::Replace($t, '(?ms)^# ShineDrive PHP helper DLLs\r?\n(LoadFile [^\r\n]*\r?\n)*', '')
	$dlls = @(Get-ChildItem "$x\php" -Filter 'icu*.dll' | Sort-Object { switch -Regex ($_.Name) { '^icudt' {0} '^icuuc' {1} default {2} } }, Name)
	$dlls += @(Get-ChildItem "$x\php" -Filter 'libsodium.dll')
	if ($dlls.Count) {
		$block = "# ShineDrive PHP helper DLLs`r`n" + (($dlls | ForEach-Object { 'LoadFile "' + ($_.FullName -replace '\\', '/') + '"' }) -join "`r`n") + "`r`n"
		$t = [regex]::Replace($t, '(?m)^(LoadModule php_module)', ($block -replace '\$', '$$$$') + '$1')
		Set-Content -Path $xc -Value $t -Encoding ASCII -NoNewline
	}
}
$vh = (Get-Content "$repo\scripts\templates\httpd-shinedrive.conf" -Raw).Replace('{{SITE_PORT}}', "$($cfg.SitePort)").Replace('{{XAMPP}}', $xf)
Set-Content -Path "$x\apache\conf\extra\httpd-shinedrive.conf" -Value $vh -Encoding ASCII
New-Item -ItemType Directory -Force "$x\shinedrive-public" | Out-Null
Set-Content -Path "$x\shinedrive-public\index.html" -Value '<!DOCTYPE html><meta http-equiv="refresh" content="0;url=/shinedrive/"><a href="/shinedrive/">ShineDrive</a>' -Encoding ASCII
$myini = "$x\mysql\bin\my.ini"
$m = Get-Content $myini -Raw
$m = [regex]::Replace($m, '(?m)^port\s*=\s*\d+', "port=$($cfg.DbPort)")
if ($m -notmatch '(?m)^bind-address') { $m = [regex]::Replace($m, '(?m)^\[mysqld\]\s*$', "[mysqld]`r`nbind-address=127.0.0.1", 1) }
Set-Content -Path $myini -Value $m -Encoding ASCII -NoNewline
$t = Invoke-Native { & "$x\apache\bin\httpd.exe" -t 2>&1 | ForEach-Object { "$_" } }
if ("$t" -notmatch 'Syntax OK') { Stop-WithError "Web server configuration problem: $t" }
Write-Ok "Web on port $($cfg.HttpPort), online-only port $($cfg.SitePort), database on 127.0.0.1:$($cfg.DbPort)"

# ---------- 6. Tools ----------
Write-Step 'Downloading tools (WP-CLI, Cloudflare tunnel)'
New-Item -ItemType Directory -Force "$x\wp-cli", "$x\cloudflared" | Out-Null
if (-not (Test-Path "$x\wp-cli\wp-cli.phar")) { Invoke-Download $WPCLI_URL "$x\wp-cli\wp-cli.phar" }
if (-not (Test-Path "$x\cloudflared\cloudflared.exe")) { Invoke-Download $CLOUDFLARED_URL "$x\cloudflared\cloudflared.exe" }
$sig = Get-AuthenticodeSignature "$x\cloudflared\cloudflared.exe"
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'Cloudflare') {
	Remove-Item "$x\cloudflared\cloudflared.exe" -Force
	Stop-WithError 'The Cloudflare tool signature could not be verified. Run SETUP again.'
}
Write-Ok 'WP-CLI and cloudflared ready (cloudflared signature verified)'

# ---------- 7. WordPress ----------
Write-Step "Installing WordPress $WP_VERSION and linking the site files"
$site = "$x\htdocs\shinedrive"
New-Item -ItemType Directory -Force $site | Out-Null
if (-not (Test-Path "$site\wp-includes\version.php")) {
	Invoke-Native { & "$x\php\php.exe" "$x\wp-cli\wp-cli.phar" core download "--version=$WP_VERSION" --skip-content --force "--path=$site" 2>&1 | ForEach-Object { Write-Info "$_" } }
	if (-not (Test-Path "$site\wp-includes\version.php")) { Stop-WithError 'WordPress download failed. Run SETUP again.' }
}
$wc = "$site\wp-content"
$item = Get-Item $wc -Force -ErrorAction SilentlyContinue
if ($item -and -not ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -and
	-not (Get-ChildItem $wc -Recurse -File -Force | Where-Object { $_.Name -ne 'index.php' })) {
	# Only WordPress's empty placeholder folder (index.php files) - remove it quietly.
	Remove-Item $wc -Recurse -Force
	$item = $null
}
if ($item -and -not ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
	$old = "$site\wp-content-old-" + (Get-Date -Format 'yyyyMMddHHmmss')
	Rename-Item $wc (Split-Path $old -Leaf)
	Write-Warn2 "An existing wp-content folder was renamed to $old"
	$item = $null
}
if ($item -and (@($item.Target)[0] -ne "$repo\site\wp-content")) { cmd /c rmdir "$wc" | Out-Null; $item = $null }
if (-not $item) { New-Item -ItemType Junction -Path $wc -Target "$repo\site\wp-content" | Out-Null }
New-Item -ItemType Directory -Force "$repo\site\wp-content\uploads", "$repo\site\wp-content\upgrade" | Out-Null
# wp-config.php with fresh secret keys
if (-not (Test-Path "$site\wp-config.php") -or -not (Select-String -Path "$site\wp-config.php" -Pattern 'SHINEDRIVE_DB_URL' -Quiet)) {
	$keys = 'AUTH_KEY', 'SECURE_AUTH_KEY', 'LOGGED_IN_KEY', 'NONCE_KEY', 'AUTH_SALT', 'SECURE_AUTH_SALT', 'LOGGED_IN_SALT', 'NONCE_SALT'
	$salts = ($keys | ForEach-Object { $k = & "$x\php\php.exe" -r 'echo bin2hex(random_bytes(32));'; "define( '$_', '$k' );" }) -join "`r`n"
	$portSuffix = if ($cfg.HttpPort -eq 80) { '' } else { ":$($cfg.HttpPort)" }
	$wpc = (Get-Content "$repo\scripts\templates\wp-config.template.php" -Raw).Replace('{{SALTS}}', $salts).Replace('{{DB_PORT}}', "$($cfg.DbPort)").Replace('{{HTTP_PORT_SUFFIX}}', $portSuffix)
	[IO.File]::WriteAllText("$site\wp-config.php", $wpc, (New-Object System.Text.UTF8Encoding($false)))
	Write-Ok 'wp-config.php created'
} else {
	Write-Ok 'wp-config.php already present'
}
$ht = @'
# BEGIN WordPress
<IfModule mod_rewrite.c>
RewriteEngine On
RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]
RewriteBase /shinedrive/
RewriteRule ^index\.php$ - [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /shinedrive/index.php [L]
</IfModule>
# END WordPress
'@
Set-Content -Path "$site\.htaccess" -Value $ht -Encoding ASCII
Write-Ok "WordPress ready in $site"
Save-SdConfig $cfg

# ---------- 8. Database ----------
Write-Step 'Setting up the database'
$mysql = "$x\mysql\bin\mysql.exe"
# Start the database and make sure it really answers (restart it if it doesn't).
function Wait-SdDb {
	for ($attempt = 1; $attempt -le 3; $attempt++) {
		Start-SdMySql $cfg
		for ($i = 0; $i -lt 15; $i++) {
			$ok = Invoke-Native { & $mysql -u root -h 127.0.0.1 -P $cfg.DbPort -N -e 'SELECT 1;' 2>$null }
			if ("$ok".Trim() -eq '1') { return }
			Start-Sleep -Seconds 1
		}
		Write-Info "Database not answering yet, restarting it (try $attempt of 3)..."
		Stop-SdServers $cfg
	}
	Stop-WithError "The database did not start. See $x\mysql\data\mysql_error.log"
}
Wait-SdDb
$exists = Invoke-Native { & $mysql -u root -h 127.0.0.1 -P $cfg.DbPort -N -e "SHOW DATABASES LIKE 'shinedrive';" 2>$null }
$doImport = $true
if ($exists) {
	if (-not $Yes) {
		Write-Warn2 'A ShineDrive database already exists on this computer.'
		$ans = Read-Host '    Replace it with the version from the project folder (database\shinedrive.sql)? Type Y for yes, N to keep the current one'
		$doImport = ($ans -match '^[Yy]')
	}
}
if ($doImport) {
	$sql = "$repo\database\shinedrive.sql"
	$imported = $false
	for ($attempt = 1; $attempt -le 2 -and -not $imported; $attempt++) {
		if ($attempt -gt 1) { Write-Info 'Import failed, trying once more...'; Wait-SdDb }
		Invoke-Native { & $mysql -u root -h 127.0.0.1 -P $cfg.DbPort -e 'DROP DATABASE IF EXISTS shinedrive; CREATE DATABASE shinedrive CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;' }
		cmd /c "`"$mysql`" -u root -h 127.0.0.1 -P $($cfg.DbPort) --default-character-set=utf8mb4 shinedrive < `"$sql`""
		$imported = ($LASTEXITCODE -eq 0)
	}
	if (-not $imported) { Stop-WithError 'Database import failed. Run SETUP again.' }
	Write-Ok 'Database imported from database\shinedrive.sql'
} else {
	Write-Ok 'Kept the existing database'
}
# Wordfence: read real visitor IPs from Cloudflare.
Invoke-Native { & $mysql -u root -h 127.0.0.1 -P $cfg.DbPort shinedrive -e "INSERT INTO wp_wfconfig (name, val, autoload) VALUES ('howGetIPs', 'HTTP_CF_CONNECTING_IP', 'yes') ON DUPLICATE KEY UPDATE val = 'HTTP_CF_CONNECTING_IP';" 2>$null }

# ---------- 9. Check ----------
Write-Step 'Testing the website'
Start-SdApache $cfg
if (-not (Wait-Port $cfg.SitePort 20)) { Stop-WithError "The online-only port $($cfg.SitePort) did not open." }
$base = if ($cfg.HttpPort -eq 80) { 'http://localhost' } else { "http://localhost:$($cfg.HttpPort)" }
# The very first page load on a new PC can take a few minutes (Windows scans the new files once).
Write-Info 'Opening the website for the first time (this can take a few minutes)...'
$r = $null; $lastErr = ''
for ($try = 1; $try -le 5 -and -not $r; $try++) {
	try { $r = Invoke-WebRequest "$base/shinedrive/" -UseBasicParsing -TimeoutSec 180 }
	catch { $lastErr = $_.Exception.Message; Write-Info "Still warming up (try $try of 5)..."; Start-Sleep -Seconds 5 }
}
if (-not $r) { Stop-SdServers $cfg; Stop-WithError "The website did not respond: $lastErr. Run SETUP again." }
if ($r.StatusCode -ne 200 -or $r.Content -notmatch 'ShineDrive') { Stop-SdServers $cfg; Stop-WithError "The website returned an unexpected page (status $($r.StatusCode))." }
Write-Ok "Website works at $base/shinedrive/"
Stop-SdServers $cfg

Write-Host ''
Write-Host '=====================================================' -ForegroundColor Green
Write-Host '   SETUP COMPLETE' -ForegroundColor Green
Write-Host '   Double-click "Start ShineDrive.bat" to run the website.' -ForegroundColor Green
Write-Host '   Double-click "Stop ShineDrive.bat" to stop it.' -ForegroundColor Green
Write-Host '=====================================================' -ForegroundColor Green
