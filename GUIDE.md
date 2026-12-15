# CQCS Dictate: full guide

Version 0.1.1, Windows. How to install it, how it works, how to use it, and how to change the hotkey and the other settings.

A branded PDF of this guide is kept with the CQ Computing Solutions documents. The one-page version is [USER-GUIDE.md](USER-GUIDE.md); rollout detail is in [DEPLOY-MSP.md](DEPLOY-MSP.md).

## What it is and how it works

CQCS Dictate lets you talk instead of type. Hold a key, speak, let go, and your words appear wherever the cursor is: an email, a Word document, a chat box or a web form. All of the work happens on your own PC.

- **About 1 second.** For 10 seconds of speech, 4-core CPU
- **Offline.** No internet needed, ever
- **14 languages.** English by default
- **No admin.** Installs per user

### What happens when you hold the key

1. **You hold the hotkey** (Ctrl+Alt+Space unless you change it). Windows tells the app. A small red "Listening" label appears at the bottom of the screen and the tray icon turns red.
2. **The microphone opens.** The app records what you say, in memory only. Nothing is written to disk.
3. **You let go.** The microphone closes straight away. The label turns blue and reads "Transcribing".
4. **The speech model turns the sound into text.** It runs on your PC's processor. It adds punctuation and capital letters, and leaves out ums, ahs and repeated words.
5. **The text is pasted where your cursor is.** The app puts the text on the clipboard, sends Ctrl+V, then puts back whatever you had copied before. A space is added after each piece so you can keep going.

### Why it is built this way

**It runs on your PC**

The speech model is a 335 MB file inside the installer. There is no account, no subscription and no cloud service. It works on a plane, on a site with no reception, or with the network cable out.

**Nothing is kept**

There are no recordings and no history of what you said. The app keeps one small log with timings and error messages. Your words are never written to it.

**It does not watch your keyboard**

The app asks Windows to tell it about one key combination. It is never given your ordinary typing. The microphone is only open while you hold the hotkey.

**It cannot go online**

The networking parts of the app's runtime are removed before it ships, so it has no way to open a network connection. No firewall rule is needed.

### What people use it for

- **Emails and replies.** Say it the way you would say it to the person, then tidy up.
- **Job notes and reports.** Get the detail down while it is fresh.
- **Chat and Teams messages.** Quicker than typing a paragraph.
- **Forms and web pages.** It works in any box you can paste into.

> **Version 0.1.1 is the current release.** The app has been installed and tested end to end on a Windows 11 test machine, using a recorded clip in place of a live microphone. The last section lists what has and has not been tested yet.

## Installing on one PC

One installer does everything. It installs for the person signed in, needs no administrator password and no internet connection, and takes under a minute.

### What you need

|  |  |
| --- | --- |
| Windows | Windows 11, 64-bit. See the table at the bottom of this page for other PCs. |
| Space and memory | About 410 MB of disk space. About 330 MB of memory while it runs. |
| Microphone | Any microphone Windows can see: built in, headset or USB. |
| Not needed | Administrator rights, internet access, a graphics card, an account or a licence key. |

### Steps

1. **Get the installer.** The file is `CQCS-Dictate-Setup-0.1.1.exe` (335 MB). Download it from `github.com/cqcomputing/cqcs-dictate-releases`, or CQ Computing Solutions will put it on the PC.
2. **Double-click it.** Windows may show a blue "Windows protected your PC" box, because the installer is not yet code-signed. Click **More info**, then **Run anyway**.
3. **Click Next, then Install.** Leave "Start CQCS Dictate when I sign in to Windows" ticked so it is always ready.
4. **Click Finish.** The app starts. A dark microphone icon appears near the clock. You may need to click the small **^** arrow to see it.
5. **Wait about 15 seconds the first time** while the speech model loads. A message near the clock says "CQCS Dictate is ready".

### Check it is working

1. Open Notepad and click in the empty page.
2. Hold **Ctrl+Alt+Space**. A red "Listening" label appears near the bottom of the screen.
3. Say a sentence, then let go. The label turns blue, then your sentence appears in Notepad.
> **If you see "No sound came from the microphone".** The microphone is muted or Windows is blocking it. Check the mute button, then Windows Settings, Privacy & security, Microphone, and turn on "Let desktop apps access your microphone".

### Which PCs it suits

| PC | Status |
| --- | --- |
| Windows 11, Intel or AMD, 64-bit | **Tested.** This is the proven case. |
| Windows 10, 64-bit | Should work. Not tested. |
| Snapdragon (ARM) PCs | The same installer should run, more slowly. Not tested. |
| With or without a graphics card | Either is fine. Only running on the processor has been tested. |

