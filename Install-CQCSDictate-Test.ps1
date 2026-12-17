# Downloads the latest CQCS Dictate test version (0.2.1) and installs it for the signed-in user. No sign-in and no admin rights needed.
# Run in a normal PowerShell window (not "as administrator").
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes the download many times slower
$File   = 'CQCS-Dictate-Setup-0.2.1.exe'
$Url    = "https://github.com/cqcomputing/cqcs-dictate-releases/releases/download/v0.2.1-beta.1/$File"
$Sha256 = '1c579f47ad50b5ec71549df099c532decc109a52c07af013d57fb726daf1a4fe'
$Setup  = Join-Path $env:TEMP $File

Write-Host "Downloading $File (353 MB)..."
Invoke-WebRequest -Uri $Url -OutFile $Setup -UseBasicParsing
if ((Get-FileHash $Setup -Algorithm SHA256).Hash -ne $Sha256) { throw 'Checksum mismatch: file not installed' }

Write-Host 'Installing...'
$p = Start-Process $Setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru
$null = $p.Handle; $p.WaitForExit()   # not -Wait: that also waits for the app itself
if ($p.ExitCode -ne 0) { throw "Installer exit code $($p.ExitCode)" }
Remove-Item $Setup -Force
Write-Host 'CQCS Dictate 0.2.1 (test version) is installed and running. Hold Right Alt, wait for the red label, talk, let go. (If it was already installed, your old talk key is kept: change it in Settings.)'
