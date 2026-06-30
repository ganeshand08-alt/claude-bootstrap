# scripts/lib/render.sh — template render with a placeholder guard.
render_template(){ # SRC DEST KEY=VAL ...
  local src="$1" dest="$2"; shift 2
  cp "$src" "$dest"
  local pair k v
  for pair in "$@"; do
    k="${pair%%=*}"; v="${pair#*=}"
    python3 - "$dest" "$k" "$v" <<'PY'
import sys
p,k,v=sys.argv[1],sys.argv[2],sys.argv[3]
s=open(p).read().replace("{{%s}}"%k, v)
open(p,"w").write(s)
PY
  done
  if grep -qE '\{\{[A-Z_]+\}\}' "$dest"; then
    echo "render_template: unsubstituted placeholder in $dest" >&2
    return 2
  fi
  return 0
}
