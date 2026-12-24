#!/usr/bin/env bash
# bin/tests/repeat-bars.sh -- build repeat-bars-example.ly and check the bar lines
# it actually prints (every one but "|", per score in build order, with that
# score's barsClobberRepeats), and that it builds with no warnings
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
lilypond=$(command -v lilypond || true)
if [ -z "$lilypond" ]; then  # no LilyPond here: LilyPond's own 2.24.1 Linux build, kept in the cache
  cache="${XDG_CACHE_HOME:-$HOME/.cache}/lilypond-2.24.1"
  if [ ! -x "$cache/lilypond-2.24.1/bin/lilypond" ]; then
    mkdir -p "$cache"
    curl -sSfL https://gitlab.com/lilypond/lilypond/-/releases/v2.24.1/downloads/lilypond-2.24.1-linux-x86_64.tar.gz \
      | tar -xz -C "$cache"
  fi
  lilypond="$cache/lilypond-2.24.1/bin/lilypond"
fi
cat >"$tmp/dump.ily" <<'LY'
\layout { \context { \Score \consists #(lambda (context)
  (make-engraver (acknowledgers ((bar-line-interface engraver grob source)
    (let ((glyph (ly:grob-property grob 'glyph)))
      (if (not (equal? glyph "|"))
          (ly:message "bar ~a ~a ~a" (ly:context-property context 'barsClobberRepeats)
                      (ly:moment-main (ly:context-current-moment context)) glyph))))))) } }
LY
(cd "$tmp" && "$lilypond" -I "$root" -dinclude-settings="$tmp/dump.ily" -dno-print-pages \
  "$root/repeat-bars-example.ly") >"$tmp/log" 2>&1 || { cat "$tmp/log"; exit 1; }
if grep -E 'warning|error' "$tmp/log"; then echo "repeat-bars: the example warns"; exit 1; fi
# the markup scores of each pair are built right (##t) first, then left (##f)
cat >"$tmp/want" <<'TXT'
bar #t 2 ||
bar #f 2 :|.
bar #t 1 .|:
bar #t 3 |.
bar #f 1 .|:
bar #f 3 :|.
bar #t 2 ||
bar #t 4 :|.
bar #f 2 :..:
bar #f 4 :|.
bar #t 2 ||
bar #t 3 |.
bar #f 2 :|.
bar #f 3 |.
bar #t 2 ||
bar #t 2 ||
bar #f 2 :|.
bar #f 2 :|.
bar #t 2 !
bar #f 2 :|.
bar #t 4 ||
bar #f 4 ||
TXT
grep '^bar ' "$tmp/log" >"$tmp/got" || true
if ! diff -u "$tmp/want" "$tmp/got"; then echo "repeat-bars: wrong bar lines (- want, + got)"; exit 1; fi
echo "repeat-bars: ok"
