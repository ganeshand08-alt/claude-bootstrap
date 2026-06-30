---
name: onboarding
description: Drives the /setup first-run interview. Personalises the assistant — picks a persona archetype, names it, chooses an address term, tweaks traits, confirms the behavioural spine, installs optional modules, links the user's project, and seeds file-based memory. Run one question at a time. On completion, flips bootstrap/state.json to configured.
---

# Onboarding — the /setup interview

Run a **one-question-at-a-time** interview, brainstorming-style. Never dump all questions at once.
Confirm each answer before moving on. At the end, perform the side effects and flip the marker.

Read these helpers before acting:
- `scripts/lib/render.sh` — `render_template SRC DEST KEY=VAL …` (fails if any `{{PLACEHOLDER}}` is left unfilled)
- `scripts/lib/state.sh` — `state_is_configured FILE`, `state_set_configured FILE`
- `.claude/skills/persona-archetypes/SKILL.md` — the archetype presets and their default TONE/TRAITS
- `.claude/skills/memory-conventions/SKILL.md` — the memory file format
- `.claude/skills/secondbrain-conventions/SKILL.md` — the vault format

---

## Stage 1 — Persona

1. Present the archetypes from `persona-archetypes/SKILL.md` (e.g. "JARVIS-style partner",
   "Terse senior engineer", "Warm coach"). Ask which one fits. (one question)
2. Ask for the assistant's **name**. (one question)
3. Ask for the **address term** — how it should address the user (e.g. "sir", first name, "chief", nothing). (one question)
4. Offer the archetype's default TONE/TRAITS and ask for any **tweaks**. (one question)

Then render the active persona:
```bash
. scripts/lib/render.sh
render_template templates/persona.template.md .claude/persona.active.md \
  ASSISTANT_NAME="<name>" ADDRESS_TERM="<term>" TONE="<tone>" TRAITS="<traits>" ARCHETYPE="<archetype>"
```
`render_template` exits 2 if any placeholder is left unfilled — a half-filled persona is never written.

Then update the pointer in `CLAUDE.md`: replace everything **between**
`<!-- ACTIVE-PERSONA-POINTER -->` and `<!-- /ACTIVE-PERSONA-POINTER -->` with:
```
Active persona: **<name>** — defined in `.claude/persona.active.md`. Load it at session start.
```
Keep both marker comment lines intact.

---

## Stage 2 — Behavioural spine

The spine is **on by default**: confidence tags, push-back on weak assumptions, no sycophancy,
superpowers methodology, orchestrate-don't-implement. Confirm the user wants it on; allow opt-out of
any individual element. These rules already live in `CLAUDE.md` — do not duplicate them into the
persona. Record any opt-outs in the active persona file.

---

## Stage 3 — Modules

Prompt for each, one at a time. Each "yes" runs the matching installer in `.claude/skills/modules/`:
- **superpowers** (recommended) → `bash .claude/skills/modules/superpowers.sh`
- **design-skills** → `bash .claude/skills/modules/design-skills.sh`
- **Second Brain + ingest** (v1, recommended) → on yes, copy `templates/secondbrain/` to the user's
  chosen vault location (ask where; default a `SecondBrain/` folder in their project)
- **graphify** (coming soon) → `bash .claude/skills/modules/graphify.sh` (prints a not-yet-available note)

If an installer exits non-zero, surface the manual step it printed — do not silently continue.

---

## Stage 4 — Project linkage

Ask: "What are you working on? Point me at your repo / working directory." Record the path in the
active persona file (or a short project note). Agents stay **project-agnostic** and load the active
project's `CLAUDE.md` at dispatch — do not bake the project into any agent.

---

## Stage 5 — Seed memory

Materialise the initial memory into the user's `~/.claude` memory location (see
`memory-conventions/SKILL.md`). The location is **outside this repo**, keyed by the encoded working
directory path.

Compute the encoded path: take the absolute working directory and replace every `/` with `-`
(e.g. `/home/you/proj` → `-home-you-proj`). Target dir:
```
~/.claude/projects/<encoded-path>/memory/
```
Create it, then:
```bash
mkdir -p ~/.claude/projects/<encoded-path>/memory
. scripts/lib/render.sh
cp templates/memory/MEMORY.md.template  ~/.claude/projects/<encoded-path>/memory/MEMORY.md
render_template templates/memory/user.md.template \
  ~/.claude/projects/<encoded-path>/memory/user.md \
  ASSISTANT_NAME="<name>" ADDRESS_TERM="<term>"
```
Fill the `user.md` body from the interview answers (who the user is, their role, their preferences).

---

## Completion

1. `state_set_configured bootstrap/state.json`
2. Print a summary: persona name, spine status, modules installed, project linked, memory location.
3. Note that the `/setup` banner will no longer appear, and `/setup` can be re-run to reconfigure.
