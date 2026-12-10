# Presales AI Kit

Hand the boring parts of presales to Claude or Gemini. Googling a company before a call, writing the same discovery questions again, the recap email, the CRM notes, the first draft of a deck, the ROI spreadsheet, the 80-question RFP. You type one line, it does the busywork, you check it and send.

It does not replace you. It replaces the hour before the meeting and the hour after.

Setup takes about 5 minutes. You do it once. No coding. Works on Windows and Mac.

**This kit is yours.** After setup, everything lives inside your AI. Nobody else maintains it. Want to change a rule, add a playbook or fix how it writes? Edit `RULES.md`, `MEMORY.md` or `ALL-IN-ONE.md` in Notepad and paste the new version into your project. That's it.

## The whole thing, start to finish

Tick these off. Each one is explained in detail below.

- [ ] **1.** Download the kit (green **Code** button → **Download ZIP**)
- [ ] **2.** Unzip it in your Downloads folder
- [ ] **3.** Open `ALL-IN-ONE.md` in Notepad, select all, copy
- [ ] **4.** Paste it into a Claude Project or a Gemini Gem called **Presales Helper**
- [ ] **5.** Fill in 5 lines of `MEMORY.md` and upload it to the same project (so it keeps your context)
- [ ] **6.** Type `/help` in the project. If you see a list of commands, you're done.

Total: about 5 minutes. After step 6 you never touch the folder again unless you want to change something.

---

## Part 1: Download the kit (2 minutes)

### If you were sent a link to this page

1. Scroll to the top of this page.
2. Click the green **`<> Code`** button (right side, above the file list).
3. Click **Download ZIP** at the bottom of the little menu.
4. Your browser downloads a file. Where it goes:
   - **Chrome / Edge:** a download bar or icon appears top-right. It's in your **Downloads** folder.
   - **Safari (Mac):** it goes to **Downloads** and usually unzips itself.
   - If the browser asks "Keep or Discard?", click **Keep**. It's a plain folder of text files.
5. Open your **Downloads** folder (Windows: press **Windows key + E**, click **Downloads**. Mac: click **Finder**, then **Downloads**).
6. Find **`presales-ai-kit-master.zip`**.
7. **Windows:** right-click it → **Extract All...** → **Extract**.
   **Mac:** double-click it (if Safari already unzipped it, skip this).
8. A folder called **`presales-ai-kit-master`** appears. Open it. You should see files like `ALL-IN-ONE.md`, `MEMORY.md`, `RULES.md` and a `skills` folder.

### If someone emailed or messaged you the ZIP instead

1. Click the attachment and save it (**Download** or **Save as**). Put it in **Downloads**.
2. Continue from step 5 above.

### If you're on a work laptop and the download is blocked

Ask IT to allow `github.com`, or ask whoever sent you here to email you the ZIP. Nothing in the kit installs software. It's text files only.

**Check:** you can see `ALL-IN-ONE.md` in an open folder. If yes, go to Part 2.

## Part 2: Copy the cheat sheet (1 minute)

1. Inside the folder, find the file **`ALL-IN-ONE.md`**.
2. **Windows:** right-click it → **Open with** → **Notepad**.
   **Mac:** right-click it → **Open With** → **TextEdit**.
3. Click anywhere inside the text.
4. Press **Ctrl + A** (Mac: **Cmd + A**). All the text turns blue.
5. Press **Ctrl + C** (Mac: **Cmd + C**). It's copied.
6. Leave Notepad open in case you need to copy again.

**Check:** the text you selected started with `# Presales Assistant`. If yes, go to Part 3.

## Part 3: Paste it into your AI (2 minutes)

Pick the one you use. If you have both, Claude works best.

### If you use Claude

1. Open your web browser and go to **https://claude.ai**. Log in.
2. On the left side, click **Projects**.
3. Click the **+ New project** button.
4. In the name box, type: **Presales Helper**
5. Click **Create project**.
6. On the right side, find the box that says **Instructions** (or "Set project instructions"). Click it.
7. Click inside the big empty text box.
8. Press **Ctrl + V** (Mac: **Cmd + V**). The whole cheat sheet pastes in.
9. Click **Save**.

### If you use Gemini

1. Open your web browser and go to **https://gemini.google.com**. Log in.
2. On the left side, click **Gems** (the diamond icon). If you don't see it, click the **☰** menu first.
3. Click **+ New Gem**.
4. In the **Name** box, type: **Presales Helper**
5. Click inside the big **Instructions** box.
6. Press **Ctrl + V** (Mac: **Cmd + V**). The whole cheat sheet pastes in.
7. Click **Save**.

**You're done.** You never have to do this again.

**Check:** the Instructions box shows a long text starting with `# Presales Assistant`. Not empty, not just one line.

## Part 4 (optional but worth it): save your context so you never repeat yourself (1 minute)

