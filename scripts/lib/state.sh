# scripts/lib/state.sh — state.json read/write helpers (pure bash + python3, no jq).
state_is_configured(){ # FILE -> exit 0 if configured:true
  grep -q '"configured"[[:space:]]*:[[:space:]]*true' "$1"
}
state_set_configured(){ # FILE -> set configured:true
  python3 - "$1" <<'PY'
import json,sys
p=sys.argv[1]
d=json.load(open(p)); d["configured"]=True
json.dump(d,open(p,"w"),indent=2); open(p,"a").write("\n")
PY
}
