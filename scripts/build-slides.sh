#!/usr/bin/env bash
# Render every Marp deck (Markdown with `marp: true` front matter) to slides/<name>.pdf
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p slides
count=0
while IFS= read -r f; do
  out="slides/$(basename "${f%.md}").pdf"
  echo "==> $f -> $out"
  npx --yes @marp-team/marp-cli@4 "$f" --pdf --allow-local-files -o "$out" </dev/null
  count=$((count + 1))
done < <(grep -rl --include='*.md' -m1 '^marp: true' . | grep -v node_modules | sort)
echo "Built $count decks"
