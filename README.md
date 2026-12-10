# Presales AI Kit

Teach Claude or Gemini how to do your presales work: research companies, prep calls, write demo scripts, build decks and ROI models, answer RFPs, write follow-ups.

Setup takes 3 minutes. You do it once.

---

## Step 1: Get the kit

Click the green **Code** button at the top of this page, then **Download ZIP**. Unzip it.

## Step 2: Copy the cheat sheet

1. Open the file **`ALL-IN-ONE.md`** (any text editor works)
2. Select all (**Ctrl+A** / **Cmd+A**)
3. Copy (**Ctrl+C** / **Cmd+C**)

## Step 3: Paste it into your AI

**Using Claude?**
1. Go to [claude.ai](https://claude.ai) → **Projects** → **New project**
2. Name it `Presales Helper`
3. Click **Instructions** → paste → **Save**

**Using Gemini?**
1. Go to [gemini.google.com](https://gemini.google.com) → **Gems** → **New Gem**
2. Name it `Presales Helper`
3. Click the **Instructions** box → paste → **Save**

Done.

---

## How to use it

Open your `Presales Helper` project or Gem and type what you need. Swap in your own company names.

| Type this | You get |
|---|---|
| `Research Acme Corp` | 1-page brief before a meeting |
| `Prep my discovery call with Acme. Their CTO attends` | Questions to ask |
| `Write the follow-up` (paste your meeting notes first) | Recap email + CRM notes |
| `Write a demo script for Acme. Their pains: X, Y, Z` | What to show and say |
| `Make a solution deck for Acme` | Slides |
| `Build an ROI model for Acme` | A business-case spreadsheet (it asks you for numbers) |
| `Answer this RFP` (attach the RFP + your product docs) | Filled-in answers |
| `Battlecard vs. CompetitorX` | Where you win and what to say |

Stuck? Type: `How do I use you?`

---

## 3 rules for you

1. **Give it your stuff.** Attach product docs, pricing, past wins. It only knows what you give it.
2. **Read before you send.** It writes drafts. You make the final call.
3. **No secret data** in tools your company hasn't approved.

The AI follows its own strict rules too. See [RULES.md](RULES.md). They're already included in the cheat sheet.

---

<details>
<summary><b>Advanced: install as real skills (Claude Code, Gemini CLI, claude.ai Skills)</b></summary>

**claude.ai Skills (instead of a Project)**
Settings → Capabilities → turn on **Code execution and file creation**, then Skills → **Upload skill** → upload each zip from `upload-to-claude/`.

**Claude Code or Gemini CLI**
```bash
git clone https://github.com/NicolasR27/presales-ai-kit.git
cd presales-ai-kit
./install.sh
```
Restart your tool.

**Connect your tools**
Claude: Settings → **Connectors** → add Google Drive, Gmail, Calendar, your CRM.
Gemini: turn on Google Workspace apps.
Then you can say things like `Prep my next meeting from my calendar`.

**Brand your decks**
Edit `skills/my-deck/SKILL.md` and set your colors, fonts and logo.

</details>