## Installing on many PCs

The same installer runs silently, with no screens and no prompts. It installs, sets the app to start with Windows and starts it. Always run it as the signed-in user, never as SYSTEM, or it lands in the wrong profile.

### The silent command

```text
CQCS-Dictate-Setup-0.1.1.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

| Add this switch | To do this |
| --- | --- |
| `/TASKS=""` | Do not start with Windows |
| `/NOSTART=1` | Do not launch the app when the install finishes |

### Syncro

Create a PowerShell script, set **Run as: Logged-in user**, and paste this. It downloads the installer from our public GitHub page, with no sign-in. The same script works by hand in a PowerShell window.

```text
$File   = 'CQCS-Dictate-Setup-0.1.1.exe'
$Url    = "https://github.com/cqcomputing/cqcs-dictate-releases/releases/download/v0.1.1/$File"
$Sha256 = '44ad75fde7d1b0d4c6aea37c2196f7e8659538e2fc3fbd04b0baf22c810603f8'
$Setup  = Join-Path $env:TEMP $File
$ProgressPreference = 'SilentlyContinue'   # the progress bar slows the download a lot
Invoke-WebRequest -Uri $Url -OutFile $Setup -UseBasicParsing
if ((Get-FileHash $Setup -Algorithm SHA256).Hash -ne $Sha256) {
    Write-Error 'Checksum mismatch'; exit 1
}
$Switches = '/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART'
$p = Start-Process $Setup -ArgumentList $Switches -PassThru
$null = $p.Handle; $p.WaitForExit()   # not -Wait: that also waits for the app itself
Remove-Item $Setup -Force
if ($p.ExitCode -ne 0) { Write-Error "Installer exit code $($p.ExitCode)"; exit 1 }
Write-Output 'CQCS Dictate installed'
```

### Intune (Win32 app)

1. Put the installer in an empty folder and wrap it with Microsoft's `IntuneWinAppUtil.exe`.
2. Apps, Windows, Add, Windows app (Win32). Upload the `.intunewin` file.
3. Install command: the silent command above. Uninstall command: the one under "Removing".
4. Install behaviour: **User**. Requirements: 64-bit, Windows 10 1809 or later.
5. Detection: registry key `HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\{B5E0C2B4-6C0F-4D7C-9D2B-0C1D7E5A9F31}_is1`, value `DisplayVersion`, 0.1.1 or later. Assign to a user group.

- **USB or no internet.** Copy the installer across and run it. The model is inside and nothing is downloaded.
- **Same settings for everyone.** The script can write the settings file before the app first runs. See "The settings file and languages".

The silent install, upgrade and uninstall were tested on Windows 11. The Syncro and Intune steps use those tested commands but have not yet been run through either tool.

## Using it

There is no window to open and nothing to switch on. If the microphone icon is near the clock, it is ready.

- **Step 1.** Click
 Click where you want the words to go, the same as if you were about to type.

- **Step 2.** Hold and talk
 Hold Ctrl+Alt+Space and speak normally. A red "Listening" label shows while it hears you.

- **Step 3.** Let go
 The label turns blue for a moment, then your words appear at the cursor.

### What you see

| Tray icon | Label on screen | What it means |
| --- | --- | --- |
| Dark grey | None | Ready. Waiting for the hotkey. |
| Red | "Listening" | The microphone is open and recording. |
| Blue | "Transcribing" | Turning your speech into text. Usually about a second. |

### Getting good results

- **Speak normally.** There is no need to slow down or say "comma" and "full stop". Punctuation and capitals are added for you.
- **A sentence or a paragraph at a time** works best. You can go for up to 5 minutes in one hold.
- **Ums and repeats are removed.** To keep every word, set `transcript_style` to "verbatim".
- **Keep going.** A space is added after each piece, so the next one follows on cleanly.
- **Your clipboard is safe.** Whatever you had copied is put back after the paste: text, pictures or files.
- **Rather press than hold?** Set `mode` to "toggle": press once to start, once more to stop.
- **Check names and jargon.** Unusual words may need a quick fix by hand before you send.
- **A headset helps** in a noisy room. Closer to the microphone beats louder.

### The tray menu

Click the microphone icon near the clock (left or right click) to open the menu.

| Menu item | What it does |
| --- | --- |
| **Settings** | Opens the settings file in Notepad. Change a value, save, and it takes effect within a few seconds. |
| **Open log** | Opens the log file. It holds timings and error messages, never your words. |
| **Start with Windows** | Ticked means the app starts when you sign in. Click to turn it on or off. |
| **Quit** | Closes the app. Start it again from the Start menu: type "CQCS Dictate". |

> **Where it will not work.** Windows does not let a normal app type into a program that was opened with "Run as administrator". Use it in ordinary windows. If one program ignores the paste, try the "type" method in "All the settings".

## Changing the hotkey

The hotkey is one line in a settings file. Change the line, save the file, and the new key works a few seconds later. There is nothing to restart.

### How to change it

1. **Open the settings.** Click the microphone icon near the clock, then click **Settings**. The file opens in Notepad.
2. **Find the hotkey line.** It is near the top and looks like this: `hotkey = "ctrl+alt+space"`
3. **Type the keys you want between the quote marks**, joined with plus signs. For example: `hotkey = "ctrl+shift+d"`
4. **Save** (Ctrl+S). Within a few seconds the new hotkey is live. Hover over the tray icon to see the current one.

### The rules

- **One normal key**, plus any of the helper keys: `ctrl`, `alt`, `shift`, `win`.
- **Join them with +** and keep the quote marks. Capitals do not matter.
- **A letter or number needs a helper key.** "d" on its own is refused, because it would block normal typing.
- **These can be used on their own:** F1 to F24, `pause`, `scrolllock`, `insert`, `capslock`.

### Keys you can use

|  |  |
| --- | --- |
| Letters and numbers | `a` to `z`, `0` to `9` |
| Function keys | `f1` to `f24` |
| Named keys | `space` `enter` `tab` `esc` `backspace` `insert` `delete` `home` `end` `pageup` `pagedown` `left` `right` `up` `down` `pause` `scrolllock` `capslock` |
| Punctuation | ``` `-` `=` `[` `]` `;` `'` `,` `.` `/` |

