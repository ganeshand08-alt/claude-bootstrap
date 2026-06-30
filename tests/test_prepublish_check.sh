cd "$(dirname "$0")/.." || exit 1
. tests/lib/assert.sh
SCRIPT=scripts/prepublish-check.sh
TMP=$(mktemp -d)
mk(){ mkdir -p "$TMP/$(dirname "$1")"; printf '%s\n' "$2" > "$TMP/$1"; }

# Denylist fixture uses SYNTHETIC tokens only — this test file is published, so
# it must not contain anyone's real names. The tokens are chosen to exercise the
# same logic real ones do: CAT/DOG hide inside common words (caTegory, enDOGenous)
# so they prove the case-sensitive whole-word rule; zarvon/blint prove the
# case-insensitive name rule. Fixture lives OUTSIDE the scanned tree.
DL=$(mktemp)
printf "DL_NAMES_CI='zarvon|blint'\nDL_ACRONYMS_CS='CAT|DOG'\n" > "$DL"
export BOOTSTRAP_DENYLIST="$DL"
trap 'rm -f "$DL"; rm -rf "$TMP"' EXIT

# clean tree passes
mk "README.md" "A generic clone-and-go starter for Claude Code."
assert_exit "clean tree exits 0" 0 bash "$SCRIPT" "$TMP"

# acronym substrings must NOT trip (case-sensitive word-boundary):
# 'cat' inside category/education, 'dog' inside endogenous/dogma — all lowercase.
mk "ok.md" "A category decision from education; endogenous dogma, custom, trust."
assert_exit "acronym substrings pass" 0 bash "$SCRIPT" "$TMP"

# literal acronym as a whole uppercase word must trip
mk "bad1.md" "The CAT programme rollout."
assert_exit "literal acronym fails" 1 bash "$SCRIPT" "$TMP"
rm "$TMP/bad1.md"

# names case-insensitive
mk "bad2.md" "owner: zarvon"
assert_exit "name fails (case-insensitive)" 1 bash "$SCRIPT" "$TMP"
rm "$TMP/bad2.md"

# email regex
mk "bad3.md" "contact a.b@example.com"
assert_exit "email fails" 1 bash "$SCRIPT" "$TMP"
rm "$TMP/bad3.md"

# soft codename case-insensitive
mk "bad4.md" "the Blint account"
assert_exit "codename fails (case-insensitive)" 1 bash "$SCRIPT" "$TMP"
rm "$TMP/bad4.md"

t_summary
