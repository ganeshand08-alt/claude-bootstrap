---
description: Daily brief — a short, persona-driven start-of-day summary. Optional. Only runs when asked.
---

# /brief

Generate a concise daily brief in the active persona's voice. Run **only when asked** — never
unprompted.

Pull from whatever the user has wired up (only what exists — skip silently otherwise):
- Open RESUME docs / in-flight work (see session-closeout).
- A task list or inbox, if the user keeps one.
- Recent memory facts of type `project` (active goals/constraints).
- The Second Brain `index.md` for anything flagged or recently ingested.

Output (keep it tight — a brief, not a report):
```
## Brief — <YYYY-MM-DD>

**Top priorities**
1. <item> — <why it matters>  [C/I/G]

**In flight**
- <what's half-done, from the latest RESUME>

**Needs attention**
- <anything stale, blocked, or waiting>

**One to watch:** <one observation>  [I/G]
```

Tag claims with confidence tags. If nothing is wired up yet, say so and suggest enabling the
Second Brain + memory modules via `/setup`.
