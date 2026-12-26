#!/usr/bin/env bash
# eris/Propreantepenultimatum/spencer.sh -- build and hear Spencer's score, offline.
#
#   ./spencer.sh build          engrave: Propreantepenultimatum_Spencer.pdf, .midi (about 6 s)
#   ./spencer.sh full           the long score too: -full.pdf (about 12 s)
#   ./spencer.sh play [FROM]    build, render the MIDI to audio, play it in VLC
#   ./spencer.sh watch [FROM]   rebuild and replay every time the .ly is saved (Ctrl-C stops)
#   ./spencer.sh mp3            build, then write Propreantepenultimatum_Spencer.mp3
#   ./spencer.sh part X [X..]   engrave only those parts (Ww Fl Cl ASx Tpt Tpt1 Tpt2 Tbn Tuba Perc, or score),
#                               in parallel, into the book cache; prints each PDF path (about 3 s)
#   ./spencer.sh bars           list the sections with their bars and start times
#   ./spencer.sh book           short score + every part in one PDF (book_order): Propreantepenultimatum_Spencer_Book.pdf
#                               (only the files changed since the last book, in parallel, stitched with pdfunite);
#                               no audio, no Drive (that is archive)
#   ./spencer.sh archive        refresh the Project Archive copy: short score, audio-links PDF, mp3, clips
#                               (re-renders the audio only when the MIDI changed), then upload the
#                               audio over the Drive files Spencer's links point to
#
# FROM: a section (a1-a5 = the first A's passes; B, C),
# a full-score bar number (b120), or seconds (95). Default: the start.
# Audio goes to the default output (the Bluetooth headset when it is connected).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
src="$here/Propreantepenultimatum_Spencer.ly"
midi="$here/Propreantepenultimatum_Spencer.midi"
sf2=/usr/share/sounds/sf2/FluidR3_GM.sf2
cache="${XDG_CACHE_HOME:-$HOME/.cache}/eris-render"
wav="$cache/spencer.wav"
mkdir -p "$cache"
parts=(Ww Fl Cl ASx Tpt Tpt1 Tpt2 Tbn Tuba Perc)
# the book after the short score: the parts in order of appearance in A (drums
# A1, trombone A2, winds A3, trumpet 2 A4, trumpet 1 and tuba A5), then the
# winds' single-player parts (Ww 1-3) and the trumpets' section part
book_order=(Perc Tbn Ww Tpt2 Tpt1 Tuba ASx Cl Fl Tpt)

build() {  # SPENCER_BOOK=- : the short score and MIDI only; "" : every book
  local log="$cache/lilypond.log"
  if ! (cd "$here" && SPENCER_BOOK="${SPENCER_BOOK--}" lilypond -I .. "$src") >"$log" 2>&1 || grep -q 'error:' "$log"; then
    grep -E -A3 'error' "$log" >&2 || tail -20 "$log" >&2
    echo "spencer.sh: LilyPond failed (full log: $log)" >&2
    return 1
  fi
  grep -E 'warning: (barcheck|unterminated|unmapped)|spencerDrums' "$log" >&2 || true
  echo "built: $(basename "$src" .ly) (.pdf, .midi${SPENCER_BOOK+, -full.pdf})"
}

render() {  # MIDI -> WAV with FluidSynth and the General MIDI sound font
  fluidsynth -ni -g 0.8 -r 44100 -F "$wav" "$sf2" "$midi" >/dev/null 2>&1
}

