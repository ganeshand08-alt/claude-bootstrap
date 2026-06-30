---
name: secondbrain-conventions
description: How to read and write the Second Brain vault — Obsidian-style markdown with wikilinks, per-page frontmatter, required sections, callouts, and index maintenance. Read this before writing any vault page or answering from the vault.
---

# Second Brain conventions

The vault is an Obsidian-style markdown knowledge base. One page per source, topic, or entity, all
cross-linked. Read this before writing a page or answering from the vault.

## Page frontmatter

```yaml
---
title: Human-readable title
type: source | concept | entity | synthesis
tags: [tag1, tag2]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---
```

## Required sections on a knowledge page

```markdown
## Summary
2–4 sentence synthesis of what this page covers and why it matters.

## Key Facts
- Concrete, specific bullets — numbers, names, dates, decisions.

## Details
Prose with sub-headings as needed.

## Cross-references
- [[other-page]] — one-line reason it's related.

## Open Questions
- Gaps, contradictions, things needing clarification.
```

## Cross-linking

- Always use `[[page-name]]` for internal links — no path prefix; Obsidian resolves by filename.
- Use `[[page-name|display text]]` when the display text differs.
- Orphan pages (no inbound links) are a lint warning — link new pages to at least one existing page.

## File naming

Lowercase, hyphenated: `vector-databases.md`, `team-onboarding.md`.

## Callouts (Obsidian flavour)

```markdown
> [!note] Title
> Body text.
```
Use `note`, `tip`, `warning`, `quote` sparingly for emphasis.

## Reading the vault

To answer a question: read `index.md` → identify relevant pages → read them → synthesise with
`[[page]]` citations. If a substantial new insight emerges, offer to file it as a `synthesis` page.

## Index maintenance

Whenever you add or rename a page, update `index.md` with a one-line entry. Keep it current — the
index is how the vault stays navigable.
