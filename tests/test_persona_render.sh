cd "$(dirname "$0")/.." || exit 1
. tests/lib/assert.sh
. scripts/lib/render.sh
TMP=$(mktemp -d)
printf 'I am {{ASSISTANT_NAME}}, I call you {{ADDRESS_TERM}}.\n' > "$TMP/t.md"
render_template "$TMP/t.md" "$TMP/o.md" ASSISTANT_NAME=Atlas ADDRESS_TERM=chief
assert_contains "name filled" "$(cat "$TMP/o.md")" "I am Atlas"
assert_contains "term filled" "$(cat "$TMP/o.md")" "call you chief"
# leftover placeholder must fail
printf 'hi {{MISSING}}\n' > "$TMP/t2.md"
assert_exit "leftover placeholder fails" 2 render_template "$TMP/t2.md" "$TMP/o2.md" ASSISTANT_NAME=x
rm -rf "$TMP"
t_summary
