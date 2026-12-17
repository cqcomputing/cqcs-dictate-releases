# Downloads the latest CQCS Dictate test version (0.3.0) and installs it for the signed-in user. No sign-in and no admin rights needed.
# Run in a normal PowerShell window (not "as administrator").
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes the download many times slower
$File   = 'CQCS-Dictate-Setup-0.3.0.exe'
$Url    = "https://github.com/cqcomputing/cqcs-dictate-releases/releases/download/v0.3.0-beta.1/$File"
$Sha256 = '47fe1808495b21bee6ffba0ce0b105abed4016e1d2f6fbd6e60f94ddac8a0717'
$Setup  = Join-Path $env:TEMP $File

Write-Host "Downloading $File (353 MB)..."
Invoke-WebRequest -Uri $Url -OutFile $Setup -UseBasicParsing
if ((Get-FileHash $Setup -Algorithm SHA256).Hash -ne $Sha256) { throw 'Checksum mismatch: file not installed' }

Write-Host 'Installing...'
$p = Start-Process $Setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru
$null = $p.Handle; $p.WaitForExit()   # not -Wait: that also waits for the app itself
if ($p.ExitCode -ne 0) { throw "Installer exit code $($p.ExitCode)" }
Remove-Item $Setup -Force
Write-Host 'CQCS Dictate 0.3.0 (test version) is installed and running. Hold Right Alt, wait for the red label, talk, let go. (If it was already installed, your old talk key is kept: change it in Settings.) From here on it updates itself.'
