#!/usr/bin/env bash
# Notele unei versiuni din CHANGELOG.md: secțiunea „## X.Y.Z”, fără titlu, până la următoarea „## ”.
# Folosire: bash tool/release_notes.sh 0.1.0 [CHANGELOG.md]
set -euo pipefail
export LC_ALL=C.UTF-8
v="${1#v}"; f="${2:-CHANGELOG.md}"
notes=$(awk -v v="$v" '
  /^## / { if (on) exit; if ($2 == v) { on = 1; next } }
  on { print }
' "$f" | sed -e '/./,$!d' | sed -e ':a' -e '/^\n*$/{$d;N;ba' -e '}')
if [ -z "$notes" ]; then echo "Lipsesc notele pentru $v în $f" >&2; exit 1; fi
printf '%s\n' "$notes"
