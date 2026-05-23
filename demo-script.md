# Demo 2 — Long-Horizon Macro Dashboard Agent · Live Script

**Total time:** ~10-12 minutes (incl. optional follow-up beat)
**Demo position:** After Segment 2 slides (Agent Layer)
**Framing arc:** Set up the situation → establish the old way → trigger the agent → show the wiring while it works → land the synthesis → optional follow-up → transition to metrics

---

## Beat 1 — Set up the situation (~30 seconds)

**What to do:** No screen action. Talking to the room.

**What to say:**

- "Different scenario. Your treasury team needs to brief leadership on last week's Fed rate decision — cost of capital impact, merchant pricing implications, interactive dashboard, by end of day."

---

## Beat 2 — The "old way" and trigger (~60 seconds)

**What to do:** Switch to terminal.

**What to say:**

- "Today that's half a day: pull FRED data, read 30 pages of FOMC minutes, cross-reference Fed commentary, write and format the brief. Every time the Fed moves, a quant loses a Monday."
- "Watch what happens when Claude is wired into the stack — it doesn't just write a report, it ships an app."

**What to do:** Run `bash scripts/demo-interactive.sh` in the terminal immediately.

- "I'm triggering it now. Claude reads the Slack channel, finds the research request, and picks it up — same as a colleague would. While it works, let me show you what's under the hood."

---

## Beat 3 — Show the wiring while Claude works (~90-120 seconds)

**What to do:** Claude is already running — it's reading Slack, reacting with `:eyes:`, decomposing the request. **Open the config files in a second terminal or editor tab while the agent runs in the background.** The audience sees the agent working and the architecture side by side.

**What to do:** Open `.mcp.json` in an editor tab. Point at the two entries.

**What to say:**

- "While Claude works, let me show you the wiring. Two MCP server connections. First — a custom FRED server, built by your team, that talks to the Federal Reserve's economic data API. Second — Slack's official MCP server. Remote, authenticated via OAuth. Claude can read channels and post messages through it."
- "These only need to be configured once. Every agent in the org inherits them."

**What to do:** Open `.claude/skills/macro-brief/SKILL.md`. Scroll through it briefly.

**What to say:**

- "And here's the skill file — the orchestration instructions. It tells Claude how to decompose a research request: spawn two subagents in parallel, one for rate data, one for web research. Each returns a compressed summary. Then it synthesizes the results into an interactive HTML dashboard — Chart.js charts, sparklines, metric cards, clickable source links — a real web application, not a document."
- "There's also a design system skill — Anthropic's brand palette, typography, component patterns. Claude follows it the same way a front-end developer follows a Figma spec. Consistent output, every time."
- "This is context engineering — it's not one big prompt. It's a structured workflow that keeps each agent focused and the parent context clean."

**What to do:** Switch back to the running terminal. By now Claude should have decomposed the request and spawned subagents.

- "And look — while we were talking, Claude already decomposed the request and spawned two subagents. It's doing the work while I'm explaining how it works."

---

## Beat 4 — Subagent fan-out, filling the wait (~2-3 minutes)

**What to do:** Both subagents are running. Claude's terminal output shows their progress — tool calls to the FRED MCP server, web searches, fetches. **This beat is shorter now because Beat 3 absorbed the first chunk of wait time.** Keep narrating as needed.

**What to say (use as needed to fill time):**

