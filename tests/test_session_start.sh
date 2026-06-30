cd "$(dirname "$0")/.." || exit 1
. tests/lib/assert.sh
H=.claude/hooks/session-start.sh
TMP=$(mktemp -d)

printf '{ "configured": false }\n' > "$TMP/state.json"
out=$(BOOTSTRAP_STATE="$TMP/state.json" bash "$H")
assert_contains "banner when unconfigured" "$out" "/setup"

printf '{ "configured": true }\n' > "$TMP/state.json"
out=$(BOOTSTRAP_STATE="$TMP/state.json" bash "$H")
assert_eq "silent when configured" "$out" ""

rm -rf "$TMP"
t_summary
