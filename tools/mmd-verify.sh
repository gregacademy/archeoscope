#!/usr/bin/env bash
# Verifies every mermaid diagram in a markdown file using the installed mmdc binary.
# Workspace-local; no /tmp dependency. Work artifacts land next to this script, not in /tmp.
#
# Usage:  tools/mmd-verify.sh <file.md> [label]
# Example: tools/mmd-verify.sh reverse-engineering-guideline.md
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/mmd-verify/puppeteer-config.json"
WORK="$SCRIPT_DIR/mmd-verify/work"

MD="${1:?usage: mmd-verify.sh <file.md> [label]}"
LABEL="${2:-$(basename "$MD" .md)}"

command -v mmdc >/dev/null 2>&1 || { echo "ERROR: mmdc not found. Install with: npm i -g @mermaid-js/mermaid-cli"; exit 2; }
[ -f "$CONFIG" ] || { echo "ERROR: missing $CONFIG"; exit 2; }
[ -f "$MD" ] || { echo "ERROR: file not found: $MD"; exit 2; }

rm -rf "$WORK"
mkdir -p "$WORK"

if ! python3 - "$MD" "$WORK" "$LABEL" <<'PY'
import re, sys, pathlib
md, work, label = sys.argv[1], pathlib.Path(sys.argv[2]), sys.argv[3]
src = pathlib.Path(md).read_text()
blocks = re.findall(r'```mermaid\n(.*?)```', src, re.S)
print(f"{label}: {len(blocks)} mermaid block(s)")
for i, b in enumerate(blocks, 1):
    (work / f"{label}{i:02d}.mmd").write_text(b.strip() + "\n")
PY
then
  echo "ERROR: mermaid extraction failed for $MD"
  exit 2
fi

fail=0
n=0
for f in "$WORK"/"${LABEL}"*.mmd; do
  [ -e "$f" ] || continue
  n=$((n+1))
  if mmdc -p "$CONFIG" -i "$f" -o "${f%.mmd}.svg" >/dev/null 2>"$WORK/err.log"; then
    echo "  OK   $(basename "$f")"
  else
    echo "  FAIL $(basename "$f")"
    grep -iE 'error|Parse' "$WORK/err.log" | head -3
    fail=$((fail+1))
  fi
done
if [ "$fail" -eq 0 ]; then
  echo "$LABEL: $n/$n compiled"
else
  echo "$LABEL: $((n-fail))/$n compiled ($fail failed)"
fi
exit $((fail > 0))
