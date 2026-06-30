# tests/lib/assert.sh
set -u
_T_PASS=0; _T_FAIL=0
pass(){ _T_PASS=$((_T_PASS+1)); printf '  ok - %s\n' "$1"; }
fail(){ _T_FAIL=$((_T_FAIL+1)); printf '  NOT OK - %s\n' "$1"; }
assert_eq(){ [ "$2" = "$3" ] && pass "$1" || { fail "$1 (want [$3] got [$2])"; }; }
assert_contains(){ printf '%s' "$2" | grep -qF -- "$3" && pass "$1" || fail "$1 (missing [$3])"; }
# assert_exit NAME EXPECTED_CODE CMD...
assert_exit(){ local n="$1" want="$2"; shift 2; "$@" >/dev/null 2>&1; local got=$?; [ "$got" = "$want" ] && pass "$n" || fail "$n (want exit $want got $got)"; }
t_summary(){ printf '\n%d passed, %d failed\n' "$_T_PASS" "$_T_FAIL"; [ "$_T_FAIL" = 0 ]; }
