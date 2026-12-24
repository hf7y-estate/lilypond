#!/usr/bin/env bash
# cut per-section clips from the rendered WAV (overwrites with -y)
set -euo pipefail
out="/home/zach/Documents/Project Archive/Brass Charts/penultimatum/clips"
wav="$HOME/.cache/eris-render/spencer.wav"
for spec in A:0:90 A1:0:18 A2:18:36 A3:36:54 A4:54:72 A5:72:90 B:90:107.4 C:107.4:126.6; do
  IFS=: read -r n a b <<<"$spec"
  d=$(python3 -c "print($b-$a)"); st=$(python3 -c "print($d-0.6)")
  ffmpeg -nostdin -v error -y -ss "$a" -t "$d" -i "$wav" \
    -af "afade=t=in:d=0.05,afade=t=out:st=$st:d=0.6" -b:a 160k "$out/Propreantepenultimatum-$n.mp3"
  echo "$n $(ffprobe -v error -show_entries format=duration -of csv=p=0 "$out/Propreantepenultimatum-$n.mp3")"
done
