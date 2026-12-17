#!/usr/bin/env bash
# Româna se scrie cu ș/ț cu virgulă; ş/ţ cu sedilă sunt greșite (regula proprietarului).
set -u
export LC_ALL=C.UTF-8
bad=$(grep -rnP '[\x{015E}\x{015F}\x{0162}\x{0163}]' lib android assets test docs design README.md CHANGELOG.md \
  --include='*.dart' --include='*.kt' --include='*.kts' --include='*.xml' --include='*.md' --include='*.js' \
  --include='*.html' --include='*.css' --include='*.json' --include='*.arb' 2>/dev/null)
if [ -n "$bad" ]; then echo "Diacritice cu sedilă găsite:"; echo "$bad"; exit 1; fi
echo "Diacritice OK"
