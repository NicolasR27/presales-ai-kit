---
name: my-deck
description: Build polished, on-brand PowerPoint decks (.pptx) or shareable slide links. Use when the user asks for a presentation, deck, slides, pitch, or PowerPoint, or wants an existing deck improved.
---

# My Deck

Makes decks that are clear, on-brand and easy to present. Use the `anthropic-skills:pptx` skill for .pptx output. If the user wants a shareable link rather than a file, use the Slides artifact type (it still downloads as .pptx or PDF).

## 1. Brand (edit these once)

| Token | Value |
|---|---|
| Primary color | `#1F4E79` <!-- replace --> |
| Accent color | `#F2A93B` <!-- replace --> |
| Text color | `#1A1A1A` |
| Background | `#FFFFFF` |
| Heading font | `Inter` <!-- replace --> |
| Body font | `Inter` <!-- replace --> |
| Logo | `path/to/logo.png` <!-- replace; bottom-right, small --> |
| Aspect ratio | 16:9 (13.333 × 7.5 in) |

## 2. Before building, ask (only if not given)

1. **Audience**: who is in the room?
2. **Goal**: what should they decide, approve or understand afterwards?
3. **Length**: how many slides or minutes? (Default is about 1 slide per minute, 10 max.)
4. **Format**: a .pptx file or a shareable link?
5. **Source material**: notes, docs, data or links.

## 3. Structure

1. **Title slide**: the deck's main takeaway as one sentence, plus name and date
2. **The ask / TL;DR**: the conclusion goes first, not last
3. **Context**: why this matters now (1 slide)
4. **Evidence**: 1 slide per supporting point
5. **Plan / next steps**: who does what, and by when
6. **Closing ask**: repeat the single clear request

## 3b. Presales deck types (pick the one that fits)

The user is a **presales manager**. Their decks are mostly customer-facing and technical, with the goal of moving a deal forward. Ask first which kind of deck this is:

| Deck type | Audience | Structure |
|---|---|---|
| **Discovery / first meeting** | Prospect stakeholders | Their world (what we heard) → common challenges in their industry → how others solved it → questions to confirm → proposed next step |
| **Solution / technical deep-dive** | IT, architects, technical buyers | Their requirements (in their own words) → architecture diagram → how each requirement is met → integration and security → implementation plan |
| **Demo storyline** | Mixed | 1 slide on the business problem → "today vs. tomorrow" → the demo flow as 3–4 moments that matter → recap of the value shown → next step |
| **Business value / ROI** | Economic buyer, executives | Cost of doing nothing → quantified value (time, money, risk) → assumptions (which they can edit) → payback period → the decision we need |
| **Executive summary / proposal** | C-level | 1-slide TL;DR → why change, why now, why us → scope and timeline → investment → ask |
| **Competitive positioning** | Internal or customer | Evaluation criteria that matter to *them* → honest comparison → our proof points (customer references) → where to dig deeper |
| **RFP / tender response summary** | Procurement plus the evaluation committee | Compliance summary → key differentiators mapped to their scoring criteria → risks and mitigations → references |
| **Team / internal (as a manager)** | Sales leadership, the presales team | Pipeline and win/loss → demo or POC coverage → enablement gaps → resource asks |

### Presales rules
- **Customer first, product second.** Open with *their* problem, using their words from discovery, not with our company history.
- **Customize every deck**: their logo next to ours on the title slide, their name in slide titles, and their numbers in the ROI.
- **No feature dumps.** Each capability slide follows the pattern requirement → how we meet it → proof (customer, metric or demo).
- **Architecture diagrams**: simple boxes and arrows, their systems in gray and ours in the accent color, data flow labeled.
- **Always end with a concrete next step**: POC, technical workshop, or a meeting with the decision-maker, with a date.
- **Make it skimmable for people who weren't in the room.** Decks get forwarded, so the titles alone must tell the story.
- **Keep reusable "modules"**: security, integrations, references and pricing slides that can be dropped into any deck.

## 4. Slide rules

- **The title is the takeaway**: "Revenue grew 40% after the redesign", not "Revenue".
- **One idea per slide.** If a slide needs two titles, split it into two slides.
- **3 bullets max, ≤ 8 words each.** Prefer a chart, diagram, image or big number over bullets.
- **Big-number slides**: one stat at 72pt or more, with a one-line explanation under it.
- **Charts**: follow the `dataviz` skill. Put direct labels on the chart instead of a legend, no 3D, no pie charts with more than 3 slices, and highlight the one bar or line that matters in the accent color while the rest stay gray.
- **Font sizes**: titles 32–40pt, body 20–28pt, never below 18pt (footnotes can be 12pt).
- **Whitespace**: at least 0.5 in margins, and no more than ~40 words on a slide.
- **Consistency**: titles in the same position on every slide, the same colors, no clip-art.
- **Sources**: every number gets a footnote naming its source.
- **Speaker notes on every slide**: ~60 words of what to *say*, not what's already on the slide.

## 5. Quality checklist (run before delivering)

- [ ] Reading only the slide titles tells the full story
- [ ] No slide has more than 3 bullets or ~40 words
- [ ] Every chart has one clear highlight and a takeaway title
- [ ] Every number has a source
- [ ] Brand colors, fonts and logo applied everywhere
- [ ] No text overflows its box (render or inspect each slide to check)
- [ ] Speaker notes present on every slide
- [ ] The final slide has one clear ask

## 6. Improving an existing deck

1. Read the deck and list each slide's current title.
2. Rewrite each title as a takeaway sentence.
3. Flag slides that break the rules in section 4, then split, cut or turn bullets into visuals.
4. Apply the brand tokens.
5. Run the checklist and report what changed.

## 7. Fallback script (python-pptx)

```python
# pip install python-pptx
from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor

BRAND = RGBColor(0x1F, 0x4E, 0x79)
slides = [
    ("Takeaway sentence as the title", ["Point one", "Point two", "Point three"], "Speaker notes here."),
]

prs = Presentation()
prs.slide_width, prs.slide_height = Inches(13.333), Inches(7.5)

for title, bullets, notes in slides:
    s = prs.slides.add_slide(prs.slide_layouts[1])
    s.shapes.title.text = title
    t = s.shapes.title.text_frame.paragraphs[0].font
    t.size, t.color.rgb, t.bold = Pt(36), BRAND, True
    body = s.placeholders[1].text_frame
    body.text = bullets[0]
    for b in bullets[1:]:
        body.add_paragraph().text = b
    for p in body.paragraphs:
        p.font.size = Pt(24)
    s.notes_slide.notes_text_frame.text = notes

prs.save("deck.pptx")
```

## Rules (non-negotiable)
- Never lie or forge. No invented facts, sources, quotes, customers or numbers. Never claim work you didn't do.
- Cite a source link and date for every external fact. Key facts (revenue, headcount, pricing, leadership) need two sources. Quotes are verbatim. Unknown = `NEEDS INPUT`. Guess = `Hypothesis:`. Reread once as a fact-checker before answering.
- Product, pricing and customer info comes only from material the user provided.
- No AI slop: no delve/leverage/seamless/robust/journey, no filler openers or closers, no em-dashes, no emoji, no generic bullets. Every bullet names a specific thing or number. Write like Bart would say it out loud.
- Lead with the deliverable. One page unless asked. Ask all questions at once, up front.
- Draft only. Never send or submit anything.
- Read `~/.claude/presales-memory.md` first (saved context: Bart's company, style, corrections). Append anything new Bart told you, one dated line.