### Good choices

| Setting | Why |
| --- | --- |
| `"ctrl+alt+space"` | The default. One hand |
| `"ctrl+shift+d"` | D for dictate |
| `"f9"` | One key, rarely used |
| `"pause"` | A key nothing else wants |

### Ones to avoid

| Setting | Why |
| --- | --- |
| `"ctrl+space"` | Excel: select a column |
| `"win+h"` | Windows voice typing |
| `"ctrl+c"` | Copy stops working |
| `"ctrl+alt+e"` | A symbol on some keyboards |

> **If the hotkey is taken.** A message says "The hotkey ... is already used by another app". Another program got there first, so pick a different one. Claude Desktop uses Ctrl+Alt+Space: if you run both, change this one. If you make a typo, the app goes back to Ctrl+Alt+Space and a message beginning "hotkey:" tells you why.

## All the settings

Everything is in one small text file. Open it from the tray menu (Settings), or find it at `%APPDATA%\CQCS Dictate\config.toml`. Each setting has a short explanation written above it in the file.

- **Save and it applies** within a few seconds. No restart.
- **A mistake never stops the app.** That one setting goes back to its default and a message tells you.
- **Delete a line** to put that setting back to its default.
- **Delete the whole file** and a fresh one is written next time the app starts.

| Setting | What it does | Choices | Default |
| --- | --- | --- | --- |
| `hotkey` | The keys that start dictation. See "Changing the hotkey". | Helper keys plus one key | `"ctrl+alt+space"` |
| `mode` | Hold while you talk, or press once to start and again to stop. | `"hold"` `"toggle"` | `"hold"` |
| `language` | The language you speak. "auto" works it out each time. | See the languages table | `"en"` |
| `transcript_style` | "clean" drops ums, ahs and repeated words. "verbatim" keeps everything. | `"clean"` `"verbatim"` | `"clean"` |
| `paste_method` | "clipboard" pastes with Ctrl+V and restores your clipboard (instant). "type" sends keystrokes and never touches the clipboard (about 3 seconds for a long paragraph). | `"clipboard"` `"type"` | `"clipboard"` |
| `microphone` | Part of a microphone's name, such as "Jabra". Empty means the Windows default. | Any text | `""` |
| `sounds` | A short sound when listening starts and stops. | `true` `false` | `false` |
| `device` | "auto" uses a graphics card if a suitable one is found, otherwise the processor. | `"auto"` `"cpu"` `"gpu"` | `"auto"` |
| `threads` | Processor threads used for transcription. 0 picks automatically. | 0 to 64 | `0` |
| `model` | The speech model file. Leave it alone unless you add another model. | A file name or full path | The built-in model |

> **Writing values.** Text needs quote marks: `mode = "toggle"`. The words `true` and `false` and numbers do not: `sounds = true`. Lines starting with # are notes and are ignored.

## The settings file and languages

