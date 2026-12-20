# Your voice

Open **Your voice** to set up names, company terms and a writing profile. You can do all of this by hand. Using an AI to help with your profile is optional.

## Teach Dictate a name

1. Open **History**, find a dictation and choose **Correct**.
2. Fix the spelling in the full sentence. Leave **Learn from this correction** on and choose **Save**.
3. Open **Your voice**. Under **My spellings**, select one of the spellings next to **Heard as**. You can also type something in **Try a phrase** to see the local result. The test stays on your PC.

For example, correct “Marloe Electrical Services” to “Marlow's Electrical Services”. Dictate can recognise similar sounds before “Electrical Services” after one correction. If the last two words are also wrong, it may need another correction. Other fixes usually need two separate dictations.

Choose **Add spelling** to enter one yourself. Put the spelling you want in **Write as** and each way Dictate hears it on a separate line in **Heard as**. Fill in **Only before these words** if the spelling belongs in a particular phrase. This adds exact replacements for the whole phrase. Keep that box empty to apply the same replacement anywhere.

You can switch a whole group on or off. In **Details**, select a learned spelling to edit it, switch it off or delete it. **Use now** makes the exact replacement anywhere, so take care with a common word like “ooze”. **Spellings I added** opens your own active replacements.

## Get a writing profile from your usual AI

1. Open **Your voice** and select **Writing profile**.
2. Choose **Copy prompt**. Paste it into the AI you normally write with. The prompt contains instructions only. It leaves out your dictations, saved notes and spellings.
3. Save the file it gives you as **my-voice.md**. If your AI gives you text instead, copy the Markdown into Notepad. Choose **Save as**, select **All files** and save it in UTF-8 with the same name.
4. Choose **Import .md**. Read the preview and check for private details. Choose **Import profile** to replace **About me** and your examples, or **Cancel** to keep what you have. A file with only **About me** keeps your current examples. Importing keeps your spelling fixes and sharing setting.
5. To use these notes and examples online, enable **Smart formatting** in **Formatting**, then turn on **Share my notes and examples with smart formatting** in **Writing profile**. Sharing is off by default. It sends the notes and examples with each smart formatting request.

The profile helps with how you write. Your personal spelling fixes work with or without smart formatting.

## Write it yourself

Type up to 500 characters in **About me** and choose **Save**. For an example, choose **Add**, fill in **What I said** and **How I’d write it**, then choose **Save example**. You can keep five examples, up to 300 characters on each side. Examples you add, edit or import stay until you remove or replace them. Larger corrections in History can fill any remaining spaces.

You can also type your own Markdown file. Keep these headings and add further examples as **Example 2**, **Example 3** and so on.

```markdown
## About me
I write short job updates. Use Australian spelling and keep my greetings casual.

## Example 1
### Said
yeah the job is finished and I'll call you this afternoon
### Wrote
The job’s finished. I’ll give you a call this arvo.
```

## Share company spellings

1. Open **Company words**. Choose **Add** to enter a pair, or create a spreadsheet with the headings **Heard as** and **Write as**. Use one row per pair and save it as **CSV UTF-8**.
2. Choose **Import** to check the list. **Replace list** replaces the company list on this PC. It keeps your personal spellings and profile.
3. Choose **Export** to save just the company list for another PC. You can use CSV or a JSON object with the spoken phrases as keys. Each list can hold up to 200 pairs, up to 100 characters on each side.

Your own entries take priority over a matching company entry. Pausing your own entry also pauses the same company phrase. The list is a local copy. Import a new file to update it.

## Remove saved data

**Details** has a **Clear learned data** button. It removes learned spellings, examples and About me notes from this PC. Your manually added spellings, company list and History stay in place. You can clear History separately.
