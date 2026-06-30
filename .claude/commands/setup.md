---
description: First-run setup — interview to personalise your assistant (persona, behavioural spine, modules, project link, seed memory).
---

# /setup

Load and run the **onboarding** skill at `.claude/skills/onboarding/SKILL.md`, then conduct the
interview it defines — **one question at a time**, brainstorming-style, never a wall of questions.

Do not duplicate any interview logic here. The onboarding skill owns the stages, side effects, and
completion behaviour (rendering the persona, updating the `ACTIVE-PERSONA-POINTER` block in
`CLAUDE.md`, installing chosen modules, copying the Second Brain scaffold, materialising memory, and
flipping `bootstrap/state.json` to `configured: true`).

Re-running `/setup` is allowed at any time to reconfigure.
