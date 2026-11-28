#!/usr/bin/env bash
# Drift check for keeping two (or more) Linux machines' local tooling in line,
# e.g. Claude Code rules and hooks, personal scripts, and git config.
#
# Writes a manifest of SHA-256 checksums (never file contents) for the tracked
# files into MANIFEST_DIR/<hostname>.txt, then compares it with the other
# machine's manifest. Put MANIFEST_DIR in a folder that syncs between the
# machines (Syncthing, a private git repo, ...) and run the script on each.
#
# Usage: drift-check.sh MANIFEST_DIR            write + compare
#        drift-check.sh MANIFEST_DIR --compare  compare only
set -euo pipefail

dir="${1:?usage: drift-check.sh MANIFEST_DIR [--compare]}"
mode="${2:-}"
host="$(hostname -s)"
mkdir -p "$dir"

# What to track (relative to $HOME). Globs are expanded. Backups, logs and
# caches are skipped. Edit to taste.
targets=(
  .claude/CLAUDE.md
  .claude/settings.json
  .claude/settings.local.json
  .claude/hooks
  .scripts
  .gitconfig
  .gitconfig-*
  .cursor/hooks.json
  .cursor/hooks
  .config/Code/User/settings.json
)

write_manifest() {
  local out="$dir/$host.txt"
  {
    echo "# host: $host"
    echo "# written: $(date '+%Y-%m-%d %H:%M %Z')"
    cd "$HOME"
    shopt -s nullglob
    for t in ${targets[@]}; do
      [ -e "$t" ] || continue
      find "$t" -type f ! -name '*.bak*' ! -name '*.log' ! -name '*.pyc' ! -path '*/__pycache__/*' -print0 \
        | sort -z | xargs -0 -r sha256sum
    done
  } > "$out"
  echo "Wrote $out ($(grep -vc '^#' "$out") files)"
}

compare() {
  local mine="$dir/$host.txt" other
  other="$(ls "$dir"/*.txt 2>/dev/null | grep -v "/$host.txt$" | head -1 || true)"
  if [ -z "$other" ]; then
    echo "No manifest from another machine yet. Run this script there too."
    return 0
  fi
  echo "Comparing $(basename "$mine" .txt) with $(basename "$other" .txt) ($(sed -n 's/^# written: //p' "$other")):"
  python3 -I - "$mine" "$other" <<'PY'
import sys
def load(p):
    d = {}
    for line in open(p):
        if line.startswith("#") or not line.strip():
            continue
        h, path = line.rstrip("\n").split("  ", 1)
        d[path] = h
    return d
a, b = load(sys.argv[1]), load(sys.argv[2])
na, nb = sys.argv[1].split("/")[-1][:-4], sys.argv[2].split("/")[-1][:-4]
diff = sorted(p for p in a.keys() & b.keys() if a[p] != b[p])
only_a, only_b = sorted(a.keys() - b.keys()), sorted(b.keys() - a.keys())
print(f"  same: {len(a.keys() & b.keys()) - len(diff)}   different: {len(diff)}   "
      f"only on {na}: {len(only_a)}   only on {nb}: {len(only_b)}")
for title, items in (("Different", diff), (f"Only on {na}", only_a), (f"Only on {nb}", only_b)):
    if items:
        print(f"\n{title}:")
        for p in items:
            print("  ~/" + p)
PY
}

[ "$mode" = "--compare" ] || write_manifest
compare
