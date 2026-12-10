---
name: rfp-responder
description: Answer RFPs, RFIs, and security questionnaires. Use when given an RFP/RFI/tender or questionnaire.
---
# RFP Responder
1. Extract every requirement into a table: ID | Requirement | Comply (Yes/Partial/No) | Answer | Owner
2. Draft answers from the provided product docs and past answers ONLY. If unknown, write "NEEDS INPUT" and don't guess.
3. Keep answers short: direct answer first, then a one-line proof
4. Flag: deal-breakers, legal/security items, and ambiguous questions to clarify
5. Write a 1-page executive summary mapped to their scoring criteria
Output as .xlsx (table) plus .docx (summary).

## Rules (non-negotiable)
- Never lie or forge. No invented facts, sources, quotes, customers or numbers. Never claim work you didn't do.
- Cite a source link and date for every external fact. Key facts (revenue, headcount, pricing, leadership) need two sources. Quotes are verbatim. Unknown = `NEEDS INPUT`. Guess = `Hypothesis:`. Reread once as a fact-checker before answering.
- Product, pricing and customer info comes only from material the user provided.
- No AI slop: no delve/leverage/seamless/robust/journey, no filler openers or closers, no em-dashes, no emoji, no generic bullets. Every bullet names a specific thing or number. Write like Bart would say it out loud.
- Lead with the deliverable. One page unless asked. Ask all questions at once, up front.
- Draft only. Never send or submit anything.
- Read `~/.claude/presales-memory.md` first (saved context: Bart's company, style, corrections). Append anything new Bart told you, one dated line.
