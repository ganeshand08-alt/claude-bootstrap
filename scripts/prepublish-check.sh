#!/usr/bin/env bash
# scripts/prepublish-check.sh — privacy grep-guard. Exit 1 on any denylist hit.
#
# The personal denylist (your name, client/colleague names, project codenames)
# is NOT hardcoded here — that would publish those very names. Instead it is
# sourced from scripts/denylist.local, which is gitignored and never shipped.
# Copy scripts/denylist.example -> scripts/denylist.local and fill in your own
# tokens. Email/phone patterns below are generic and always run.
set -u
ROOT="${1:-.}"
SELFDIR="$(cd "$(dirname "$0")" && pwd)"
DENYLIST="${BOOTSTRAP_DENYLIST:-$SELFDIR/denylist.local}"
fail=0
report(){ printf 'LEAK %s\n' "$1"; fail=1; }

# Personal tokens come from the gitignored local denylist.
DL_NAMES_CI=''
DL_ACRONYMS_CS=''
if [ -f "$DENYLIST" ]; then
  # shellcheck disable=SC1090
  . "$DENYLIST"
else
  printf 'warning: no personal denylist at %s — scanning structural patterns only.\n' "$DENYLIST" >&2
  printf '         copy scripts/denylist.example -> scripts/denylist.local and fill it in.\n' >&2
fi

# files to scan: text files, excluding .git, this script, the denylist files,
# the test fixtures, and the local build/planning artifacts.
files=$(find "$ROOT" -type f \
  -not -path '*/.git/*' \
  -not -path '*/tests/*' \
  -not -path '*/docs/superpowers/specs/*' \
  -not -path '*/docs/superpowers/plans/*' \
  -not -name 'RESUME-*.md' \
  -not -name 'denylist.local' \
  -not -name 'denylist.example' \
  -not -name 'prepublish-check.sh' 2>/dev/null)

scan(){ # scan PATTERN FLAGS
  local pat="$1" flags="$2"
  while IFS= read -r f; do
    [ -z "$f" ] && continue
    grep -Iq . "$f" 2>/dev/null || continue   # skip binary
    local hits
    hits=$(grep -nE $flags -- "$pat" "$f" 2>/dev/null) || continue
    [ -n "$hits" ] && while IFS= read -r h; do report "$f: $h"; done <<<"$hits"
  done <<<"$files"
}

# names + soft codenames: case-insensitive, word-boundary
[ -n "$DL_NAMES_CI" ]    && scan "\\b(${DL_NAMES_CI})\\b" '-i'
# hard acronyms: case-SENSITIVE, word-boundary
[ -n "$DL_ACRONYMS_CS" ] && scan "\\b(${DL_ACRONYMS_CS})\\b" ''
# contact info (generic, always on)
scan '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' ''
scan '\+?[0-9][0-9 ().-]{7,}[0-9]' ''

if [ "$fail" -ne 0 ]; then
  printf '\nPREPUBLISH CHECK FAILED — personal data detected. Do not push.\n' >&2
  exit 1
fi
printf 'prepublish-check: clean.\n'
exit 0