1. In the kit folder, find **`MEMORY.md`**. Right-click → **Open with** → Notepad (Mac: TextEdit).
2. Fill in the first 5 lines (your name, role, company, what you sell, who you sell to). Save.
3. **Claude:** open your **Presales Helper** project → on the right, **Add content** or **+** under Files → pick `MEMORY.md`.
   **Gemini:** open your Gem → **Knowledge** → **Upload files** → pick `MEMORY.md`.

From now on it reads this file before every task, so every new chat already knows your company, products and how you like things written. When it saves something new it tells you in one line, like `Saved: you prefer short emails.`

## Part 5: Test that it worked (30 seconds)

1. Open your **Presales Helper** project or Gem.
2. Type `/help` and press Enter.
3. **Pass:** it shows a list of commands like `/research`, `/prep`, `/deal`.
   **Fail:** it answers something generic like "How can I help?". The paste didn't land. Go back to Part 2, copy again, and in Part 3 make sure you clicked **Save**.
4. Now try a real one: `/research` followed by a company you know. You should get a one-page brief with source links on every fact. If a fact has no link, the rules weren't pasted. Redo Part 2 and 3.


---

## How to use it every day

1. Go to claude.ai or gemini.google.com.
2. Click **Presales Helper** on the left.
3. Type what you need, like you're texting a smart coworker. Press Enter.

Copy any of these and change the company name. Plain English works too.

| Type this | You get |
|---|---|
| `/research Acme Corp` | A 1-page brief before a meeting |
| `/prep Acme, their CTO attends` | Questions to ask on the call |
| `/followup` (paste your meeting notes above it) | Recap email + CRM notes |
| `/demo Acme, pains: X, Y, Z` | What to show and what to say |
| `/deck Acme` | Slides |
| `/roi Acme` | A business-case spreadsheet (it asks you for numbers first) |
| `/rfp` (attach the RFP first) | Filled-in answers |
| `/battlecard CompetitorX` | Where you win and what to say |
| `/deal Acme` | **Does everything above for a new deal in one go** |
| `/today` | Preps every meeting on your calendar (needs Calendar connected, see Advanced) |
| `/remember I always cc my manager` | Saved for every future chat |
| `/help` | Shows this list |

**To attach a file** (RFP, product doc, pricing sheet): click the **+** or **📎** paperclip button next to the typing box, pick the file, then type your request.

Stuck? Type: `How do I use you?`

---

## 3 rules for you

1. **Give it your stuff.** Attach product docs, pricing, past wins. It only knows what you give it.
2. **Read before you send.** It writes drafts. You make the final call.
3. **No secret data** in tools your company hasn't approved.

The AI follows its own strict rules too: never lie, never make things up, cite every fact. See [RULES.md](RULES.md). They're already inside the cheat sheet.

---

## Something not working?

| Problem | Fix |
|---|---|
| I can't find the downloaded ZIP | Press **Ctrl + J** in Chrome or Edge to see downloads. Click **Show in folder**. |
| Windows says the ZIP "may be unsafe" | It's text files only. Click **Keep** or **More info** → **Run anyway**. |
| The folder only has one file inside, or files end in `.txt` instead of `.md` | The ZIP wasn't fully extracted. Right-click the ZIP again → **Extract All...**. |
| I don't see **Projects** in Claude | Projects need a paid Claude plan. Use Gemini instead, or ask your manager. |
| I don't see **Gems** in Gemini | Click the **☰** menu top-left. Gems is near the bottom. |
| The paste looks cut off | Go back to Notepad, press Ctrl + A then Ctrl + C again, then paste again. |
| It gives generic answers | Attach your product docs and tell it the customer's problems. More info in = better answers out. |
| The file opens as a web page instead of text | Right-click **`ALL-IN-ONE.md`** → **Open with** → **Notepad** (Windows) or **TextEdit** (Mac). |

---

<details>
<summary><b>Advanced (optional): for people who use Claude Code or Gemini CLI</b></summary>

You already have the folder from Part 1. No git needed.

**Windows:** open the kit folder and double-click **`install.bat`**. If Windows asks "Do you want to run this?", click **More info** → **Run anyway**.

**Mac / Linux:** open Terminal, type `cd ` (with a space), drag the kit folder into the Terminal window, press Enter, then run:
```bash
./install.sh
```

Either one puts the 8 skills in `~/.claude/skills`, adds the rules to `~/.claude/CLAUDE.md`, creates your memory file at `~/.claude/presales-memory.md`, and (if you have Gemini CLI) adds the playbooks to `~/.gemini/GEMINI.md`. Restart your tool afterwards. In Claude Code you can then type `/account-research Acme` and the other skill names directly.

**claude.ai Skills instead of a Project:** Settings → Capabilities → turn on **Code execution and file creation**, then Skills → **Upload skill** → upload each zip from `upload-to-claude/`.

**Connect your tools:** Claude: Settings → **Connectors** → add Google Drive, Gmail, Calendar, your CRM. Gemini: turn on Google Workspace apps. Then you can say `Prep my next meeting from my calendar`.

**Brand your decks:** edit `skills/my-deck/SKILL.md` and set your colors, fonts and logo.

</details>