This is the whole settings file as the app writes it the first time it runs. The grey lines are notes. The other ten lines are the settings.

```text
# CQCS Dictate settings.
# Save this file and the app picks up the change within a few seconds.
# Delete a line (or the whole file) to go back to the default.

# The key combination that starts dictation. Examples: "ctrl+alt+space", "ctrl+shift+d", "f9".
# Modifiers: ctrl, alt, shift, win. It needs one normal key as well.
hotkey = "ctrl+alt+space"

# "hold"   = hold the hotkey while you talk, let go to finish.
# "toggle" = press once to start, press again to finish.
mode = "hold"

# Spoken language: en, fr, de, it, es, pt, el, nl, pl, zh, ja, ko, vi, ar, or "auto" to detect.
language = "en"

# "clean" leaves out ums, ahs and repeated words. "verbatim" keeps everything.
transcript_style = "clean"

# Model file in the models folder (or a full path). The larger Q8_0 file is slower and scored the same in our test.
model = "cohere-transcribe-2.0-nano-Q4_K_M.gguf"

# "auto" uses a graphics card if a suitable one is found, otherwise the CPU. Or force "cpu" / "gpu".
device = "auto"

# CPU threads for transcription. 0 picks automatically.
threads = 0

# Microphone. "" uses the Windows default. Otherwise part of the device name, e.g. "Jabra".
microphone = ""

# "clipboard" pastes with Ctrl+V and then puts your old clipboard back (fast, works almost everywhere).
# "type" sends the text as keystrokes (slower, leaves the clipboard alone).
paste_method = "clipboard"

# Play a short sound when recording starts and stops.
sounds = false
```

### Languages

| Code | Language | Code | Language |
| --- | --- | --- | --- |
| `en` | English | `nl` | Dutch |
| `fr` | French | `pl` | Polish |
| `de` | German | `zh` | Chinese |
| `it` | Italian | `ja` | Japanese |
| `es` | Spanish | `ko` | Korean |
| `pt` | Portuguese | `vi` | Vietnamese |
| `el` | Greek | `ar` | Arabic |

Only English has been tested by us.

### Same settings on every PC

Put a `config.toml` with just the lines you want to change in `%APPDATA%\CQCS Dictate` before the app first runs. Anything left out uses its default.

### A larger model

A bigger version of the model (Q8_0, 528 MB) exists. On our one test clip it was about 30% slower and scored the same, so it is not included. To use it, put the file in `%APPDATA%\CQCS Dictate\models` and set `model` to its file name.

## Troubleshooting

Most problems are a muted microphone, a clashing hotkey, or the app not running.

| What you see | Likely cause | What to do |
| --- | --- | --- |
| Nothing happens when you hold the keys | The app is not running | No microphone icon near the clock (check under the ^ arrow)? Start CQCS Dictate from the Start menu. |
| "The hotkey ... is already used by another app" | Another program owns that combination | Change the hotkey. |
| A message starting "hotkey:", and Ctrl+Alt+Space still works | A typo or an unknown key name in the hotkey line | The app has gone back to the default. Fix the line and save again. |
| A setting does not change after saving | Missing quote marks, or the file was not saved | Check the line against the settings file section and save. Changes apply when the app is idle, not in the middle of a dictation. |
| "No sound came from the microphone. Is it muted?" | The microphone is muted, or Windows is blocking it | Check the mute button on the headset or keyboard. In Windows: Settings, Privacy & security, Microphone, turn on "Let desktop apps access your microphone". |
| "Microphone problem: ..." | Windows could not open a microphone | Plug the microphone in, or check one is set as the default input in Windows sound settings. |
| The wrong microphone is used | Windows default is a different device | Set yours as the default in Windows, or put part of its name in `microphone`. |
| The label shows but no text appears in one program | That program runs as administrator, or does not accept paste | Use an ordinary window. If it still fails in that program, set `paste_method` to "type". |
| The first dictation after sign-in is slow | The speech model is still loading | Normal. Loading takes 10 to 15 seconds once, after the app starts. Later dictations are fast. |
| Words are wrong or missing | Noise, distance from the microphone, or unusual names | Move closer, cut background noise, use a headset. Fix names by hand. |
| Letters are missing with the "type" method | The program cannot keep up with fast keystrokes | Switch back to "clipboard". Tell CQ Computing Solutions which program it was. |
| "Model file ... was not found" | The `model` setting names a file that is not there | Delete the `model` line from the settings file and save. |
| "Dictation failed", "Could not load the speech model" or "could not start" | An unexpected error | Open the log from the tray menu and send it to CQ Computing Solutions. |

