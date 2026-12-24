#!/usr/bin/env bash
# bin/tests/parts-fit.sh -- the Spencer Trumpets and Percussion parts engrave on one page each, without errors or a compressed page.
set -euo pipefail
command -v lilypond >/dev/null || { echo "ci: lilypond is not installed here, skipped"; exit 0; }
root=$(cd "$(dirname "$0")/../.." && pwd)
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
cd "$root/eris/Propreantepenultimatum"
for p in Tpt Perc; do
  lilypond -I .. -o "$out/$p" "Propreantepenultimatum_Spencer_Parts-$p.ly" >"$out/$p.log" 2>&1 || { cat "$out/$p.log"; exit 1; }
  if grep -E 'error:|compressed' "$out/$p.log"; then echo "ci: $p part failed" >&2; exit 1; fi
  n=$(pdfinfo "$out/$p.pdf" | awk '/^Pages:/ {print $2}')
  [ "$n" = 1 ] || { echo "ci: $p part is $n pages, not 1" >&2; exit 1; }
done
echo "ci: ok"
