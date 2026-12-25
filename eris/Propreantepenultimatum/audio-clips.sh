#!/usr/bin/env bash
# audio-clips.sh [OUT]: cut per-section clips (A, A1-A5, B, C) from the rendered WAV.
# Section times come from the MIDI (spencer.sh bars); C runs to the WAV's end.
# Run spencer.sh mp3 first (it renders the WAV). Overwrites with -y.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
out="${1:-/home/zach/Documents/Project Archive/Brass Charts/penultimatum/clips}"
wav="${XDG_CACHE_HOME:-$HOME/.cache}/eris-render/spencer.wav"
mkdir -p "$out"
declare -A t
while read -r name _ _ sec; do t[$name]=${sec%s}; done < <("$here/spencer.sh" bars)
end=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$wav")
specs=("A:0:${t[B]}" "A1:${t[a1]}:${t[a2]}" "A2:${t[a2]}:${t[a3]}" "A3:${t[a3]}:${t[a4]}"
       "A4:${t[a4]}:${t[a5]}" "A5:${t[a5]}:${t[B]}" "B:${t[B]}:${t[C]}" "C:${t[C]}:$end")
for spec in "${specs[@]}"; do
  IFS=: read -r n a b <<<"$spec"
  # a 0.1 s fade out: every section's last half bar has notes (a 0.6 s fade lost them, Dec 25)
  d=$(python3 -c "print($b-$a)"); st=$(python3 -c "print(max(0,$d-0.1))")
  ffmpeg -nostdin -v error -y -ss "$a" -t "$d" -i "$wav" \
    -af "afade=t=in:d=0.05,afade=t=out:st=$st:d=0.1" -b:a 160k "$out/Propreantepenultimatum-$n.mp3"
  echo "$n $(ffprobe -v error -show_entries format=duration -of csv=p=0 "$out/Propreantepenultimatum-$n.mp3")"
done