# start time in seconds for FROM, read off the MIDI's tempo and time signatures
seconds() {
  python3 - "$midi" "${1:-0}" <<'EOF'
import sys, struct
path, want = sys.argv[1], sys.argv[2]
d = open(path, 'rb').read()
tpq = struct.unpack('>H', d[12:14])[0]
# track 0 holds the tempo and the time signatures
i = 14; assert d[i:i+4] == b'MTrk'; n = struct.unpack('>I', d[i+4:i+8])[0]; t = d[i+8:i+8+n]
p = 0; tick = 0; ev = []; run = 0
def vlq():
    global p
    v = 0
    while True:
        b = t[p]; p += 1; v = (v << 7) | (b & 127)
        if b < 128: return v
while p < len(t):
    tick += vlq(); b = t[p]
    if b == 0xFF:
        typ = t[p+1]; p += 2; ln = vlq(); data = t[p:p+ln]; p += ln
        if typ == 0x51: ev.append((tick, 'tempo', int.from_bytes(data, 'big')))
        if typ == 0x58: ev.append((tick, 'ts', data[0] * 4 * tpq // (2 ** data[1])))
    elif b in (0xF0, 0xF7): p += 1; p += vlq()
    else:
        if b & 0x80: run = b; p += 1
        p += 1 if (run & 0xF0) in (0xC0, 0xD0) else 2
def sec(tk):  # ticks -> seconds
    s = 0; last = 0; us = 500000
    for tt, k, v in ev:
        if k != 'tempo' or tt > tk: continue
        s += (tt - last) * us / tpq / 1e6; last = tt; us = v
    return s + (tk - last) * us / tpq / 1e6
def bar_tick(bar):  # full-score bar number -> tick
    tss = sorted((tt, v) for tt, k, v in ev if k == 'ts')
    tk, n, j, length = 0, 1, 0, tss[0][1]
    while n < bar:
        while j < len(tss) and tss[j][0] <= tk: length = tss[j][1]; j += 1
        tk += length; n += 1
    return tk
# sections: full-score bar where each starts (form A B C; A 75 bars, 15 a pass; B 15, C 16)
sections = {'a1': 1, 'a2': 16, 'a3': 31, 'a4': 46, 'a5': 61, 'A': 1,
            'B': 76, 'C': 91}
if want == 'list':
    for k, b in sections.items(): print(f"{k:6} bar {b:3}  {sec(bar_tick(b)):6.1f}s")
elif want.lower() in sections and want[:1] in 'aA' and want[1:].isdigit(): print(f"{sec(bar_tick(sections[want.lower()])):.2f}")
elif want in sections: print(f"{sec(bar_tick(sections[want])):.2f}")
elif want[:1] in 'bB' and want[1:].isdigit(): print(f"{sec(bar_tick(int(want[1:]))):.2f}")
else: print(float(want))
EOF
}

play() {
  local start; start=$(seconds "${1:-0}")
  echo "playing from ${start}s (Ctrl-C stops)"
  # --playlist-autostart: this machine's vlcrc turns autostart off
  cvlc --playlist-autostart --play-and-exit --start-time="$start" "$wav" </dev/null >/dev/null 2>&1
}

archive_dir="/home/zach/Documents/Project Archive/Brass Charts/penultimatum"
venv="$cache/venv"
archive() {  # the copy in Project Archive: re-render the audio only when the MIDI changed
  build >/dev/null || return 1
  local mp3="$here/Propreantepenultimatum_Spencer.mp3"
  if [ ! -f "$mp3" ] || [ ! -f "$wav" ] || ! cmp -s "$midi" "$cache/archived.midi"; then
    render && lame --quiet -V2 "$wav" "$mp3" && bash "$here/audio-clips.sh" "$archive_dir/clips" >/dev/null || return 1
    cp "$midi" "$cache/archived.midi"
  fi
  [ -x "$venv/bin/python" ] || { python3 -m venv "$venv" && "$venv/bin/pip" -q install pypdf reportlab; } || return 1
  "$venv/bin/python" "$here/audio-links.py" "$here/Propreantepenultimatum_Spencer.pdf" \
    "$archive_dir/Propreantepenultimatum_Spencer_audio-links.pdf" "$archive_dir/clips" "$mp3" >/dev/null || return 1
  cp "$here/Propreantepenultimatum_Spencer.pdf" "$mp3" "$archive_dir/"
  echo "archive: $archive_dir"
  drive_sync || echo "spencer.sh: Drive upload failed (the archive is written)" >&2
}

# the Drive copies Spencer's audio-links PDF points to (audio-links.py's ids):
# upload over them whenever the archive's audio differs. Same names, so rclone
# replaces each file's content in place and the ids (the links) stay.
drive_dir="dangerpine:Propreantepenultimatum audio"
drive_sync() {
  command -v rclone >/dev/null || { echo "spencer.sh: no rclone, Drive not updated" >&2; return 1; }
  rclone copy "$archive_dir/clips" "$drive_dir" --include 'Propreantepenultimatum-*.mp3' -q 2>&1 | grep -v client_id >&2 || true
  rclone copyto "$archive_dir/Propreantepenultimatum_Spencer.mp3" "$drive_dir/Propreantepenultimatum_Spencer.mp3" -q 2>&1 | grep -v client_id >&2 || true
  rclone check "$archive_dir/clips" "$drive_dir" --one-way --include 'Propreantepenultimatum-*.mp3' -q 2>/dev/null &&
    rclone check "$archive_dir" "$drive_dir" --one-way --include 'Propreantepenultimatum_Spencer.mp3' -q 2>/dev/null &&
    echo "drive: $drive_dir"
}

case "${1:-play}" in
  build) build ;;
  full) SPENCER_BOOK= build ;;
  bars) [ -f "$midi" ] || build; seconds list ;;
  part)  # the named parts (or score) only, in parallel, into the book cache
    shift; out="$cache/book"; mkdir -p "$out"; pids=(); names=()
    for p in "$@"; do
      if [ "$p" = score ]; then (cd "$here" && SPENCER_BOOK=- lilypond -I .. -o "$out/score" "$src") >"$out/score.log" 2>&1 &
      else (cd "$here" && lilypond -I .. -o "$out/parts-$p" "$here/Propreantepenultimatum_Spencer_Parts-$p.ly") >"$out/$p.log" 2>&1 & fi
      pids+=($!); names+=("$p")
    done
    fail=0
    for i in "${!pids[@]}"; do
      n=${names[$i]}; pdf="$out/parts-$n.pdf"; [ "$n" = score ] && pdf="$out/score.pdf"
      if ! wait "${pids[$i]}" || grep -q 'error:' "$out/$n.log"; then
        grep -E -A3 'error' "$out/$n.log" >&2 || tail -20 "$out/$n.log" >&2; echo "spencer.sh: $n failed" >&2; fail=1
      else
        grep -E 'warning: (barcheck|compress)' "$out/$n.log" | sed "s/^/$n: /" >&2 || true
        echo "$pdf ($(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}') p)"
      fi
    done
    exit $fail ;;
  book)
    # one LilyPond per file, all at once, and only for the files whose sources
    # changed since their last PDF; pdfunite stitches the score and the parts
    out="$cache/book"; mkdir -p "$out"
    music=("$here/Propreantepenultimatum_Spencer-music.ily" "$here/../Global.ly")
    stale() {  # stale PDF SOURCE...: the PDF is missing or older than a source
      local pdf=$1; shift; [ -f "$pdf" ] || return 0
      local f; for f in "$@"; do [ "$f" -nt "$pdf" ] && return 0; done; return 1
    }
    pids=(); names=(); pdf_of=()
    if stale "$out/score.pdf" "$src" "$here/Propreantepenultimatum_Spencer-score.ily" "${music[@]}"; then
      (cd "$here" && SPENCER_BOOK=- lilypond -I .. -o "$out/score" "$src") >"$out/score.log" 2>&1 &
      pids+=($!); names+=(score); pdf_of+=("$out/score.pdf")
    fi
    for p in "${parts[@]}"; do
      f="$here/Propreantepenultimatum_Spencer_Parts-$p.ly"
      if stale "$out/parts-$p.pdf" "$f" "$here/Propreantepenultimatum_Spencer_Parts.ily" "$here/../../repeat-bars.ily" "$here"/Propreantepenultimatum_Spencer_Winds*.ily "$here"/Propreantepenultimatum_Spencer_Trumpets*.ily "${music[@]}"; then
        (cd "$here" && lilypond -I .. -o "$out/parts-$p" "$f") >"$out/$p.log" 2>&1 &
        pids+=($!); names+=("$p"); pdf_of+=("$out/parts-$p.pdf")
      fi
    done
    fail=0
    for i in "${!pids[@]}"; do
      if ! wait "${pids[$i]}" || grep -q 'error:' "$out/${names[$i]}.log"; then
        grep -E -A3 'error' "$out/${names[$i]}.log" >&2 || tail -20 "$out/${names[$i]}.log" >&2
        echo "spencer.sh: ${names[$i]} failed (log: $out/${names[$i]}.log)" >&2; fail=1
        mv -f "${pdf_of[$i]}" "${pdf_of[$i]}.failed" 2>/dev/null || true  # so the next book retries it
      fi
    done
    [ "$fail" = 0 ] || exit 1
    pdfs=("$out/score.pdf"); for p in "${book_order[@]}"; do pdfs+=("$out/parts-$p.pdf"); done
    pdfunite "${pdfs[@]}" "$here/Propreantepenultimatum_Spencer_Book.pdf.tmp"
    mv "$here/Propreantepenultimatum_Spencer_Book.pdf.tmp" "$here/Propreantepenultimatum_Spencer_Book.pdf"
    echo "wrote Propreantepenultimatum_Spencer_Book.pdf (rebuilt: ${names[*]:-nothing}; $(pdfinfo "$here/Propreantepenultimatum_Spencer_Book.pdf" | awk '/^Pages:/ {print $2}') pages)"
    for p in score "${parts[@]}"; do  # every page of the book is one page; a squeezed one is not
      f="$out/parts-$p.pdf"; [ "$p" = score ] && f="$out/score.pdf"
      n=$(pdfinfo "$f" | awk '/^Pages:/ {print $2}'); [ "$n" = 1 ] || echo "spencer.sh: $p is $n pages" >&2
      [ "$p" != score ] && grep -q compressed "$out/$p.log" 2>/dev/null && echo "spencer.sh: $p compressed" >&2
    done; true ;;
  archive) archive ;;
  mp3) build && render && lame --quiet -V2 "$wav" "$here/Propreantepenultimatum_Spencer.mp3" && echo "wrote Propreantepenultimatum_Spencer.mp3" ;;
  play) build && render && play "${2:-0}" ;;
  watch)
    from="${2:-0}"; vlc_pid=
    stop_vlc() { [ -n "$vlc_pid" ] && { pkill -P "$vlc_pid" 2>/dev/null; kill "$vlc_pid" 2>/dev/null; }; vlc_pid=; }
    trap 'stop_vlc; exit 0' INT TERM
    last=
    while true; do
      now=$(stat -c %Y "$src" "$here/Propreantepenultimatum_Spencer-music.ily" "$here/Propreantepenultimatum_Spencer-score.ily" | sort -n | tail -1)
      if [ "$now" != "$last" ]; then
        last=$now
        stop_vlc
        if build && render; then play "$from" & vlc_pid=$!; fi
      fi
      sleep 1
    done ;;
  *) sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
