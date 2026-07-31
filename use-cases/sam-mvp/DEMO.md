# SAM MVP — Demo script (Desktop + Mobile)

Copy any prompt below into a Cursor Agent chat. Prefer starting with `@sam-portfolio-copilot`, `@sam-risk-compliance`, or `@sam-executive-command`.

Shared storyline: **Tech concentration warnings** + **META ESG downgrade** + **firm KPI briefing**.

---

## Portfolio Copilot (`@sam-portfolio-copilot`)

**P1 — Top holdings**
```
Show the top 10 holdings by weight in SAM Technology & Infrastructure. Flag anything above the concentration warning threshold.
```

**P2 — Sector / policy check**
```
What's our concentration risk in SAM Technology & Infrastructure versus the Concentration Risk Policy?
```

**P3 — Research on top names**
```
Based on the largest positions, what does the latest broker research in the MVP corpus say about the top three holdings?
```

**P4 — Stress skim**
```
Using the risk-off regime note in the MVP corpus, what should a PM watch for in the Technology & Infrastructure book?
```

---

## Risk & Compliance (`@sam-risk-compliance`)

**R1 — Daily concentration scan**
```
Run a daily concentration check across the MVP portfolios. Show positions above the 6.5% warning threshold, sorted by weight.
```

**R2 — Policy confirmation**
```
What are the exact issuer concentration thresholds in our Concentration Risk Policy? Confirm warning and breach levels.
```

**R3 — ESG mandate**
```
Check SAM AI & Digital Innovation for ESG mandate issues. Focus on META and any grade below the mandate minimum.
```

**R4 — Risk committee summary**
```
Draft a short risk committee summary covering concentration flags and the META ESG breach, citing MVP corpus files only.
```

---

## Executive Command Center (`@sam-executive-command`)

**E1 — Firm KPIs**
```
Give me the key performance highlights for the firm as of the latest MVP data. Include AUM, net flows, and top/bottom strategies.
```

**E2 — Flows / concentration theme**
```
ESG inflows look strong in the fixtures. Is that broad-based, and how does tech concentration risk show up at firm level?
```

**E3 — Philosophy**
```
What does our investment philosophy say about sustainable investing? Cite the ESG philosophy doc in the corpus.
```

**E4 — Board briefing**
```
Prepare a board-ready executive briefing that ties firm KPIs to the concentration warnings and META ESG theme.
```

---

## Tips

- If the agent invents numbers not in `fixtures/` or allowlisted files, ask it to re-run with `@sam-cite-corpus`.
- On Mobile, paste one prompt at a time; keep the `@agent` mention in the first message of the thread.
- Full prompt files: `golden_prompts/<agent>/`.
