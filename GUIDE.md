# CQCS Dictate for Windows | Full guide

Version 0.7.0

Hold **Right Alt**, speak and let go. The speech model runs on your PC. Your audio stays there.
History keeps your text for 30 days by default. You can change that or switch it off.

The app goes online to check for updates, to connect your PC when you ask and for optional smart
formatting. Smart formatting and sharing your writing profile are both off to begin with.

If you change windows or Windows reports a different text box while Dictate is working, look for
**Copy**. Click it and paste with **Ctrl+V** where you want the words. Some browsers and remote
desktops show several fields to Windows as one. Keep the cursor in place until the words appear.

## Installing on one PC

One line in PowerShell downloads, checks and installs it for the person signed in. No administrator password, account or licence key is needed. Your IT provider may install it for you instead.

### The quick way

1. **Open PowerShell.** Press Start, type `powershell` and press Enter. Use a normal window, not "Run as administrator".
2. **Paste this line once**, then press Enter. It downloads, checks and installs the current version:
```text
irm https://raw.githubusercontent.com/cqcomputing/cqcs-dictate-releases/main/Install-CQCSDictate.ps1 | iex
```

3. **Wait.** It’s about a 354 MB download with no progress bar. It has finished when it says "installed and running".
4. **History opens** the first time. Choose Try a dictation to check your microphone and see the talk key at the bottom left. A dark microphone icon appears near the clock. You may need to click the small **^** arrow to see it.

### Or run the installer by hand

Download `CQCS-Dictate-Setup-<version>.exe` from `github.com/cqcomputing/cqcs-dictate-releases/releases` and double-click it. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**: the installer is not yet code-signed. Click Next, Install, then Finish. This way needs no internet once you have the file.

Already have CQCS Dictate? You do not need to do anything. It updates itself, and your settings, words and history are kept. If you used "Press to start, press to stop" on an older version, that key is now your **Tap to talk** key and works as before.

### Check it is working

1. In the settings window, choose **Settings → Microphone** in the menu on the left. Talk and check that the orange bars move.
2. Open Notepad and click in the empty page.
3. Hold **Right Alt** on its own. When the label says "Listening", say a sentence, then let go. Your sentence appears in Notepad.
> **If no sound comes through.** Check the mute button, then Windows Settings, Privacy & security, Microphone, and turn on "Let desktop apps access your microphone".

### What it needs

|  |  |
| --- | --- |
| Windows | Windows 11, 64-bit, Intel or AMD: **tested**. Windows 10 and Snapdragon (ARM) PCs should work but are not tested. |
| Space and memory | About 400 MB of disk space and 330 MB of memory while it runs. No graphics card needed. |
| Microphone | Any microphone Windows can see: built in, headset or USB. |
| Internet | Not needed to install or to dictate. Needed for updates, Connect this PC and optional smart formatting. |

## How to use it

1. Click where you want the text to go.
2. **Hold the right Alt key** on its own (the Alt to the right of the space bar). A small black label
   shows near the bottom of the screen. When it says "Listening", talk: its orange bars move with your voice.
3. **Let go** when you have finished. The label says "Writing it down", your words appear, and it says "Done".

That is all. A second or so after you let go, the text is there.

Updating from an older version? Your settings are kept. Your old talk key is kept too. If you used
"Press to start, press to stop", that key is now your **Tap to talk** key and works as before.
To switch to Right Alt, open Settings, press **Change** on the **Hold to talk** line, press the right Alt key
and let go.

The first time the app runs, the main window opens by itself on History. Your talk key is at the bottom left.

## Tips

- Speak normally. It adds punctuation and capital letters for you.
- Ums, ahs, repeated words, an opening "yeah, so" and a sentence you trailed off on are left out.
- **Lists and paragraphs.** Count things off ("first, second, third", "number one") and you get a numbered
  list. Say "dot point" before each item for a list with dashes. A pause of a second or more between two
  thoughts starts a new paragraph. Say "scratch that" or "no wait" to take back what you just said.
  See Formatting below.
