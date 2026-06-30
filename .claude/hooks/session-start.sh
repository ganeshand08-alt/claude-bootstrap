#!/usr/bin/env bash
# .claude/hooks/session-start.sh — print /setup banner while unconfigured.
set -u
STATE="${BOOTSTRAP_STATE:-bootstrap/state.json}"
[ -f "$STATE" ] || exit 0
if grep -q '"configured"[[:space:]]*:[[:space:]]*true' "$STATE"; then
  exit 0
fi
printf 'Claude Bootstrap — type /setup to configure your assistant.\n'
exit 0
