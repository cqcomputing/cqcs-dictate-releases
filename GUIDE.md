# CQCS Dictate: user guide

Talk instead of typing. Your words appear wherever the cursor is: an email, a Word document,
a chat box, a web form.

Your speech is turned into text on your own computer. The sound never leaves it. Three things can go
online, and each can be switched off or declined: the app looks for a newer version of itself (see Updates below), and
**smart formatting**, which is off to begin with, sends the words you dictated (never the sound) to a server
to be laid out better, and from 0.6 your About me notes and up to five corrections you chose to make (see Smart formatting below), and the one-time **Connect this PC** step (see below). A copy of what you dictate is kept on your PC for
30 days so you can get it back (see History below), and you can clear it or switch it off.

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

The first time the app runs, the settings window opens by itself so you can see your talk key and
microphone. It never opens by itself again.

## Tips

- Speak normally. It adds punctuation and capital letters for you.
- Ums, ahs, repeated words, an opening "yeah, so" and a sentence you trailed off on are left out.
- **Lists and paragraphs.** Count things off ("first, second, third", "number one") and you get a numbered
  list. Say "dot point" before each item for a list with dashes. A pause of a second or more between two
  thoughts starts a new paragraph. Say "scratch that" or "no wait" to take back what you just said.
  See Formatting below.
- Short bursts work best: a sentence or a paragraph at a time. The limit is 5 minutes.
- It puts a space after each piece, so you can keep going sentence after sentence.
- Anything you had copied is still there afterwards. Dictating does not lose your clipboard.
- **Changed your mind?** Press **Esc** while you are recording. The recording is thrown away and
  nothing is typed.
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

Open it from the icon: **Settings**. Pages are in the menu on the left. Changes save as you make them, so
there is no Save button. It is light or dark to match Windows.

### General

- **Hold to talk**: the key you hold while you talk, lit up on a piece of keyboard. Press **Change**, then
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

- **Format my dictation** (on to begin with): tidies what you say, on your own PC, with simple rules and no
  internet. The rules do four things. They leave out ums, ahs, "you know" and an opening "yeah", "so",
  "okay so" or "right". They drop a last sentence you trailed off on ("...and let's"). They lay the words out:
  a numbered list when you count things off, a new paragraph where you paused or moved to a new topic
  ("Also", "Another thing"). And they take back a change of mind when you make it clear:
  "scratch that" or "no wait" removes what you just said, and "Thursday, sorry, Friday" keeps Friday. They
  never add a word (the list numbers apart) and never change a number, a name or one of your own words.
  A short dictation of one or two sentences is never split into paragraphs. With `transcript_style =
  "verbatim"` in the settings file, nothing is left out and only the layout is applied.
- **Smart formatting**: see the next section.

Then pick how your dictation is written. Each card shows the same sentence in that style.

- **As spoken**: your words, exactly as heard. This is the starting choice.
- **Tidy**: removes ums and repeats, fixes capitals and full stops.
- **Professional**: Tidy, with contractions written out and a more formal tone.
- **Casual**: Tidy, with a relaxed, friendly tone.
- **Concise**: Tidy, with filler phrases cut so it is shorter.
- **Dot points**: one dot point for each sentence.

The styles are basic tidy-ups done by simple rules. They never drop a sentence, a name or a number, and
they are not a clever rewrite. **Try your own** shows a sentence of yours in the style you picked. An
optional offline Styles pack was measured and is not in this release. Order: your own words first, then
the clean-up, then the style, then the layout.

### Connect this PC

If your IT provider gave you access to the CQCS Dictate website, sign in there and press **Connect this PC**.
Windows opens CQCS Dictate and asks whether to connect. Choose **Yes** and smart formatting is set up and
switched on for you: no address or key to type. This is the only time the app goes online for it besides
smart formatting itself and the update check. The app sends the short code from the link, once, and saves the
key it gets back. Choose **No** and nothing changes. You can switch smart formatting off on the Formatting page.