- Short bursts work best: a sentence or a paragraph at a time. The limit is 5 minutes.
- It puts a space after each piece, so you can keep going sentence after sentence.
- Dictate restores supported clipboard formats after pasting. Copy and Undo replace the clipboard.
- **Changed your mind?** Press **Esc** while recording. Nothing gets typed. You can start again straight away.
- **Pressed Esc by mistake?** Click **Undo** within eight seconds. When you see **Copied**, put the cursor
  where you want the words and press **Ctrl+V**. Missed it? Look for **Cancelled** in History.
- **Need the last one again?** Press **Ctrl+Alt+Shift+D** and the last dictation is typed again.
  This works even if history is switched off.

## The icon near the clock

A small microphone icon sits near the clock (you may need to click the **^** arrow to see it).

- Dark grey: ready.
- Orange: listening.
- Blue: turning speech into text.

Click it for a menu:

- **Settings** opens the settings window. If it is already open, it comes to the front.
- **History** opens the settings window on the History page.
- **Copy last transcript** puts your last dictation on the clipboard, ready to paste anywhere.
- **Open settings file** opens the settings text file in Notepad, for the settings that are not in
  the window. Change a value, save, and it takes effect in a few seconds.
- **Open log** opens the log file, which holds timings and errors only.
- **Start with Windows** turns automatic start on or off.
- **Quit** closes it. Start it again from the Start menu: CQCS Dictate.

## The settings window

The main window opens on **History**. Choose **Your voice** for spellings and your writing profile,
**Formatting** for how to lay out your text or **Settings** for General, Microphone and About.
Choose **Try a dictation** to check the microphone. Settings save as you go. Use **Save** after editing
a dictation or your About me notes. Under General you can choose Light, Dark or Follow Windows.
Reopen the window to see a change of theme.

### General

- **Hold to talk**: the key you hold while you talk. Press **Change**, then
  press the new keys. If the keys are not allowed, or another program already owns them, it tells you why
  and keeps the old key. **Clear** turns it off.
- **Tap to talk**: a second key. Tap it once to start and once to stop. It starts off empty. You can use
  both keys, or only one: the window will not let you clear both. The two talk keys and the paste-last key
  must all be different (so must the Fix the last dictation key).
- **Keep the talk keys to Dictate**: when on, Right Alt and Right Ctrl on their own belong to Dictate while it
  runs, so Windows and other programs never see them (no menu bar flicker, no shortcut hints). It is off to
  begin with. See "Keeping the talk keys to Dictate" below.
- **Language**: the language you speak.
- **Sound when recording starts and stops**.
- **Insert text by**: pasting (fast, puts your clipboard back) or typing the keys (slower, leaves the
  clipboard alone).
- **Paste the last dictation again**: the keys that type your last dictation again. **Off** turns it off.
- **Fix the last dictation** (new in 0.6): the keys that open History with your latest dictation ready to
  correct. **Off** turns it off, and it starts off. It must be a combination such as Ctrl+Alt+Shift+F (not one
  key on its own), and different from the talk keys and the paste-last key.
- **Start with Windows**.
- **Install updates automatically** (on to begin with): see Updates below.

### Formatting

Pick one card. **Exact** keeps the words as heard and still applies your spellings. It skips smart
formatting and the extra English rules. **Tidy** removes false starts and sets out paragraphs and lists.
For a different writing style pick **Professional**, **Casual**, **Concise** or **Dot points**.
Use **Preview** to see how the local rules and your spellings change a sentence. The preview stays on
your PC. Online results and breaks based on pauses can differ.

The basic formatting rules apply when you select English. With automatic language detection or another
language selected, only spelling fixes run after transcription. A separate Styles pack is not in this release.

### Connect this PC

If your IT provider gave you access to the CQCS Dictate website, sign in there and press **Connect this PC**.
Windows opens CQCS Dictate and asks whether to connect. Choose **Yes** and smart formatting is set up and
switched on for you: no address or key to type. This is the only time the app goes online for it besides
smart formatting itself and the update check. The app sends the short code from the link, once, and saves the
key it gets back. Choose **No** and nothing changes. You can switch smart formatting off on the Formatting page.

### Smart formatting

