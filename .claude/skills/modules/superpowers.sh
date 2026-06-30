#!/usr/bin/env bash
# modules/superpowers.sh — install the superpowers development-methodology plugin.
# Upstream: obra/superpowers (https://github.com/obra/superpowers)
# Idempotent: if it's already present, do nothing. Plugins install via Claude Code's
# /plugin command (a slash command, not a shell command), so if it's missing this script
# prints the exact manual steps and exits non-zero for onboarding to surface.
set -u

# Verified upstream:
#   Official marketplace one-liner — no marketplace registration needed:
PLUGIN_ID="superpowers@claude-plugins-official"
#   Author's own marketplace (fallback if the official id ever lags upstream):
MARKETPLACE_REPO="obra/superpowers-marketplace"
PLUGIN_ID_ALT="superpowers@superpowers-marketplace"

# Detect an existing install across the common locations.
if { [ -d "$HOME/.claude/plugins" ] && find "$HOME/.claude/plugins" -maxdepth 3 -iname '*superpowers*' 2>/dev/null | grep -q .; } \
   || grep -Rqi 'superpowers' "$HOME/.claude/settings.json" 2>/dev/null; then
  echo "superpowers: already installed — skipping."
  exit 0
fi

cat <<EOF
superpowers is not installed.

It ships as a Claude Code plugin (upstream: https://github.com/obra/superpowers).
Install it from inside Claude Code (not the shell):

    /plugin install ${PLUGIN_ID}

If that id isn't found, add the author's marketplace first, then install:

    /plugin marketplace add ${MARKETPLACE_REPO}
    /plugin install ${PLUGIN_ID_ALT}

Re-run /setup or this installer afterwards to confirm.
EOF
exit 1
