# Presales AI Kit

Teach Claude or Gemini how to do your presales work: research companies, prep calls, write demo scripts, build decks and ROI models, answer RFPs, write follow-ups.

Setup takes about 5 minutes. You do it once. No coding. Works on Windows and Mac.

**This kit is yours.** After setup, everything lives inside your AI. Nobody else maintains it. Want to change a rule, add a playbook or fix how it writes? Edit `RULES.md`, `MEMORY.md` or `ALL-IN-ONE.md` in Notepad and paste the new version into your project. That's it.

---

## Part 1: Download the kit (2 minutes)

1. Scroll to the top of this page.
2. Click the green **`<> Code`** button.
3. Click **Download ZIP**. It saves to your **Downloads** folder.
4. Open your **Downloads** folder.
5. Find **`presales-ai-kit-master.zip`**.
6. **Windows:** right-click it → **Extract All...** → **Extract**.
   **Mac:** double-click it.
7. A new folder called **`presales-ai-kit-master`** appears. Open it.

## Part 2: Copy the cheat sheet (1 minute)

1. Inside the folder, find the file **`ALL-IN-ONE.md`**.
2. **Windows:** right-click it → **Open with** → **Notepad**.
   **Mac:** right-click it → **Open With** → **TextEdit**.
3. Click anywhere inside the text.
4. Press **Ctrl + A** (Mac: **Cmd + A**). All the text turns blue.
5. Press **Ctrl + C** (Mac: **Cmd + C**). It's copied.
6. Leave Notepad open in case you need to copy again.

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

## Part 4 (optional but worth it): let it learn about you (1 minute)

1. In the kit folder, find **`MEMORY.md`**. Right-click → **Open with** → Notepad (Mac: TextEdit).
2. Fill in the first 5 lines (your name, role, company, what you sell, who you sell to). Save.
3. **Claude:** open your **Presales Helper** project → on the right, **Add content** or **+** under Files → pick `MEMORY.md`.
   **Gemini:** open your Gem → **Knowledge** → **Upload files** → pick `MEMORY.md`.

From now on it reads this file before every task and learns your style as you go. When it learns something it tells you in one line, like `Remembered: you prefer short emails.`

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
| `/remember I always cc my manager` | It remembers, forever |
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