Smart formatting uses an online service to lay out your English dictation. Turn it on under **Formatting**.
If your provider gave you an address and a key, enter those under **Advanced**. **Test** uses a made-up
sentence. If the service is unavailable or leaves out a protected name or number, Dictate uses local rules.

Each request includes your dictated text, style, personal words, matching company names and matching learned
spellings. If set, the model choice goes too. **Your voice → Writing profile** has a separate sharing switch.
Only turn it on if you want your About me notes and up to five examples included in online requests.
Never the sound, never the history, apart from the correction examples you choose to share.
Earlier versions of Dictate could send saved examples whenever smart formatting was on.

### Your voice

1. In History, choose **Correct**, edit the dictation and press **Save**. For a business name, keep the
   full phrase. If the spelling changes and the next two words match, Dictate can use that spelling next time.
   Ordinary substitutions start after two corrections in separate dictations, or choose **Use now**.
2. In **My spellings**, check the different ways Dictate heard each name. **Try a phrase** tests your rules
   locally. **Add spelling** lets you enter names and alternatives yourself. Personal spellings take priority.
3. **Company words** lets you import or export a list of company spellings. It stays separate from personal
   corrections. Use CSV for Excel or JSON for a list from another program.
4. In **Writing profile**, type your own About me notes and examples or choose **Copy prompt**. Paste it into
   your usual AI assistant. Save the file it gives you, choose **Import .md**, check the preview and select
   **Import profile**. The prompt contains no personal data. Importing a profile leaves sharing as you set it.
5. About me holds up to 500 characters. Use up to five examples with up to 300 characters on each side.
   These help smart formatting match your writing. Local spelling fixes work independently.

Switch off learning to stop adding corrections automatically. Existing spellings still work.
The **Fix the last dictation** shortcut under General opens the most recent completed entry.
Your profile lives in the plain text file `%APPDATA%\CQCS Dictate\voice.json`. Clear learned data in
**Your voice → Details** separately from History.

See [Learning from corrections](guide-v06-learning.md) and [Writing profiles](guide-v07-voice.md).

### History

Press **Ctrl+K** to search. Filter by **Corrected** or **Cancelled**. Click **On this PC** for retention and deletion options.

By default, Dictate keeps finished dictations for 30 days, newest first. Pick one to read it in full, with what was heard
under it.

- **Copy** copies the text that was typed.
- **Copy as spoken** copies the words as the app heard them, before any word changes or style.
- **Correct** (new in 0.6) lets you change the typed text, with **Save** and **Cancel**. Copy then uses your
  corrected text, and "as spoken" stays as heard.
- **Cancelled** means you pressed Esc. **Undo** restores the text and copies it for you to paste.
  **Delete** removes just that draft. The Fix last key skips cancelled drafts.
- **Keep cancelled text in History for a day** is on by default. Dictate works out the text on your PC
  and saves it in History without sending it online. The sound stays in memory only. Dictate removes
  expired drafts when it starts and during its regular checks. Once restored, they follow your normal
  History setting.
- Switch this off to keep future cancellations out of History. The eight-second Undo prompt still works
  until you start another recording. This also applies when History is off.
- **Clear all** deletes the whole history (it asks once). Learned spellings and examples stay in Your voice.

The history is a plain text file on your PC, `%APPDATA%\CQCS Dictate\history.jsonl`. It is not
encrypted and is never sent anywhere. (The Your voice page keeps its own copy of the few corrections it learns from, and
those can go to the server when both smart formatting and profile sharing are on.) Your IT provider can switch it off (`history_days = 0`), and the
page then says so.

### Microphone

Pick a microphone ("Windows default" is first). The orange bars move as you talk. **Test (3 seconds)**
records three seconds and shows what was heard and the local preview, or "No sound came from the microphone".

**Keep the microphone ready** lets the next dictation start at once instead of waiting for the microphone
to wake up. Choose **Closed after each dictation**, **Ready for 30 minutes after use** (to begin with) or
**Always ready** (while Dictate runs). Windows shows the microphone as in use while it is ready. What it
hears in between is thrown away: it is never kept, written down or turned into text. With a Bluetooth
headset, music can sound worse while the microphone is ready. Choose the first one if you would rather have
the microphone open only while you dictate. The 30 can be changed with `mic_ready_minutes` in the settings file.

