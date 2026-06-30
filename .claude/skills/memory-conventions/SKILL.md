---
name: memory-conventions
description: The file-based persistent memory format. Memory lives outside the repo at ~/.claude/projects/<encoded-path>/memory/ — a MEMORY.md index plus one file per durable fact, each with frontmatter (name, description, metadata.type). Read this before writing or updating memory.
---

# Memory conventions

Persistent memory is **file-based** and lives **outside this repo**, keyed by the working directory:
```
~/.claude/projects/<encoded-path>/memory/
```
The encoded path is the absolute working dir with every `/` replaced by `-`
(e.g. `/home/you/proj` → `-home-you-proj`).

## Structure

- `MEMORY.md` — an index: one line per fact file (`- [Title](file.md) — summary`). Keep it in sync.
- One markdown file per durable fact, with frontmatter:
  ```yaml
  ---
  name: Short title
  description: One-line description
  metadata:
    type: user | feedback | project | reference
  ---
  ```

## Types

| Type | Holds |
|------|-------|
| `user` | Who the user is — role, working style, preferences |
| `feedback` | How the assistant should behave — tone, do's and don'ts learned over time |
| `project` | Durable decisions, goals, constraints for a project |
| `reference` | External resources / locations worth remembering |

## What NOT to store

- Code or file structure (derivable from the repo)
- Ephemeral task state (that belongs in a RESUME doc — see session-closeout)
- Anything already in `CLAUDE.md`

## Cross-linking

Use `[[wikilink]]` style to connect related facts where it helps recall. Prefer short, durable
facts over long narratives — memory is for what a future cold session needs to know fast.

## Writing rules

- One fact file = one coherent topic. Split rather than let a file sprawl.
- Update the matching `MEMORY.md` line whenever a file is created or changed.
- Use `YYYY-MM-DD` for any dates so they read clearly and stay tooling-friendly.