> **Still stuck?** Contact CQ Computing Solutions on 0409 619 681 or admin@cqcomputing.com.au and attach the log file (tray menu, Open log). The log holds timings and errors, never what you said.

## Updating, removing and checks for IT

The app never updates itself and never contacts anyone. Updating and removing are both one step.

### Updating

There is no automatic updater, on purpose: the app does not go online. To update, run the newer installer over the top of the old one, by hand or with the silent command in "Installing on many PCs". It closes the running app, replaces the files and starts it again. **Your settings are kept.** New versions are published on the project's GitHub Releases page, and CQ Computing Solutions will push updates to managed PCs.

### Removing

Windows Settings, Apps, Installed apps, CQCS Dictate, Uninstall. Or silently, for scripts:

```text
"%LOCALAPPDATA%\Programs\CQCS Dictate\unins000.exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

| Uninstalling removes | Detail |
| --- | --- |
| The program and the speech model | The whole `%LOCALAPPDATA%\Programs\CQCS Dictate` folder |
| Your settings and the log | The `%APPDATA%\CQCS Dictate` folder. Copy `config.toml` first if you want to keep it |
| The Start menu shortcut | And the "start with Windows" entry |

### The log file

Tray menu, **Open log**. Or open `%APPDATA%\CQCS Dictate\dictate.log`. It records when the app started, which settings were applied, how long each dictation took and any errors. It never contains what you said. A typical line:

```text
2026-12-13 22:04:31,695 INFO cqcs_dictate.app: 10.0s clip transcribed in 0.45s (239 characters)
```

### Checks for IT

These run from a Command Prompt. They use the app's own copy of Python in the install folder.

```text
rem Go to the install folder
cd /d "%LOCALAPPDATA%\Programs\CQCS Dictate\python"

rem List the microphones the app can see
python.exe -m cqcs_dictate --list-mics

rem Test the speech engine on a 16-bit WAV file, with no microphone involved
python.exe -m cqcs_dictate --transcribe C:\Temp\test.wav

rem Show the version, or close the running app
python.exe -m cqcs_dictate --version
python.exe -m cqcs_dictate --quit

rem Prove it cannot go online: this must fail with ModuleNotFoundError
python.exe -c "import socket"
```

## Privacy, security and what is tested

Short answers to the questions people ask before they let an app listen to them.

| Question | Answer |
| --- | --- |
| **Does my voice leave the PC?** | No. The speech model runs on the PC. The app's runtime has its networking modules removed, so it has no way to open a connection. |
| **Is anything recorded or saved?** | No. Audio is held in memory while it is transcribed, then discarded. There is no history of what you said. |
| **When is the microphone on?** | Only while you hold the hotkey, or between the two presses in toggle mode. The red label shows whenever it is on. |
| **Can it see what I type?** | No. It does not use a keyboard hook. Windows tells it about the one hotkey and nothing else. |
| **What about my clipboard?** | The text passes through the clipboard for a moment and your previous contents are put back. The temporary text is marked so Windows clipboard history and cloud clipboard skip it. Use the "type" method to avoid the clipboard altogether. |
| **What does it change on the PC?** | Two folders in your own profile, a Start menu shortcut and two entries in your own part of the registry. Nothing system-wide, no services, no drivers, no scheduled tasks. |
| **Will security software object?** | It may ask about a program that registers a hotkey, uses the microphone and sends Ctrl+V. The running program is `pythonw.exe`, signed by the Python Software Foundation, in the install folder. |

### Tested so far

- Silent install, upgrade and uninstall on Windows 11
- Hold and toggle hotkey, text arriving in Notepad
- Clipboard put back after pasting
- The "type" method and live settings changes
- Accuracy on a 68 second English clip: about 2% of words differed from a second transcriber

### Not tested yet

- **A live microphone.** Tests fed a recorded clip in place of the microphone
- Windows 10 and Snapdragon (ARM) PCs
- A graphics card doing the work, and languages other than English
- The click-through installer screens (the silent install is what was run)
- Deployment through Syncro and Intune

### What is inside

The app itself is open source (MIT licence). So are the speech model, Cohere Transcribe 2 Nano (Apache 2.0), the engine that runs it, transcribe.cpp (MIT), and the trimmed Python 3.12 runtime (PSF licence). One part is not open source: three standard Microsoft Visual C++ support files, which Microsoft lets anyone redistribute for free. Full details are in `THIRD-PARTY-NOTICES.md` in the install folder.

Speech recognition makes mistakes: always check the text before sending anything important.

> **Questions or feedback.** CQ Computing Solutions · 0409 619 681 · admin@cqcomputing.com.au · cqcomputing.com.au
