# Claude Bootstrap

A clone-and-go starter that bootstraps a powerful, personalised Claude Code setup through a one-time
first-run interview. Clone it, open Claude Code, type `/setup`, and you get a named assistant
persona, a full specialist agent team, the superpowers development methodology, a Second Brain
knowledge vault with ingest, file-based memory, and session handoffs — configured to fit you.

## Quickstart

1. **Clone** this repo and `cd` into it.
2. **Open Claude Code** in the folder and log in.
3. A session-start banner prompts you to configure. Type:
   ```
   /setup
   ```
4. Answer the short interview (one question at a time): pick a persona archetype, name your
   assistant, choose how it addresses you, confirm the behavioural spine, opt into modules, point it
   at your project, and seed memory.
5. Done. The banner disappears and your assistant boots personalised on every future session.
   Re-run `/setup` any time to reconfigure.

## What you get

- **Named persona** — a JARVIS-style partner, a terse senior engineer, a warm coach, or a custom
  blend. The behavioural spine (confidence tags, push-back, no sycophancy, orchestrate-don't-implement)
  is fixed across all of them.
- **10-agent team** — architect, frontend, backend, devops, security, QA, visual critic, data
  analysis, comms & docs, and knowledge ingest. Project-agnostic; each reads your project's
  `CLAUDE.md` at dispatch.
- **Superpowers methodology** — Brainstorming → Writing Plans → Executing Plans → Systematic
  Debugging (installed as a module).
- **Second Brain** — an empty Obsidian-style vault plus `/capture` and `/ingest` to fill it.
- **File-based memory** — durable facts stored outside the repo under `~/.claude`.
- **Session handoffs** — say "wrap up" to write a RESUME doc; `/resume` restores context next time.

## Commands

| Command | Does |
|---|---|
| `/setup` | First-run interview (and reconfigure) |
| `/capture` | Quick-note to the inbox |
| `/ingest` | Clean a URL/file/note into the vault |
| `/resume` | Restore context from the latest handoff |
| `/brief` | Optional persona-driven daily brief |

## Privacy

This repo ships **zero personal data** — only templates, empty scaffolds, and generic config. A
privacy grep-guard (`scripts/prepublish-check.sh`) scans the tree against a denylist and fails on any
match. There is **no phone-home, no telemetry, and no link back to the author**. Module installers
pull skills/plugins from their upstream sources rather than redistributing them.

The denylist itself is **not** baked into the published guard (that would leak the very names it
guards). Copy the template and fill in your own tokens — your copy is gitignored and never published:
```bash
cp scripts/denylist.example scripts/denylist.local   # then edit denylist.local
```
Email and phone patterns are built in and always run. Run the guard before publishing any change:
```bash
bash scripts/prepublish-check.sh
```

## OS support

WSL, macOS, and Linux. All scripts are POSIX-bash. Windows users run inside WSL. Native
(non-WSL) Windows is not supported.

## Tests

```bash
for t in tests/test_*.sh; do echo "== $t"; bash "$t"; done
```

## Publishing this repo

The build produces the file tree only. Initialise git and upload from your own machine:
```bash
git init && git add -A && git commit -m "initial commit" && git push
```
Before the first push, run `bash scripts/prepublish-check.sh` and confirm it reports clean. Set your
name in `LICENSE` (replace `<YOUR NAME>`).

## License

MIT — see [LICENSE](LICENSE).
