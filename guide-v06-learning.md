# Teach Dictate your spellings and writing style

In CQCS Dictate 0.7, open **Your voice** to manage spellings, writing examples and company words.
If you used **Words** in an earlier version, you'll find your list under **My spellings**.

## Teach a name

1. Open **History** and find the dictation. Click the pencil for **Correct**.
2. Fix the name in the sentence. For example, change “Marlo's Electrical Services” to “Marlow's Electrical Services”.
3. Leave the learning switch on and click **Save**. For a change you only want in History, turn that switch off first.
4. Open **Your voice** and choose **My spellings**. Under **Try a phrase**, type what Dictate heard. You can also
   click a spelling under **Heard as** to try it. The preview uses the local rules on this PC.

A fix marked **Phrase** can work after one correction. Dictate uses the next two words in the name to check
similar spellings. That helps it recognise “Marloe Electrical Services” without changing the name in “Marloe will call tomorrow”.
If it gets the next two words wrong too, you may need to correct it again.

For a name you taught 0.6, Dictate can pick up the rest of the name from the original correction if it's still
in History and learning is on. Otherwise, correct the name in full next time it comes up.

## What Dictate remembers

**Learn from corrections** is on by default. It works when you save a correction in History. Editing an email
in Outlook or a document in Word won't teach Dictate anything. Turning learning off leaves existing fixes in place.

- **Small changes** can teach a spelling, including a change of capitals. You can replace one to three words
  with up to four. Changes to punctuation alone and spelling fixes containing digits don't count.
- **Larger edits** can save an example of how you write. This can happen when you replace more than three words
  in a row or change more than a third of a longer message. Dictate keeps up to 300 characters on each side.
  It skips whole sentences you delete and learns nothing from a rewrite that changes more than three words
  and more than 80% of the message.
- **Repeat fixes** start working after the same change in two different dictations. Correcting one entry twice
  counts once. To use the spelling straight away, select it in **Details** and click **Use now**. This applies
  the exact spelling anywhere, so take care with common words.

**Details** shows up to 200 fixes. Each has a status of **Waiting**, **Phrase**, **Used** or **Off**.
Select a fix to **Edit**, **Turn off** or **Delete** it. When the list fills up, Dictate drops the least used fixes first.

## Add spellings yourself

Choose **My spellings** and click **Add spelling**. To manage the list, open **Details** and choose
**Spellings I added**. For a shared list, open **Company words**. You can import and export a CSV or JSON file.
Check the list before you click **Replace list**. This replaces the company list on this PC.
Your own spellings take priority and stay out of the export.

## Set up your writing profile

Under **Your voice**, open **Writing profile**. Type up to 500 characters in **About me** and click **Save**.
Under **Examples**, click **Add** to enter what you'd say and how you'd write it. You can keep five examples.
Those you add or import stay until you change, replace or delete them. Corrections from History use any
remaining places.

To get help from your usual AI, click **Copy prompt** and paste it into your chat. Save the Markdown file
it gives you, then choose **Import .md**. Check the text before you click **Import profile**. This replaces
**About me**. If the file includes examples, it replaces your saved examples too.

See the [writing profile guide](guide-v07-voice.md) for file formats and examples.

## Choose what goes online

Spelling fixes work offline, even in **Exact** mode. **Smart formatting** is off by default.
If you turn it on in **Formatting**, Dictate sends the text after spelling fixes, the style, your personal
word list and any matching company or learned spellings to the formatting service. If you've selected a
model, its name goes too. The service passes the request to its AI provider. Exact mode and languages
other than English, including automatic detection, skip smart formatting.

To use your writing profile online, also turn on **Share my notes and examples with smart formatting**.
This switch is off by default. When both switches are on, each online dictation includes your saved
**About me** notes and up to five examples. Check those examples before you turn sharing on.

Dictate sends text, never the sound. It keeps History on this PC apart from the correction examples
you choose to share through **Your voice**. You can turn sharing off and keep learning spellings.

## Fix the last dictation

Open **Settings**, then **General**. For **Fix the last dictation**, pick a combination such as Ctrl+Alt+Shift+F,
not one key on its own. Pick something different from your talk keys and paste-last key. In the settings file,
`fix_key` starts as `""`, which turns it off.

The shortcut opens the latest available dictation for correction. It skips cancelled entries.
After you save a change, **Copy** gives you the corrected version. In the dictation details, **Copy as spoken**
gives you the words the speech engine heard.

## Clear what you've saved

- **Clear all** in History removes saved dictations, including cancelled ones. Your spellings and examples stay.
- **Clear learned data** in **Your voice** under **Details** removes learned fixes, notes and examples.
  History and the spellings you added by hand stay.

Dictate stores your profile as plain text in `%APPDATA%\CQCS Dictate\voice.json` on this PC.
If the file is damaged, Dictate keeps it as `voice.json.bad` and starts with an empty profile.