### About

The version, a **Check for updates** button, where your settings, history and log live, and an
**Open log** button. **Copy diagnostics** copies the version, device settings, last processing time, connection status and last problem. It leaves out your audio, text and key.

## Right Alt, Right Shift or Right Ctrl as the talk key

Right Alt is the standard talk key. To use another, press **Change** on the **Hold to talk** line of the General page and then press
Right Shift, Right Ctrl or Right Alt on its own, or a combination such as Ctrl+Alt+D. With the default
settings a key on its own starts recording after you have held it by itself for about a third of a second.
If you press any other key while holding it (a capital letter, say), it does not record, so normal
typing is not affected. The **Tap to talk** line sets a second key: tap it once to start and once to stop. A recording
shorter than a third of a second is thrown away.

Some overseas keyboard layouts use Right Alt (AltGr) to type symbols. On those, choose another key.
Dictate never takes Right Alt over on a layout that has AltGr, so AltGr characters keep working.

What the app looks at to do this, with the takeover off: while nothing is happening, it reads only the key
you chose. While that key is held, it asks one yes or no question each moment: "is any other key down?". It
never learns which key, and nothing is kept or written down.

### Keeping the talk keys to Dictate

Tapping Right Alt on its own makes Windows highlight the menu bar and show shortcut hints, and Right Ctrl+C
copies. With **Keep the talk keys to Dictate** on, Dictate sits in front of those two keys while it runs: Windows and
other programs never see Right Alt or Right Ctrl on their own. The hold key then starts recording the
moment you press it (no third of a second wait), and the tap key starts or stops the moment you press it.
Right Ctrl+C no longer copies while it runs, and Left Ctrl+C still does.

It is **off to begin with**. In testing, while the speech engine was busy the key hook sometimes held a key
up for up to 64 thousandths of a second, which is more than we wanted, so it is a choice you turn on, and
you can turn it off again in the window or with `takeover = false`, with the old behaviour back within a few
seconds.

- **What it looks at:** each key's key code, and nothing else. It lets every key through at once except Right
  Alt and Right Ctrl on their own. It keeps nothing about any other key: not which one, not when, not the
  order. It never sees what you type as text, and nothing it sees is written down or sent anywhere.
- Right Shift and combinations such as Ctrl+Alt+D are not taken over (Right Shift makes capital letters).
- It does not reach a window that runs as administrator: that is a Windows rule. The key works there as it
  always did.
- While the settings window is in front it is paused, so the window can read a key when you set one.
- If Windows removes the hook, or it cannot be started, Dictate goes back to the usual way by itself and
  tries again once a minute. The talk key never stops working.

## Every setting in the settings file

Choose **Open settings file** from the icon. The file is `%APPDATA%\CQCS Dictate\config.toml`.
Most of these are in the window too, so this table lists every setting.

