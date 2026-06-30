---
name: session-closeout
description: End-of-session save. Triggers on "wrap up", "close out", "save my work", "end session", "I'm done for now", or any equivalent. Two steps — (1) write/update a RESUME doc so a cold session can resume in under a minute, (2) update persistent memory + its MEMORY.md index.
---

# Session close-out

Run when the user says **"wrap up"**, **"close out"**, **"save my work"**, **"end session"**,
**"I'm done for now"**, or any equivalent. Do both steps in order, then report. Keep it tight — the
goal is a fast, accurate save of unfinished work, not a full housekeeping sweep.

---

## Step 1 — Write the RESUME doc

Capture where the session is so a cold-start session can orient in under a minute.

**Where it goes:** the active project's `docs/superpowers/RESUME-<topic>.md`. If the work was vault
or config meta-work, write a `RESUME-<topic>.md` alongside the relevant area. If unsure, ask once —
don't scatter resume docs.

If a RESUME doc already covers this thread, **append a new dated section** rather than overwriting.

Use `templates/RESUME.template.md` as the structure:
- **What we did** — goal + what was accomplished.
- **State right now** — saved vs uncommitted, branch, what works / what's half-done.
- **Open items / next steps** — ordered, specific enough to act on cold.
- **How to resume** — what to read first, where to pick up.

Tag uncertain claims `[INFERRED]` / `[GUESSING]`.

---

## Step 2 — Update memory

For anything useful to a **future** session, write or update a memory file per
`.claude/skills/memory-conventions/SKILL.md` (under `~/.claude/projects/<encoded-path>/memory/`).

Types: `user` (role/prefs), `feedback` (how the assistant should behave), `project`
(decisions/goals/constraints), `reference` (external resources/locations).

Do NOT save: code or file structure (derivable from the repo), ephemeral task state (the RESUME
doc's job), or anything already in `CLAUDE.md`.

Refresh the one-line pointer in `MEMORY.md` for every file written or updated.

---

## Report back

```
## Wrapped — <date>
**Resume doc:** <path>
**Memory:** <files written/updated, or "no changes">
**Unfinished:** <one-line headline of what's left>
```

Do not re-narrate the whole session — the resume doc covers it.
