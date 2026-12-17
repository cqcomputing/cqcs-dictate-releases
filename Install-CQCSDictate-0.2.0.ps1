# Downloads the CQCS Dictate 0.2.0 test version and installs it for the signed-in user. No sign-in and no admin rights needed.
# Run in a normal PowerShell window (not "as administrator").
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes the download many times slower
$File   = 'CQCS-Dictate-Setup-0.2.0.exe'
$Url    = "https://github.com/cqcomputing/cqcs-dictate-releases/releases/download/v0.2.0-beta.1/$File"
$Sha256 = '63e7bfc39000793299f885ead68d73424546fa553c80393572bdcf03b113c3b9'
$Setup  = Join-Path $env:TEMP $File

Write-Host "Downloading $File (353 MB)..."
Invoke-WebRequest -Uri $Url -OutFile $Setup -UseBasicParsing
if ((Get-FileHash $Setup -Algorithm SHA256).Hash -ne $Sha256) { throw 'Checksum mismatch: file not installed' }

Write-Host 'Installing...'
$p = Start-Process $Setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru
$null = $p.Handle; $p.WaitForExit()   # not -Wait: that also waits for the app itself
if ($p.ExitCode -ne 0) { throw "Installer exit code $($p.ExitCode)" }
Remove-Item $Setup -Force
Write-Host 'CQCS Dictate 0.2.0 (test version) is installed and running. Hold your talk key (Ctrl+Alt+D unless you changed it), talk, let go.'
