# CQCS Dictate

Talk instead of typing, on Windows. Hold **Ctrl+Alt+D**, speak, let go, and your words are
typed wherever the cursor is. It runs fully on your own PC using the Cohere Transcribe 2 Nano
speech model: no account, no cloud service and no internet connection once it is installed.

This repository holds the installer downloads. Made by
[CQ Computing Solutions](https://cqcomputing.com.au), Emerald, Central Queensland.

## Install

Open PowerShell (a normal window, not "as administrator") and paste:

```powershell
irm https://raw.githubusercontent.com/cqcomputing/cqcs-dictate-releases/main/Install-CQCSDictate.ps1 | iex
```

It downloads the installer (335 MB), checks it against the published checksum and installs it
for the person signed in. No admin rights are needed.

Or download `CQCS-Dictate-Setup-0.1.2.exe` from
[Releases](https://github.com/cqcomputing/cqcs-dictate-releases/releases/latest) and run it. The
installer is not code-signed yet, so Windows SmartScreen asks once ("More info", then
"Run anyway").

Silent install, for Intune, Syncro or a script, run as the signed-in user:

```bat
CQCS-Dictate-Setup-0.1.2.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

## Using it

There is no window to open. A small microphone icon sits near the clock. Click where you want
the words to go, hold Ctrl+Alt+D, talk, and let go. To change the hotkey or any other
setting, click the icon and choose Settings.

The full guide is in [GUIDE.md](GUIDE.md): installing, how it works, changing the hotkey, every
setting, troubleshooting, removing it, and what has and has not been tested.

## Needs

Windows 11, 64-bit (tested; Windows 10 should work but has not been tested), about 410 MB of
disk space and any microphone Windows can see.

## Updates

From 0.3.0 (now a test version) the app updates itself, and can be told not to: `update.json` here is the
signed file it reads. 0.1.2 and 0.2 never go online. To update those, check
[Releases](https://github.com/cqcomputing/cqcs-dictate-releases/releases) and run the newer
installer over the top of the old one.

## Licence

CQCS Dictate is MIT licensed ([LICENSE](LICENSE)). The speech model and the other parts inside
the installer are listed with their licences in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

Questions: admin@cqcomputing.com.au or 0409 619 681.