| Setting | What it does | Example |
| --- | --- | --- |
| `hotkey` | The hold-to-talk key. `"ralt"` (Right Alt) is the default. `"rshift"`, `"rctrl"` or a combination also work. `""` turns it off, if `tap_hotkey` is set. An older file with `mode = "toggle"` is read as a tap key (from 0.5) | `"ctrl+alt+d"` or `"f9"` |
| `language` | The language you speak. 14 are supported, or `"auto"` | `"fr"` |
| `transcript_style` | `"clean"` drops ums and repeats, `"verbatim"` keeps them | `"verbatim"` |
| `model` | The speech model file. Leave it alone unless CQ Computing Solutions asks | `"cohere-transcribe-2.0-nano-Q4_K_M.gguf"` |
| `device` | `"auto"`, `"cpu"` or `"gpu"` | `"cpu"` |
| `threads` | How many CPU threads to use. 0 chooses for you | `0` |
| `microphone` | Part of a microphone's name, if you do not want the Windows default | `"Jabra"` |
| `auto_update` | Look for a new version every hour and install it in a quiet moment. `false` means only when you press Check for updates | `false` |
| `paste_method` | `"clipboard"` or `"type"` | `"type"` |
| `sounds` | A short sound when listening starts and stops | `true` |
| `style` | `"off"`, `"tidy"`, `"professional"`, `"casual"`, `"concise"` or `"dotpoints"` | `"tidy"` |
| `style_timeout` | Seconds to wait before the simple rules are used (1 to 60). Only matters if a Styles pack is installed | `8` |
| `history_days` | Days to keep history. 0 stops saving new entries | `30` |
| `keep_cancelled` | Save cancelled text in History for a day. Switch it off for the short Undo prompt only | `true` |
| `repaste_hotkey` | The keys that type your last dictation again. `""` turns it off | `"ctrl+alt+shift+d"` |
| `tap_hotkey` | A second talk key: tap it to start and tap again to stop. `""` turns it off (from 0.5) | `"rctrl"` |
| `takeover` | `false` (the default) leaves the talk keys to the program in front. `true` means Right Alt and Right Ctrl on their own belong to Dictate alone while it runs, using a keyboard hook that looks at each key code and nothing else. It is off by default because, while the speech engine is working, it can hold a key up for a moment (from 0.5) | `true` |
| `mic_ready` | How long the microphone stays open after a dictation: `"off"`, `"timed"` or `"always"` (from 0.5) | `"timed"` |
| `mic_ready_minutes` | Minutes the microphone stays ready when `mic_ready` is `"timed"` (1 to 240) (from 0.5) | `30` |
| `format` | `true` tidies what you say (no ums, paragraphs, lists) without going online (from 0.5) | `true` |
| `smart_format` | `true` lets an online model do the formatting, when `format_server` and `format_key` are filled in. It sends the dictated text, the style name and your own words, never the sound (from 0.5), and includes notes and examples only if sharing is on | `false` |
| `format_server` | The address of the format server. It must start with `https://`. `""` means none (from 0.5) | `"https://dictate.example.com"` |
| `format_key` | This PC's own key for the format server (from 0.5) | `"your-key-here"` |
| `format_model` | Which model the server uses: `""` (the server's choice, Claude Haiku 5.5), `"claude"` or `"groq"`. When set, that one word is sent too. Settings file only (from 0.5) | `"claude"` |
| `learn` | Learn from the corrections you make in the History tab (new in 0.6). `false` learns nothing; the correction is still saved | `true` |
| `fix_key` | The key that opens History with your latest dictation ready to correct (new in 0.6). `""` turns it off. It must differ from the talk keys and `repaste_hotkey` | `""` |
| `theme` | Appearance of the window. Choose system, light or dark | `"system"` |
| `company_words` | Company spellings in their own table | `{}` |
| `paused_words` | Personal spellings that are turned off | `{}` |
| `share_voice` | Include About me and examples in smart formatting | `false` |
| `[words]` | A table of your own words: what you say on the left, what is typed on the right | `"sink row" = "Syncro"` |

A mistake in the file never stops the app. That one line falls back to its default and the problem
is written to the log.

## If something is not right

| What you see | What to do |
| --- | --- |
| Nothing happens when you hold the keys | Look for the microphone icon near the clock. If it is not there, start CQCS Dictate from the Start menu. |
| A message says the hotkey is used by another app | Another program has the same shortcut. Open Settings from the icon and change the talk key. |
| A message says no sound came from the microphone | The microphone is muted or switched off. Check the mute button on your headset or keyboard. In Windows, check Settings > Privacy & security > Microphone > "Let desktop apps access your microphone" is on. |
| The wrong microphone is used | Pick the right one on the Microphone page, or set it as the default in Windows sound settings. |
| Text does not appear in one particular program | Programs opened with "Run as administrator" do not accept it. Use it in normal windows. |
| The words are wrong | Move closer to the microphone and cut background noise. For a name that is always wrong, choose Your voice, then Add spelling. |
| The first word is missing | Wait for the label to say "Listening" before you talk. It says "Getting ready" first while the microphone wakes up, which can take a second on some PCs. |
| Right Alt or Right Shift does not record when used with another key | That is on purpose: hold it on its own for a moment. |
| Right Alt shows a menu or shortcut hints in some programs | Turn on **Keep the talk keys to Dictate** on the General page. It does not work in a window that runs as administrator. |
| "Smart formatting was not available" | The PC is offline, the server is slow, or its answer was refused. The simple rules were used and your words were typed. Press **Test** on the Formatting page. |
| The text has no list or paragraphs | Count things off ("first, second, third") and pause between topics. Very short dictations are left as one paragraph. |

Still stuck? Contact CQ Computing Solutions and mention the file
`%APPDATA%\CQCS Dictate\dictate.log` (it holds timings and errors, never your words).


## Installing on many PCs

The same installer runs silently, with no screens and no prompts. It installs, sets the app to start with Windows and starts it. Always run it as the signed-in user, never as SYSTEM, or it lands in the wrong profile.

### The silent command

```text
CQCS-Dictate-Setup-0.7.0.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

| Add this switch | To do this |
| --- | --- |
| `/TASKS=""` | Do not start with Windows |
| `/NOSTART=1` | Do not launch the app when the install finishes |

### Syncro

Deploy the same signed-in user script as the single PC install. Check the installer and the checksum
against the same release. Make sure you run it in the signed-in user's session.

### Intune

1. Put the installer in an empty folder and wrap it with Microsoft's `IntuneWinAppUtil.exe`.
2. Apps, Windows, Add, Windows app (Win32). Upload the `.intunewin` file.
3. Install command: the silent command above. Uninstall command: the one under "Removing".
4. Install behaviour: **User**. Requirements: 64-bit, Windows 10 1809 or later.
5. Detection: registry key `HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\{B5E0C2B4-6C0F-4D7C-9D2B-0C1D7E5A9F31}_is1`, value `DisplayVersion`, 0.7.0 or later. Assign to a user group.
**Before you roll out:** decide about history (on by default: 30 days, plain text) and write the settings file before the app first runs. See the table under Every setting in the settings file. Smart formatting and the keyboard takeover stay off unless you turn them on there. Test your settings and the installer on one PC before rolling out to a group. The Syncro and Intune steps have not yet been run through either tool.

## Updating, removing and checks for IT

### Updating

The app looks for a new version shortly after it starts and then every hour. It downloads it quietly (the speech model is not downloaded again) and installs it once you have not dictated for 10 minutes and Settings is closed. The app closes for a few seconds, comes back and says it was updated. **Your settings, words, history and talk keys are kept.**

- Click **Check for updates** under Settings, About. The installer waits for a quiet period.
- **Switch it off:** switch off **Install updates automatically** on the General page, or send `auto_update = false`. The app then goes online for updates only when you press that button.
- **Every installed PC is offered each new release** this way. There is nothing to run by hand.
- **For IT:** it fetches a signed file from `raw.githubusercontent.com` and the installer from `github.com` with Windows' own `curl.exe`. Nothing is sent. An update with a wrong signature or checksum is never run.

### Removing

Windows Settings, Apps, Installed apps, CQCS Dictate, Uninstall. Or silently, for scripts:

```text
"%LOCALAPPDATA%\Programs\CQCS Dictate\unins000.exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART
```

| Uninstalling removes | Detail |
| --- | --- |
| The program and the speech model | The whole `%LOCALAPPDATA%\Programs\CQCS Dictate` folder |
| Your settings, words, voice, history and the log | The `%APPDATA%\CQCS Dictate` folder. Copy `config.toml` first if you want to keep it |
| The Start menu shortcut | And the "start with Windows" entry |

The log is **Open log** in the tray menu, or `%APPDATA%\CQCS Dictate\dictate.log`. It records starts, settings applied, how long each dictation took and any errors, never what you said, and only a status number for smart formatting, never the text or the key.

### Checks for IT

These run from a Command Prompt. They use the app's own copy of Python in the install folder.

```text
rem Go to the install folder
cd /d "%LOCALAPPDATA%\Programs\CQCS Dictate\python"

rem List the microphones the app can see
python.exe -m cqcs_dictate --list-mics

rem Test the speech engine on a 16-bit WAV file, with no microphone involved
python.exe -m cqcs_dictate --transcribe C:\Temp\test.wav

rem The app itself has no network code: this must fail with ModuleNotFoundError
python.exe -c "import socket"
```
