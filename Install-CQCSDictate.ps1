# Downloads CQCS Dictate and installs it for the signed-in user. No sign-in and no admin rights needed.
# Run in a normal PowerShell window (not "as administrator").
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes the download many times slower
$File   = 'CQCS-Dictate-Setup-0.1.2.exe'
$Url    = "https://github.com/cqcomputing/cqcs-dictate-releases/releases/download/v0.1.2/$File"
$Sha256 = '686d9341b935a21fb2e1a960e719117d8ce423daa14d20ca72c0ad3b363e329c'
$Setup  = Join-Path $env:TEMP $File

Write-Host "Downloading $File (335 MB)..."
Invoke-WebRequest -Uri $Url -OutFile $Setup -UseBasicParsing
if ((Get-FileHash $Setup -Algorithm SHA256).Hash -ne $Sha256) { throw 'Checksum mismatch: file not installed' }

Write-Host 'Installing...'
$p = Start-Process $Setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru
$null = $p.Handle; $p.WaitForExit()   # not -Wait: that also waits for the app itself
if ($p.ExitCode -ne 0) { throw "Installer exit code $($p.ExitCode)" }
Remove-Item $Setup -Force
Write-Host 'CQCS Dictate is installed and running. Hold Ctrl+Alt+D, talk, let go. (If an older version was installed, your old hotkey is kept.)'
