# Propreantepenultimatum (Spencer)

**Start here.** Branch `spencer-audit-fixes` (pushed; `git log -1`). Open ends: `OPEN.md` (audited 2026-12-25), fed to Zach one at a time, multiple choice. Spencer's Dec 25 diff, the Forte and playability reports and both of Spencer's XMLs are in `archive/eris-propreantepenultimatum-2026/` (repo root). Tag `trial/tail-first`: the rejected tail-first A.

## The loop (fast, guaranteed)

1. Zach gives a note in concert pitch; match the line's current register; ask only when an octave or rhythm doesn't add up.
2. Edit `-music.ily` (most music) or the part file.
3. `./spencer.sh part Tbn Tuba` (the touched parts, `score` for the short score): ~3 s, parallel, prints each PDF and its page count, and any barcheck or compressed warning. Crop with `pdftoppm -r 80 -png` and look.
4. `./spencer.sh book`: rebuilds only the stale PDFs (cold ~8 s), says if any page is over one page or compressed. Zach reads `_Book.pdf` in evince.
5. When the MIDI changed: `./spencer.sh full` (long score, ~7 s) and `./spencer.sh archive` (mp3, clips, Drive: Spencer's links; ~10 s).
6. Commit with `git commit -F msgfile`, push. Commit and push each need repeating once (the classifier).

There are no tests: the page and warning checks are in `part` and `book`.

## Files

| File | What it holds |
|---|---|
| `Propreantepenultimatum_Spencer-music.ily` | All the music, the form, the pass table, the MIDI score. |
| `Propreantepenultimatum_Spencer-score.ily` | The short score's print layout. |
| `Propreantepenultimatum_Spencer.ly` | The one-page short score, the MIDI, and the long score. |
| `Propreantepenultimatum_Spencer_Parts.ily` | What the parts share: paper, layout, helpers. |
| `Propreantepenultimatum_Spencer_Parts-<part>.ly` | One file per part, in book order: Ww (concert chords), Fl, Cl, ASx, Tpt (both trumpets), Tpt1, Tpt2, Tbn, Tuba, Perc. Edit one part, only that PDF rebuilds. |
| `Propreantepenultimatum_Spencer_Winds.ily` | What the winds and trumpet pages share: the cue scores, `ww-instruments`, `ww-ranges` and the range colouring, `\cueTromboneSolo` (A2 with the winds' solo). |
| `Propreantepenultimatum_Spencer_Winds-part.ily`, `_Trumpets-part.ily` | The one-player page layouts (Fl/Cl/ASx; Tpt1/Tpt2). |
| `audio-clips.sh`, `audio-links.py` | The clips (times from the MIDI) and the short score with play buttons linking to the clips in Drive (positions and durations read off the score and clips). **The Drive links don't play on click (Zach, Dec 25): OPEN 15, to move to maitre's play-on-demand links.** |
| `archive/eris-propreantepenultimatum-2025/` (repo root) | The earlier arrangement and the C glissando sketch (issue #40). |

## Commands

| Command | Does |
|---|---|
| `./spencer.sh part X [X..]` | Only those parts (or `score`), in parallel, into `~/.cache/eris-render/book/`. |
| `./spencer.sh book` | Short score plus every part, in `_Book.pdf`; rebuilds only the PDFs whose sources changed. No audio. |
| `./spencer.sh build` | Short score and MIDI. |
| `./spencer.sh full` | Adds the long score. |
| `./spencer.sh play [FROM]` | Build, then play. |
| `./spencer.sh watch [FROM]` | Rebuild and replay on every save. |
| `./spencer.sh mp3` | The audio file. |
| `./spencer.sh bars` | Each section's bars and start time. |
| `./spencer.sh archive` | The copy in `Project Archive/Brass Charts/penultimatum`: short score, audio-links PDF, mp3, clips. Re-renders the audio only when the MIDI changed. |

## Where things are

- **Form:** `spencerForm` (A B C).
- **Winds 2 and 3 in A (Dec 24):** Ww 2 r8 c c | r8 e f | r8 fis d16 c; the flute r8 g g | r8 gis a | r8 a b16 cis (g', in the staff). Bars 10-13 (`windsTail`): Zach's line r8 d e | r8 e fis | r8 fis a16 gis~ | gis4. in octaves (Ww 1 d', flute d''), Ww 2 Spencer's descending trumpet 1 line from his bars 7-8 (bes a g | a g f | g bes b | c, concert). Each tail note names its player (`\wa \wb \wc` = `\wwOnly 1/2/3`); a player with no note in a chord rests. Trumpet 2's A4 and A5 tails are Ww 1's.
- **Form of an A (Dec 24):** 13 bars: 3x bars 1-3, then a 4-bar phrase (10-13: the old tail, then the old bar 4 moved out of the repeat). Where a line's old bar 4 was empty (the winds, trumpet 2's A5 tail, both leads) bar 13 is Spencer's bar 8 beats 3-4, moved to A. The winds and trumpet 2 play A in 3/8, one 3/8 bar to a 2/2 bar (was 6/8 over two, with hidden half-way bar lines). A is 65 bars; B starts at 66, C at 81.
- **Who plays which pass of A:** the table `spencer-a-plays`. The short score's A names (the bold pass numbers), the MIDI, the hidden 6/8 bar lines and the parts all read from it.
- **Who plays which time of the winds' A:** `winds-entries` (Ww 1, + Ww 2, + Ww 3). The staggered entry happens on every pass the winds play; the alto's and flute's parts print it written out under the 3× pass repeat, the Winds page and the clarinet's as A3–4 (2×) and an A5 line of its own. The MIDI plays it on every pass too.
- **Wind instruments:** Ww 1 alto sax in E♭, Ww 2 clarinet in B♭, Ww 3 flute (`ww-instruments`). The flute part plays B an octave up (`ww-octave-B`, part only). Winds A3–5 body (Dec 24, concert, `winds-body`): three-note chords, Ww 1 A A A A | D♭ B♭ A, Ww 2 the upper line, the flute Ww 2 an octave up; entries as `winds-entries` (Ww 1, + Ww 2, + Ww 3). The tail is the old one, in A minor.
- **Ranges:** `ww-ranges`, written pitch, read off Alfred's grade chart (images.alfred.com/submissions/band-guidelines.pdf): comfortable = grade 2–2½, extended = grade 3–3½. Notes past comfortable print orange, past extended red. The grade-3 flute G6 and alto C6 tops were hard to read.
- **Trumpet 2:** A4 (`tptTwoFour`, Spencer S4) the build's top written out (time 1 Ww 1's pedal, time 2 Ww 2's melody, time 3 Ww 2's octave pedal) and Spencer's tail (`tptTwoTailFour`); A5 the body an octave up and Ww 1's tail (`tptTwoTailFive`). MIDI follows. Its B has its own notes in printed bars 76 and 86–87 (`spencer-tpt-two-B-high-*`).
- **Key:** concert A minor (Dec 24; B-flat before that). The music is written in Spencer's D and moved down a fourth by `\concert` (`-music.ily`, top), comments name the pitches in D. C-flat, B-double-flat, E-sharp and the like are respelled on every score after its page's own transposition (`toplevel-music-functions`), so each page is spelled from its own pitches. Accidentals are `modern-cautionary` (top of `-music.ily`): last bar's accidentals are cancelled, without parentheses (Zach, Dec 25). Drums are not moved. No `\key` anywhere; every accidental is written.
- **Details:** `\detail` (`-music.ily`; LilyPond's `\tag #'detail`) marks what every part prints but the short score only with `shortDetails = ##t` (top of `Propreantepenultimatum_Spencer.ly`, now ##f); long score and MIDI never. So far: the trombone's "A5: 8va" (`tbnDetailA`), hidden.
- **Trombone A (Zach, 2026-12-25):** every pass the body concert A r | A r | A♯.( B) ×3, then the tail; `spencer-tbn-A-five` is an alias, the whole pass an octave above A2–4 in the part (`tbnPassOf`), the MIDI and the long score (`aPassesFive`). The short score still shows only A2–4 (one body since Dec 25, A5 8va in the part and MIDI).
- **Spencer's notes (Dec 25):** `\spNew` colours them blue while `showSpencerNew = ##t` (top of `-music.ily`); now ##f (sent version, Dec 25); set ##t to see them again. Not `\sp`: that is LilyPond's subito piano. Spencer's pitches sit a fourth above the chart's concert (his D = concert A).
- **Winds A3–5:** the three times of the 3× repeat written out (`winds-time-one/two/three`, `(winds-time k)`): Spencer's build, Ww 1 alone, + Ww 2, + Ww 3. The short score prints them as chords.
- **Tubas in A:** split into octaves (`\octaves` on `spencer-tuba-A`: each note with its octave above), in the tuba part, the long score and the MIDI; the short score prints the upper note only (`spencer-tuba-A-line` an octave up). Lowest note G1.
- **Tempo marks:** `showBPM = ##f` (no metronome marks), `showModulation = ##t` (the half + half = dotted quarter marks), in `_Parts.ily`.
- **Repeat counts:** at a repeat's start, over a forced start-repeat bar line (`counted`, `numRepeats`).
- **Music values:** written in Spencer's 4/4 note values. `\cut` doubles them into 2/2.
- **B's short bars (Dec 24):** Spencer's bar 10 is a 2/2 bar and a 2/4 bar (score 68-69); bar 12 is its 2/2 bar only (score 72, its 2/4 bar dropped); bar 14 is whole again (score 75-76). B is 15 bars. `\phraseEnd` (bars 12, 14) marks where the trombone and tuba parts may break (`seam-breaks`). Tuba bar 12 plays F where Spencer has G; the tuba part writes B out (no loop).
- **Trumpets part:** regular notation, B♭ written pitch. The earlier valve-number version is the repo-root utility `trumpet-valves.ily` (example: `trumpet-valves-example.ly`).
- **Solos (Zach, Dec 24; trumpets and tuba Dec 25):** each section's entry in A is signalled by one player of it playing the last 4 bars of that part's own A loop (bars 10-13), under the last 4 bars of the cue before it, full size, italic "solo". The trombone: `tbnSolo` (`\dbl` of `a-tail spencer-tbn-A`) under A1's snare (`cueSnareSolo`), trombone part only. The winds: `\cueTromboneSolo tr solo` under the trombone's A2: the clarinet solo: Ww 2's line of `windsTail` only (`wwSolo`, Zach, Dec 24), labelled "Clarinet solo", on every wind page in its key. Trumpet 2: `tptTwoTailFour` under the winds' A3 (`cueWindsSolo`). Trumpet 1 and tuba: their solos under trumpet 2's A4 (`cueTptTwoSolo`; the tuba the upper octave, `tubaSolo`). Not in the MIDI.
- **Tuba fingerings (Zach, Dec 24):** the tuba part marks the valves of its lowest octave (G1 to F♯2; 3-valve B♭ tuba) above the staff, each pitch only at its first note in each system (`\tubaFingers`, a layout callback that drops the later ones in a system; in A's octaves, the lower note). Tuba part only.
- **Forte pass (Dec 24):** six one-note changes from a set-class analysis, Zach's calls on each, recorded with the analysis in `FORTE.md` (trombone A bar 13 and C chord 4; Ww 2 A bars 11-12; Ww 3 A bar 2; Ww 3 and trumpet 1 C chord 2).
- **Cues (Zach):** each page cues only who plays just before it, on small staves of their own: winds pages the trombone (A2, with the winds' solo); trumpet 2's page the winds (A3); trumpet 1's and the tuba's trumpet 2's A4; trombone and tuba trumpet 1's first bars of B (`cueTptOneB`, named "Cue (Trumpet 1)" as the A1 cue is, under the B box).
- **B's low blocks:** the trumpets and winds hold Spencer's notes from his bars 11–12 and 15–16 (`spencer-*-B-fill-*`).

## Rules for the parts (Zach)

- One part per section, not per player.
- No counted rests. Waiting is shown by music or by repeats.
- The form reads left to right, as on the short score, with each section printed once.
- Normal staff size. Don't squeeze a part onto half a page.
- No explanatory text of any kind: no legends, no cue lists, no "1×/2×" entry labels, no "Form:" line. Repeat counts (3×) and section boxes (A2, A3–5, A4, A5) are fine.
- Cues are small staves of their own (superseded Zach's earlier "no cue staves"). Never rewrite a drum part into 6/8 rhythm with its note heads unchanged.
- No nested repeats: write the inner one out.
- C prints with the short score's repeats.
- A part that plays only some passes of a repeat gets a volta-style bracket over that line with the times it plays ("1, 2, 3.", "5."), as on trumpet 1.

## State at hand-off (2026-12-25, evening)

- All of Zach's Dec 25 rulings are built: trombone one body, A5 body 8va only, tail bar 12 F♯2 r G; trumpet 1 rests in A4, trumpet 2's A4 tail the flute's 8vb; tuba fast notes upper octave only, B end 8va, Forte G→A, F→G, B♭→A; Ww 2 F♯→G. Closed list in OPEN.md.
- Spencer's package: a 5-page PDF (score + Tbn, Ww, Tpt, Tuba), `pdfunite ~/.cache/eris-render/book/{score,parts-Tbn,parts-Ww,parts-Tpt,parts-Tuba}.pdf`; drafted in Gmail, not sent.
- Trombone part: A2–4 and A5 each one 3-bar body under a 3× repeat, then the tail (`tbnPassOf`).
- Open: OPEN 3 (send), 12 (dexter #114), 15 (audio links). For 15 the recommendation is mp3 clips embedded in the PDF as file attachments (plays on any machine, no install); the maitre-style `spencer://` prototype (works only here, six install steps) is in the job tmp `links/`.

## Facts worth keeping

- The short score is held to one page with `page-count = 1` (LilyPond warns "too few pages" and compresses: expected). The long-score book sets `page-count = ##f`.
- Drive copies of the clips and mp3 (Spencer's link targets) are replaced in place by `archive` with rclone, remote `dangerpine:`; the ids stay.
- Subagents: the hook allows only Explore at sonnet/haiku, low/medium.
- The path-guard hook blocks `rm` of untracked files: `mv` them to `~/.local/state/trash/`.