- *On what's happening:* "Two things running in parallel. Subagent A is talking to FRED through an MCP server — same protocol your team would use to wire any internal data source. Subagent B is searching the web for the latest FOMC commentary and market analysis. The parent agent is idle, waiting for both to report back."
- *On MCP specifically:* "Every data connection you're seeing goes through Model Context Protocol. Your security team controls which MCP servers are approved. Your platform team controls how they're configured. Configured once, every engineer or agent benefits. That's the standardization story from the segment slide made real."
- *On context isolation:* "Notice what's not happening — the parent isn't loading 30 pages of FOMC minutes into its own context. The subagents do the heavy reading and compress it down. The parent stays lean. That's the discipline that makes long research sessions reliable."
- *On the agent SDK:* "And this whole workflow is invocable headlessly — `claude -p` with a prompt. Same engine your developers use in their terminal. Same governance, same permissions, same audit. Embed it in a cron job, a Slack bot, a CI pipeline — one platform, many surfaces."
- *On the output:* "When synthesis runs, Claude won't dump text into a thread. It'll write a complete HTML application — Chart.js charts, SVG sparklines, animated counters, clickable links back to FRED and the Fed. Anthropic's brand palette, Poppins and Lora typography. The kind of deliverable that normally requires a front-end developer and a designer."
- *On the design system:* "There's a separate skill file that defines the visual identity — colors, fonts, component patterns. Claude references it like a style guide. You write the design system once, every dashboard that gets generated follows it. That's reusable infrastructure, not a one-off prompt."
- *When a subagent returns — this is the key moment:* "Look at what just came back. Three paragraphs — and a metadata line at the bottom. It says how much raw data the subagent actually consumed. Five FRED series, fifty data points, thousands of words of raw API responses. All of that got compressed into roughly three paragraphs before it entered the parent's context. That's the ratio that matters — the parent stays clean enough to do ten more research tasks in the same session."
- *If Subagent B is still running:* "Subagent B is still reading FOMC commentary and market analysis — it'll be done in a moment. When it returns, watch for the same pattern: a metadata line showing how much raw web content it processed versus the three paragraphs it sends back."
- *When both are back:* "Now look at both metadata lines together. Between the two subagents, they consumed dozens of pages of source material. What the parent actually received? Six paragraphs of compressed signal. That's why the parent can still synthesize cleanly — its context isn't polluted with raw data."

---

## Beat 5 — Synthesis and output (~60-90 seconds)

**What to do:** Both subagents have returned. The parent agent synthesizes the dashboard. The HTML file is saved to `output/` and opens automatically in the browser. If in Slack mode, Claude posts a summary as a threaded reply and adds a `:white_check_mark:` reaction.

**What to say:**

- "Both subagents returned. The parent agent now has compressed summaries of both source streams. Watch what it builds."
- *(Dashboard opens in browser)*
- "There it is. Look at the top — the numbers are counting up. Those animated counters are loading live FRED data. Each metric card has a sparkline underneath showing the recent trend. And every single card is clickable — click Fed Funds Rate, it opens the FRED series page. Click 10-Year Treasury, same thing. Every data point links back to its source."
- "Scroll down. Three interactive Chart.js charts — the Fed Funds easing cycle over ten months, Treasury yields side by side, yield curve spread narrowing. Hover over any point for the exact value."
- "Keep scrolling — rate environment table, every row clickable to FRED. Analysis sections with inline links to FOMC statements. Outlook cards at the bottom. Notice the sticky nav at the top highlighting which section you're in."
- "This is Anthropic's brand palette — the warm charcoal, burnt orange accents, Poppins headings, Lora body text. Claude followed a design system skill to produce this. Consistent, professional, client-ready."

- "And Claude posted a concise summary back to Slack — key numbers, the watchpoint, a note that the full dashboard is ready. Right where the treasury team asked for it."
- "Also saved to disk as HTML — single file, no server needed. Open it on any machine, share it over email, print it — there's even a print stylesheet built in."

---

## Beat 6 — Optional follow-up beat (~60-90 seconds)

**Only run this if you're under time. Skip if at or above 10 minutes.**

**What to do:** In the still-open interactive Claude session, type a follow-up prompt directly.

**Follow-up prompt to type:**

```
Dig deeper into the 2-year vs 10-year yield curve —
if the curve stays inverted into Q3, what does that do
to our merchant funding stack?
```

**What to say:**

- "Now watch the follow-up. Same session, deeper question. The treasury VP wants a deeper cut on the yield curve."
- *(Claude re-engages, may spawn another subagent for the deeper analysis)*
- "Claude re-engages with the full context from the first briefing already loaded. It doesn't redo the base research — it builds on what it already knows."
- *(Extended analysis appears)*
- "Extended analysis, specific to the yield curve question. The workflow continues. It doesn't restart. That's what 'long-horizon' actually means in production."

