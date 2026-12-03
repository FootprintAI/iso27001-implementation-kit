#!/usr/bin/env bash
# After a rebuild, restore any slides/*.pdf whose *content* (text + rendered pages)
# is identical to the committed version, so byte-level noise (timestamps, IDs)
# doesn't produce a diff. New or genuinely changed PDFs are left alone.
set -euo pipefail
cd "$(dirname "$0")/.."

tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

# Content fingerprint: extracted text + 40-dpi render of every page.
fingerprint() {
  local pdf="$1" d; d="$(mktemp -d -p "$tmp")"
  pdftotext -layout "$pdf" - 2>/dev/null
  pdftoppm -r 40 -png "$pdf" "$d/p" 2>/dev/null
  cat "$d"/p*.png 2>/dev/null
  rm -rf "$d"
}

restored=0 changed=0
for f in slides/*.pdf; do
  if ! git cat-file -e "HEAD:$f" 2>/dev/null; then
    echo "new:       $f"; changed=$((changed + 1)); continue
  fi
  git show "HEAD:$f" > "$tmp/old.pdf"
  if [ "$(fingerprint "$tmp/old.pdf" | shasum | cut -d' ' -f1)" = \
       "$(fingerprint "$f"           | shasum | cut -d' ' -f1)" ]; then
    git checkout -q HEAD -- "$f"
    echo "unchanged: $f (restored committed bytes)"; restored=$((restored + 1))
  else
    echo "CHANGED:   $f"; changed=$((changed + 1))
  fi
done
echo "restored=$restored changed=$changed"
