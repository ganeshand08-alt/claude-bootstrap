cd "$(dirname "$0")/.." || exit 1
. tests/lib/assert.sh
. scripts/lib/state.sh
TMP=$(mktemp -d); S="$TMP/state.json"
printf '{ "configured": false }\n' > "$S"
assert_exit "false reads not-configured" 1 state_is_configured "$S"
state_set_configured "$S"
assert_exit "after set reads configured" 0 state_is_configured "$S"
assert_contains "json updated" "$(cat "$S")" "true"
rm -rf "$TMP"
t_summary
