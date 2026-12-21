#!/usr/bin/env bash
# eris/build.sh [TUNE] -- build TUNE's parts, or every tune's with no TUNE.
# A tune is eris/<Tune>/<Tune>_Parts.ly; its PDFs land beside it, one per
# \book (<Tune>_Parts-<suffix>.pdf). Exits nonzero on any LilyPond error.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

build() {  # build TUNE: compile eris/TUNE/TUNE_Parts.ly, zero errors
  local dir="$here/$1" src="$here/$1/$1_Parts.ly" log="$work/$1.log"
  [ -f "$src" ] || { echo "build.sh: no $src" >&2; exit 1; }
  if ! (cd "$dir" && lilypond -I "$here" -o "$dir/$1_Parts" "$src") >"$log" 2>&1 \
     || grep -q 'error:' "$log"; then
    grep -B1 -A3 'error' "$log" >&2 || tail -20 "$log" >&2
    echo "build.sh: $1 failed (log above)" >&2
    exit 1
  fi
  ls "$dir/$1_Parts"*.pdf
}

if [ $# -gt 0 ]; then
  build "${1%/}"
else
  n=0
  for src in "$here"/*/*_Parts.ly; do
    [ -e "$src" ] || { echo "build.sh: no tunes in $here" >&2; exit 1; }
    tune=$(basename "$(dirname "$src")")
    [ "$src" = "$here/$tune/${tune}_Parts.ly" ] || continue
    build "$tune"; n=$((n + 1))
  done
  echo "build.sh: $n tunes"
fi
