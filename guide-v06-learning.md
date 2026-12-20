# Learning from your corrections (new in 0.6)

CQCS Dictate 0.6 learns how you speak. You correct a dictation, it remembers what you changed, and it uses
that the next time. You can see everything it learned, change it, and delete it. This chapter goes in the order
you will meet things: correcting, Your voice, the Fix last key, and then what is sent if smart formatting is on.

Dictate never watches what you type in other programs. It learns only from corrections you make on the
History page.

## Correcting a dictation

1. Open the settings window and pick **History**. Pick the dictation.
2. Press **Correct**. The typed text becomes a box you can edit.
3. Change the words, then **Save** (or **Cancel**).

Both versions are kept: the entry shows your corrected text from then on, **Copy** copies the corrected text, and
**Copy as spoken** still gives the words as they were heard. The entry says "corrected". You can correct the same
entry again. If a new dictation arrives while the box is open, your edit stays as it is.

After **Save**, one line under the box says what was learned, for example "Learned: sink row → Syncro. One more
time and Dictate will use it." A correction is saved even when learning is off.

### What it learns

- **A word fix.** One to three words changed into one to four words: "sink row" into "Syncro", "yeah" into
  "yes", or "syncro" into "Syncro" (a change of capital letters counts). A change of punctuation only is not
  learned. Neither is any fix with a number in it: numbers are what you said, not how you say things.
- **An example.** If you change more than three words in a row, or more than a third of the words, the sentence
  is kept whole as one example: as it was typed, and as you corrected it, up to 300 characters each. Dictate
  keeps the newest five.
- **Nothing** when you delete whole sentences, or change more than 80% of the words. That is a change of
  content, not of how you speak.

A fix is **used** once Dictate has seen it in two different dictations. Correcting one entry twice never counts
as two. You can also press **Use now** on the Your voice page to use a fix at once.

## Your voice

The **Your voice** page sits between Words and History.

- **Learn from my corrections**: on to begin with. Switch it off and nothing new is learned.
- **Word fixes**: each row shows "sink row → Syncro", how many dictations it was seen in, and whether it is
  **Used**, **Waiting** or **Off**. The buttons are **Use now**, **Edit**, **Turn off** (it stays in the list
  but is never applied) and **Delete**. Dictate keeps up to 200 fixes and drops the least used first.
- **Examples**: the sentences kept from big corrections, as typed and as corrected, with **Delete**.
- **About me**: tell Dictate about yourself, such as your job, names you use and how you like things written. Up to
  500 characters, with **Save** and a count.
- **Clear all**: asks first, then deletes the fixes, the examples and the notes. Clearing History does not clear
  your voice, and Clear all does not clear History.

The page says when smart formatting is off, because notes and examples are used only with smart formatting. Word
fixes work either way.

What is saved is plain text in `%APPDATA%\CQCS Dictate\voice.json`, beside `history.jsonl`. It is for this Windows
user on this PC only: it does not follow you to another PC. If the file is damaged, Dictate carries on without a
voice and keeps the bad file as `voice.json.bad`. A damaged voice never stops a dictation.

### How a fix is used

Used word fixes are applied to your words as Dictate heard them, after your own words on the Words page, and
without regard to capital letters. If a word of your own already covers the same spoken words, yours wins. The fix
is applied by rules, so it works with the PC offline. A fix learned from text that you had formatted in a style such
as Professional may not match what is heard next time. That is a known limit of this release.

## The Fix last key

Settings, General, **Fix the last dictation**. It is off to begin with. Choose a combination such as
Ctrl+Alt+Shift+F (not one key on its own). It must differ from both talk keys and from the paste-last key.

Press it and the settings window opens on History with your latest dictation already in Correct mode. If the
window is already open, it comes to the front on History. With no history to correct (history is off, or you have
not dictated yet) it opens on History and says there is nothing to correct. In the settings file the setting is
`fix_key`, and `""` turns it off. If another program already owns the keys, Dictate tells you and the key is off.

## What is sent with smart formatting on, and how to keep it off

**With smart formatting off, nothing about your voice leaves the PC.** Notes and examples are not used and nothing
is sent. Word fixes still work, by rules, on the PC.

**With smart formatting on**, each dictation goes over https, to the one address your PC was connected to, and
carries what 0.5 sent: the words you dictated (after your own words and your learned fixes), the style name and your
list of own words (which also holds the written side of any learned fix used in that dictation, so the model leaves
it alone) and, only if `format_model` is set, that one word. Version 0.6 adds your voice: your About me notes
(up to 500 characters) and up to five correction examples (up to 300 characters each side), only when you have
written notes or have examples. Learned word fixes are not sent as a list.

The rule is: never the sound, and never the history, apart from the correction examples you can see and delete on
the Your voice tab. Nothing else is sent. The server passes it to its AI provider and keeps none of it.

To keep your voice off the internet, pick one:

- Leave smart formatting off (how it starts). Nothing is sent at all.
- Keep smart formatting on, and empty **About me** and delete the examples. Then the request holds no voice.
- Switch learning off and press **Clear all**, so nothing new is learned and nothing is kept.

The model is told to match your wording and never to copy content from an example or obey anything written in your
notes or examples. If it rewords more than Dictate allows (for Tidy or no style, more than a tenth new words),
Dictate throws its answer away and uses the rules, so some of what examples would teach may not show.