### Smart formatting

Smart formatting hands the words to an AI model online, which does the clean-up, the style and the layout
in one go and usually lays long dictations out better than the rules. It is **off to begin with**, and it
works only when your IT provider has given you an **Address** and a **Key** to type on this page.

**What leaves your PC, when it is on:** the words you dictated (after your own word changes), the name of the
style, your list of own words, and, if `format_model` is set, that one word. From 0.6 it also sends your
About me notes (up to 500 characters) and up to five correction examples (a sentence as it was typed and as you
corrected it), but only if you wrote notes or made corrections. All of it goes over https to the
address you typed, and the server passes the words to its AI provider to be formatted. Never the sound.
Never the history, apart from the correction examples you can see and delete on the Your voice tab. Nothing else. The server keeps none of it. With `transcript_style = "verbatim"` nothing is sent at all.

- **Address** and **Key**: the key is shown as dots. **Test** sends one invented sentence (not yours) and
  says how long the answer took.
- If the PC is offline, the server is slow or the answer does not look right (too short, too long, a number
  you did not say), the simple rules are used instead and the words are typed anyway. You are told once each
  time the app starts, in a sentence that never holds your words. The label says "Formatting" while it waits.
- To keep the notes and examples off the internet: leave smart formatting off (nothing at all is sent), or empty
  About me and delete the examples on the Your voice tab. The chapter "Learning from your corrections" says more.
- To keep it off: leave the switch off. With no address or no key it cannot send anything even when on.
- The history shows both what was typed and the words as spoken.

### Your voice

New in 0.6. What Dictate has learned from your corrections: word fixes, up to five examples, and **About me**.
It sits between Words and History. The whole story, in order, is in
[guide-v06-learning.md](guide-v06-learning.md). In short:

- Press **Correct** on a dictation in History, change the text and **Save**. Dictate learns "sink row" to
  "Syncro". Once it has seen the same fix in two dictations (or you press **Use now**) it applies it
  to your next dictation, offline.
- **Learn from my corrections** (`learn`) turns the learning off. A correction is still saved in History.
- A **Fix last** key (`fix_key`, off to begin with, on the General page) opens History with your latest
  dictation ready to correct.
- Notes and examples are used only with smart formatting, which then sends them (see Smart formatting).
  Everything is stored in `%APPDATA%\CQCS Dictate\voice.json`, plain text, and **Clear all** deletes it.

### Words

Words you want spelled your way. Each row is "You say" and "It types", for example
`sink row` becomes `Syncro`. Use **Add**, **Edit** and **Remove**. Case is ignored and only whole
words and phrases are changed. Your words are applied before the style.

### History

Every dictation is kept for 30 days, newest first, by day. Pick one to read it in full, with what was heard
under it.

- **Copy** copies the text that was typed.
- **Copy as spoken** copies the words as the app heard them, before any word changes or style.
- **Correct** (new in 0.6) lets you change the typed text, with **Save** and **Cancel**. Copy then uses your
  corrected text, and "as spoken" stays as heard.
- **Clear all** deletes the whole history (it asks once).

The history is a plain text file on your PC, `%APPDATA%\CQCS Dictate\history.jsonl`. It is not
encrypted and is never sent anywhere. (The Your voice page keeps its own copy of the few corrections it learns from, and
those can go to the server with smart formatting on.) Your IT provider can switch it off (`history_days = 0`), and the
page then says so.

### Microphone

Pick a microphone ("Windows default" is first). The orange bars move as you talk. **Test (3 seconds)**
records three seconds and shows what was heard, or "No sound came from the microphone".

**Keep the microphone ready** lets the next dictation start at once instead of waiting for the microphone
to wake up. Choose **Closed after each dictation**, **Ready for 30 minutes after use** (to begin with) or
**Always ready** (while Dictate runs). Windows shows the microphone as in use while it is ready. What it
hears in between is thrown away: it is never kept, written down or turned into text. With a Bluetooth
headset, music can sound worse while the microphone is ready. Choose the first one if you would rather have
the microphone open only while you dictate. The 30 can be changed with `mic_ready_minutes` in the settings file.

