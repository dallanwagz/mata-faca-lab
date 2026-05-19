#!/usr/bin/env bash
# Scaffold a new writeup under writeups/<slug>/ and mirror into docs/.
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: $0 <slug>" >&2
  exit 2
fi

slug="$1"
root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/writeups/$slug"
dst="$root/docs/writeups/$slug.md"

if [ -e "$src" ]; then
  echo "writeups/$slug already exists" >&2
  exit 1
fi

mkdir -p "$src"
cat > "$src/README.md" <<EOF
# $slug

One-line summary.

## Threat or capability

## Setup

\`\`\`sh
make bootstrap
\`\`\`

## Demonstration

## Generalization

## Limit & honesty

## Defensive counterpart
EOF

ln -sf "../../writeups/$slug/README.md" "$dst"
echo "created $src/README.md"
echo "linked  $dst"
echo ""
echo "Add to mkdocs.yml nav under Writeups:"
echo "      - \"$slug\": writeups/$slug.md"