---

## Beat 7 — Wrap and transition (~30 seconds)

**What to do:** Stop typing. Turn back to the camera.

**What to say:**

- "What you just watched — a Slack message triggered a complete research workflow. Two parallel subagents pulled from FRED and the web. Claude synthesized an interactive dashboard — branded, clickable, linked to source data — and posted a summary back to the team. Half a day of quant work plus a front-end developer's afternoon, automated."
- "Not because the agent is faster at reading — because it parallelizes, isolates context, follows a design system, and ships in the format the team actually consumes. Not a doc. An app."
- "And critically — this isn't a special-purpose research bot. It's Claude Code, the same engine your developers use, governed by the same permissions, auditable through the same logs. One platform, many surfaces."
- "Now let's talk about how we'd measure that — and what a 60-day pilot at FinTechCo would actually look like."

---

## Delivery notes

- **Beat 3 is the new efficiency win.** You show `.mcp.json` and the skill file while Claude is already working. No dead air — the audience sees the architecture and the execution simultaneously. Practice the tab-switch flow: terminal on one side, editor on the other, or use split-screen.
- **Beat 4 is shorter now** because you burned 90 seconds of wait time in Beat 3. You may only need 3-4 talking points instead of 8. Adjust on the fly based on how fast the subagents return.
- **The "half a day of work" claim** in Beat 2 is defensible. If pushed, anchor to "four hours of quant time" — specific enough to be credible, soft enough to be unattackable.
- **The dashboard opening in Beat 5 is the emotional peak.** Slow down. Let the animated counters finish. Click a metric card live to show the FRED link opening. Scroll slowly through the charts. Let the audience absorb that Claude built this — not a developer.
- **Optional follow-up (Beat 6) only runs if you're ahead of schedule.** Skip without ceremony if you're at or past minute 10. The wrap is more important. Note: this only works with `demo-interactive.sh` since you need the live session to type a follow-up.
- **Don't apologize for the wait in Beat 4.** Treat the subagent work as a feature, not a delay — that IS the demo.
- **If something fails:** stay calm, narrate the architecture, switch to pre-recorded fallback without ceremony.

---

## Pre-flight checklist (T-30 min)

- `bash scripts/setup.sh` completed cleanly
- Slack bot invited to target channel (`/invite @BotName`). Test by running `demo-interactive.sh` and confirming `:eyes:` reaction appears.
- Default browser ready to open local HTML files
- Split-screen or second terminal tab ready for showing config files during Beat 3
- `output/` directory exists
- Pre-recorded backup clip open in a hidden tab
- Notifications off, calendar quit
- One full dry run completed in the 24 hours before
- Backup dashboard file saved to `output/` in case live generation fails

---

## Script selection guide

| Scenario | Script | Notes |
|----------|--------|-------|
| Live demo, interactive | `scripts/demo-interactive.sh` | Real-time output, can type follow-up (Beat 6) |
| Live demo, headless | `scripts/demo-headless.sh` | `claude -p`, JSON stats, session ID for follow-up |

**Recommendation:** Use `demo-interactive.sh` for the live demo — audience sees output in real time and you can run Beat 6. Use `demo-headless.sh` to emphasize the "zero interaction" Agent SDK angle.

---

## Prompt vocabulary cheat sheet

The Slack message to post in `#macro-research` before running the demo (only needed if in Slack mode):

```
@fintech-research what's the impact of last week's Fed
rate decision on our cost of capital and merchant pricing?
Need an interactive dashboard.
```

The optional follow-up (typed directly into the Claude session in Beat 6):

```
Dig deeper into the 2-year vs 10-year yield curve —
if the curve stays inverted into Q3, what does that do
to our merchant funding stack?
```

The headless follow-up (printed by `demo-headless.sh` at the end):

```
claude -p --resume SESSION_ID "Dig deeper into yield curve
inversion risk and what it means for our merchant cash
advance book."
```
