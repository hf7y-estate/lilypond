# Propreantepenultimatum (Spencer)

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
| `propreantepenultimatum.xml` | Spencer's original. |
| `propreantepenultimatum-2026-12-25.xml` | Spencer's newer MusicXML from Logic, Dec 25: 10 parts, 348 bars. |
| `audio-clips.sh`, `audio-links.py` | The clips (times from the MIDI) and the short score with play buttons linking to the clips in Drive (positions and durations read off the score and clips); and the same page with the clips embedded (`_audio-embedded.pdf`): the round button opens the mp3 inside the PDF, the words beside it the Drive link. |
| `archive/eris-propreantepenultimatum-2025/` (repo root) | The earlier arrangement and the C glissando sketch (issue #40). |

## Commands

| Command | Does |
|---|---|
| `./spencer.sh book` | Short score plus every part, in `_Book.pdf`; rebuilds only the PDFs whose sources changed. Run it after every change: Zach reads this file in evince. Ends with `archive`. |
| `./spencer.sh build` | Short score and MIDI. |
| `./spencer.sh full` | Adds the long score. |
| `./spencer.sh parts` | The parts. |
| `./spencer.sh play [FROM]` | Build, then play. |
| `./spencer.sh watch [FROM]` | Rebuild and replay on every save. |
| `./spencer.sh mp3` | The audio file. |
| `./spencer.sh bars` | Each section's bars and start time. |
| `./spencer.sh archive` | The copy in `Project Archive/Brass Charts/penultimatum`: short score, audio-links PDF, audio-embedded PDF, mp3, clips. Re-renders the audio only when the MIDI changed. |

## Where things are

- **Form:** `spencerForm` (A B C).
- **Winds 2 and 3 in A (Dec 24):** Ww 2 r8 c c | r8 e f | r8 fis d16 c; the flute r8 g g | r8 gis a | r8 a b16 cis (g', in the staff). Bars 10-13 (`windsTail`): Zach's line r8 d e | r8 e fis | r8 fis a16 gis~ | gis4. in octaves (Ww 1 d', flute d''), Ww 2 Spencer's descending trumpet 1 line from his bars 7-8 (bes a g | a g f | g bes b | c, concert). Each tail note names its player (`\wa \wb \wc` = `\wwOnly 1/2/3`); a player with no note in a chord rests. Trumpet 2's A4 and A5 tails are Ww 1's.
- **Form of an A (Dec 24):** 13 bars: 3x bars 1-3, then a 4-bar phrase (10-13: the old tail, then the old bar 4 moved out of the repeat). Where a line's old bar 4 was empty (the winds, trumpet 2's A5 tail, both leads) bar 13 is Spencer's bar 8 beats 3-4, moved to A. The winds and trumpet 2 play A in 3/8, one 3/8 bar to a 2/2 bar (was 6/8 over two, with hidden half-way bar lines). A is 65 bars; B starts at 66, C at 81.
- **Who plays which pass of A:** the table `spencer-a-plays`. The short score's A names (the bold pass numbers), the MIDI, the hidden 6/8 bar lines and the parts all read from it.
- **Who plays which time of the winds' A:** `winds-entries` (Ww 1, + Ww 2, + Ww 3). The staggered entry happens on every pass the winds play; the parts print it written out under the 3× pass repeat. The MIDI plays it on every pass too.
- **Wind instruments:** Ww 1 alto sax in E♭, Ww 2 clarinet in B♭, Ww 3 flute (`ww-instruments`). The flute part plays B an octave up (`ww-octave-B`, part only). Winds A3–5 body (Dec 24, concert, `winds-body`): three-note chords, Ww 1 A A A A | D♭ B♭ A, Ww 2 the upper line, the flute Ww 2 an octave up; entries as `winds-entries` (Ww 1, + Ww 2, + Ww 3). The tail is the old one, in A minor.
- **Ranges:** `ww-ranges`, written pitch, read off Alfred's grade chart (images.alfred.com/submissions/band-guidelines.pdf): comfortable = grade 2–2½, extended = grade 3–3½. Notes past comfortable print orange, past extended red. The grade-3 flute G6 and alto C6 tops were hard to read.
- **Trumpet 2:** A4 in Ww 1's octave; A5 its body an octave up and its own tail (`tptTwoTailFive`). MIDI follows. Its B has its own notes in printed bars 76 and 86–87 (`spencer-tpt-two-B-high-*`).
- **Key:** concert A minor (Dec 24; B-flat before that). The music is written in Spencer's D and moved down a fourth by `\concert` (`-music.ily`, top), comments name the pitches in D. C-flat, B-double-flat, E-sharp and the like are respelled on every score after its page's own transposition (`toplevel-music-functions`), so each page is spelled from its own pitches. Accidentals are `modern-cautionary` (top of `-music.ily`): last bar's accidentals are cancelled in parentheses. Drums are not moved. No `\key` anywhere; every accidental is written.
- **Details:** `\detail` (`-music.ily`; LilyPond's `\tag #'detail`) marks what every part prints but the short score only with `shortDetails = ##t` (top of `Propreantepenultimatum_Spencer.ly`, now ##f); long score and MIDI never. So far: the trombone's "A5: 8va" (`tbnDetailA`), now short score only: the trombone part writes A2–4 as a 3× repeat and A5 out an octave up (`tbnA`). Written only: the MIDI plays A5 at the written octave.
- **Tubas in A:** split into octaves (`\octaves` on `spencer-tuba-A`: each note with its octave above), in the tuba part, the long score and the MIDI; the short score prints the upper note only (`spencer-tuba-A-line` an octave up). Lowest note G1.
- **Tempo marks:** `showBPM = ##f` (no metronome marks), `showModulation = ##t` (the half + half = dotted quarter marks), in `_Parts.ily`.
- **Repeat counts:** at a repeat's start, over a forced start-repeat bar line (`counted`, `numRepeats`).
- **Music values:** written in Spencer's 4/4 note values. `\cut` doubles them into 2/2.
- **B's short bars (Dec 24):** Spencer's bar 10 is a 2/2 bar and a 2/4 bar (score 68-69); bar 12 is its 2/2 bar only (score 72, its 2/4 bar dropped); bar 14 is whole again (score 75-76). B is 15 bars. `\phraseEnd` (bars 12, 14) marks where the trombone and tuba parts may break (`seam-breaks`). Tuba bar 12 plays F where Spencer has G; the tuba part writes B out (no loop).
- **Trumpets part:** regular notation, B♭ written pitch. The earlier valve-number version is the repo-root utility `trumpet-valves.ily` (example: `trumpet-valves-example.ly`).
- **Solos (Zach, Dec 24; replace the old leads `tbnLead`/`windsLead`):** each section's entry in A is signalled by one player of it playing the last 4 bars of that part's own A loop (bars 10-13), under the last 4 bars of the cue before it, full size, italic "solo". The trombone: `tbnSolo` (`\dbl` of `a-tail spencer-tbn-A`) under A1's snare (`cueSnareSolo`), trombone part only. The winds: `\cueTromboneSolo tr solo` under the trombone's A2: the clarinet solo: Ww 2's line of `windsTail` only (`wwSolo`, Zach, Dec 24), labelled "Clarinet solo", on every wind page in its key. Not in the MIDI.
- **Tuba fingerings (Zach, Dec 24):** the tuba part marks the valves of its lowest octave (G1 to F♯2; 3-valve B♭ tuba) above the staff, each pitch only at its first note in each system (`\tubaFingers`, a layout callback that drops the later ones in a system; in A's octaves, the lower note). Tuba part only.
- **Forte pass (Dec 24):** six one-note changes from a set-class analysis, Zach's calls on each, recorded with the analysis in `FORTE.md` (trombone A bar 13 and C chord 4; Ww 2 A bars 11-12; Ww 3 A bar 2; Ww 3 and trumpet 1 C chord 2).
- **Cues (Zach):** each page cues only who plays just before it, on small staves of their own: winds pages the trombone (A2, with the winds' solo); trumpet pages the winds (A3), Trumpet 1 also trumpet 2's A4; trombone and tuba trumpet 1's first bars of B (`cueTptOneB`, named "Cue (Trumpet 1)" as the A1 cue is, under the B box).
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

## Open ends

- **Resume here (Dec 24, branch `spencer-audit-fixes`, pushed; `git log -1` for HEAD):** the day's edits are all in and built (full, book, archive, Drive; `bin/tests/ci.sh` ok; every part 1 page). Workflow: Zach gives notes in concert A, absolute octave loosely (match the line's current register; ask when an octave or a rhythm doesn't add up); edit `-music.ily`, preview the touched parts into a scratch dir (`lilypond -I .. -o DIR Propreantepenultimatum_Spencer_Parts-X.ly`; short score `SPENCER_BOOK=- lilypond -I .. -o DIR Propreantepenultimatum_Spencer.ly`), then `./spencer.sh full && ./spencer.sh book && bash ../../bin/tests/ci.sh`, page counts, commit, push. Commit and push need repeating once (classifier); multi-line messages via `git commit -F`.
- **dexter #114** (seam breaks in every part, opus/high) is still running; it branched before the A and B restructures and before `\phraseEnd`, so its PR will conflict in `seam-breaks` (`_Parts.ily`): merge by keeping both the 2/4 rule and `phrase-end?`.
- **PLAYABILITY.md** (range/register sweeps of the winds and brass) predates the A restructure (13-bar A, 3/8 winds), the new wind lines and B's bar 73/76 change: its A and B bar numbers and some notes are stale. Re-run the sweeps before acting on it. Still open there: trumpet 2's E-flat5 in A5 (the only orange note).

- The short score's B doesn't show the low-block notes yet (trumpets, winds, trombone bars 13-14).
- Spencer has only the score from before PR #91.
- The Drive copies of the clips and mp3 (the links' targets, shared with Spencer) are uploaded by `spencer.sh archive` (so every `book`) with rclone, remote `dangerpine:`, in place: the ids stay. Clip timings were never checked by ear.
- Paper: everything letter (Dec 24; the short score and long score were A4). The short score is held to one page with `page-count = 1` (LilyPond warns "too few pages" and compresses); `audio-links.py` reads the page size off the PDF.
- Tail-first trial (branch `spencer-a-tail-first`: each pass phrase first, the solo as the first phrase): Zach, Dec 24: doesn't work; not merged.
- Short score page 1 is compressed. A's first system is indented an extra inch (`indentAExtra`); the big opening repeat sign (with its 5×) sits in it, left of the staves; `repeatOpenRoom` keeps the names clear of it.

## Later (Zach)

- Harmonies: develop harmonies under the melodies, to fit the players' ranges and to be more expressive harmonically. Waiting for Spencer's pitch rewrite.
- Percussion: more elaborate lines, developed with transitions. Not notated: shared as the recording.
- Solos: the same for the trumpets and tuba (their A bars 10-13 under the cue before them); so far only the trombone and winds.
