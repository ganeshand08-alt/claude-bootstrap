---
description: Clean a URL, file, or note and file it into the Second Brain vault (and memory if relevant).
---

# /ingest <url | file | note>

Process a source into the knowledge vault as a structured, linked page. Dispatch the **ingest agent**
(`.claude/agents/ingest.md`) for the heavy cleaning so the main context stays clean.

Flow (the ingest skill owns the detail — `.claude/skills/ingest/SKILL.md`):
1. Fetch/read the source in full (clean web content of nav/ads; extract text from files).
2. Identify the domain and decide the page type (source / concept / entity / synthesis).
3. Write or update the vault page per `secondbrain-conventions` (frontmatter + required sections).
4. Add/refresh the `index.md` entry and cross-links.
5. If a durable fact about the user or project emerged, also update memory per `memory-conventions`.
6. Report: source, page(s) created/updated, new cross-links.
