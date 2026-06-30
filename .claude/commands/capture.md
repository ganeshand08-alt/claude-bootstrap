---
description: Quick-capture a note, paste, URL, or snippet to the inbox for later processing.
---

# /capture <text or paste>

Capture anything fast — a note, an email, a URL, a snippet — without breaking flow. Do not deeply
process it now; just file it cleanly.

1. Append the raw input to the inbox: `<vault>/inbox.md` (create it if absent), with a timestamp and
   a one-line auto-summary.
2. Do a light triage tag only — note whether it looks like a **fact** (→ later `/ingest`), an
   **action**, a **decision**, or a **reference**. Don't act on it yet.
3. Confirm what was captured in one line.

Heavy cleaning and filing into the vault happens later via `/ingest`. Conventions:
`.claude/skills/ingest/SKILL.md`.
