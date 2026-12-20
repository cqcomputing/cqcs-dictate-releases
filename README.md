# CQCS Dictate

Talk instead of typing, on Windows. Hold **Right Alt**, speak, let go, and your words are
typed wherever the cursor is. Your speech is turned into text on your own PC by the Cohere
Transcribe 2 Nano speech model: no account, and the sound never leaves the PC.

It goes online for three things, and each can be switched off or left unused: to look for a newer
version of itself; smart formatting, which is off until you turn it on; and Connect this PC, once,
when you press that button on the CQCS Dictate website.

Clients of CQ Computing Solutions can sign in at [dictate.cqcomputing.au](https://dictate.cqcomputing.au)
with their work Microsoft account for the guide, updates, feature requests and **Connect this PC**,
which turns smart formatting on with no address or key to type. The illustrated guide (PDF) is attached to
each release.

This repository holds the installer downloads. Made by
[CQ Computing Solutions](https://cqcomputing.com.au), Emerald, Central Queensland.

## Install

Open PowerShell (a normal window, not "as administrator") and paste:

```powershell
irm https://raw.githubusercontent.com/cqcomputing/cqcs-dictate-releases/main/Install-CQCSDictate.ps1 | iex
```

It downloads the installer (about 354 MB), checks it against the published checksum and installs it
for the person signed in. No admin rights are needed.

Or download `CQCS-Dictate-Setup-0.7.0.exe` from
[Releases](https://github.com/cqcomputing/cqcs-dictate-releases/releases/latest) and run it. The
installer is not code-signed yet, so Windows SmartScreen asks once ("More info", then
"Run anyway").

Silent install, for Intune, Syncro or a script, run as the signed-in user:

```bat
CQCS-Dictate-Setup-0.7.0.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

## Using it

History opens the first time. After that, Dictate runs from the microphone icon near the clock. Click where you want
the words to go, hold Right Alt on its own, wait for the label to say "Listening", talk, and
let go. To change the talk key or any other setting, click the icon and choose Settings.

The guide is in [GUIDE.md](GUIDE.md): how to use it, the settings window, formatting, updates,
every setting and what to do when something is not right. In 0.7, use History to find or recover a dictation. [Your voice](guide-v07-voice.md)
covers personal spellings, company words and creating a writing profile from a Markdown file.
[Learning from corrections](guide-v06-learning.md) explains what stays on your PC and how to control sharing.

## Needs

Windows 11, 64-bit (tested; Windows 10 should work but has not been tested), about 400 MB of
disk space and any microphone Windows can see.

## Updates

From 0.3.0 the app updates itself, and can be told not to: `update.json` here is the
signed file it reads. 0.1.2 and 0.2 never go online. To update those, check
[Releases](https://github.com/cqcomputing/cqcs-dictate-releases/releases) and run the newer
installer over the top of the old one.

## Licence

CQCS Dictate is MIT licensed ([LICENSE](LICENSE)). The speech model and the other parts inside
the installer are listed with their licences in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

Questions: admin@cqcomputing.com.au or 0409 619 681.
