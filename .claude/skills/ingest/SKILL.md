---
name: ingest
description: The capture + ingest flow for the Second Brain. /capture files a raw note to the inbox; /ingest cleans a URL/file/note and routes it into the vault as a structured page plus, where relevant, memory. Read with secondbrain-conventions and memory-conventions.
---

# Ingest — capture & file knowledge

This skill defines how raw material becomes durable, linked knowledge. Two entry points: `/capture`
(fast, raw) and `/ingest` (clean + file). Read alongside `secondbrain-conventions` and
`memory-conventions`.

## /capture — fast inbox

Append the raw input to `<vault>/inbox.md` with a timestamp and a one-line summary. Light triage tag
only (fact / action / decision / reference). No deep processing. The inbox is a holding area; items
are processed later by `/ingest` or reviewed in bulk.

## /ingest — clean and file

For non-trivial sources, dispatch the **ingest agent** (`.claude/agents/ingest.md`) to do the
cleaning, so heavy content stays out of the main context.

1. **Acquire & clean**
   - URL: fetch and strip nav/ads/boilerplate down to the article body.
   - File: extract text (and, for documents with charts/tables, prefer page images where available).
   - Note: take as-is.
2. **Classify** the domain and choose the page type: `source`, `concept`, `entity`, or `synthesis`.
3. **Write the page** under `wiki/` per `secondbrain-conventions` — frontmatter + Summary / Key Facts
   / Details / Cross-references / Open Questions. Lowercase-hyphenated filename.
4. **Link it** — add the `index.md` entry and at least one `[[cross-link]]` to an existing page.
5. **Memory spillover** — if the source revealed a durable fact about the user or an active project,
   update memory per `memory-conventions` (not ephemeral task state).
6. **Report** — source, page(s) created/updated, new pages, new cross-links.

## Rules

- Never ingest over immutable source material — keep the original; the vault page is a derived summary.
- Cite specifics (numbers, names, dates) in Key Facts — a vague page is a useless page.
- Flag contradictions with existing pages in Open Questions rather than silently overwriting.