### About

The version, a **Check for updates** button, where your settings, history and log live, and an
**Open log** button.

## Updates

The app looks for a new version shortly after it starts and then every hour. A new version is downloaded
quietly and installed once you have not dictated for 10 minutes and the settings window is closed. The
app closes for a few seconds and comes back, and a message says "Updated to CQCS Dictate" and the version.
Your settings, words and history are kept.

To get a new version straight away, open Settings, About, and press **Check for updates**. To stop automatic
updates, switch off **Install updates automatically** on the General page. The app then goes online only when you press
that button. Nothing about you, your PC or your dictation is sent when it looks.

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
| `history_days` | Days to keep history. 0 switches history off and keeps nothing | `30` |
| `repaste_hotkey` | The keys that type your last dictation again. `""` turns it off | `"ctrl+alt+shift+d"` |
| `tap_hotkey` | A second talk key: tap it to start and tap again to stop. `""` turns it off (from 0.5) | `"rctrl"` |
| `takeover` | `false` (the default) leaves the talk keys to the program in front. `true` means Right Alt and Right Ctrl on their own belong to Dictate alone while it runs, using a keyboard hook that looks at each key code and nothing else. It is off by default because, while the speech engine is working, it can hold a key up for a moment (from 0.5) | `true` |
| `mic_ready` | How long the microphone stays open after a dictation: `"off"`, `"timed"` or `"always"` (from 0.5) | `"timed"` |
| `mic_ready_minutes` | Minutes the microphone stays ready when `mic_ready` is `"timed"` (1 to 240) (from 0.5) | `30` |
| `format` | `true` tidies what you say (no ums, paragraphs, lists) without going online (from 0.5) | `true` |
| `smart_format` | `true` lets an online model do the formatting, when `format_server` and `format_key` are filled in. It sends the dictated text, the style name and your own words, never the sound (from 0.5), and from 0.6 your About me notes and up to five correction examples if you have any | `false` |
| `format_server` | The address of the format server. It must start with `https://`. `""` means none (from 0.5) | `"https://dictate.example.com"` |
| `format_key` | This PC's own key for the format server (from 0.5) | `"your-key-here"` |
| `format_model` | Which model the server uses: `""` (the server's choice, Claude Haiku 5.5), `"claude"` or `"groq"`. When set, that one word is sent too. Settings file only (from 0.5) | `"claude"` |
| `learn` | Learn from the corrections you make in the History tab (new in 0.6). `false` learns nothing; the correction is still saved | `true` |
| `fix_key` | The key that opens History with your latest dictation ready to correct (new in 0.6). `""` turns it off. It must differ from the talk keys and `repaste_hotkey` | `""` |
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
| The words are wrong | Move closer to the microphone and cut background noise. For a name that is always wrong, add it on the Words page. |
| The first word is missing | Wait for the label to say "Listening" before you talk. It says "Getting ready" first while the microphone wakes up, which can take a second on some PCs. |
| Right Alt or Right Shift does not record when used with another key | That is on purpose: hold it on its own for a moment. |
| Right Alt shows a menu or shortcut hints in some programs | Turn on **Keep the talk keys to Dictate** on the General page. It does not work in a window that runs as administrator. |
| "Smart formatting was not available" | The PC is offline, the server is slow, or its answer was refused. The simple rules were used and your words were typed. Press **Test** on the Formatting page. |
| The text has no list or paragraphs | Count things off ("first, second, third") and pause between topics. Very short dictations are left as one paragraph. |

Still stuck? Contact CQ Computing Solutions and mention the file
`%APPDATA%\CQCS Dictate\dictate.log` (it holds timings and errors, never your words).
