# Propreantepenultimatum: handoff

Status: Spencer's version is cleaned up and in cut time. Sent to Spencer 2026-12-22 (short score PDF + full-form MIDI), and again 2026-12-23 in the same thread (short score as of PR #90, the full mp3, and a copy of the short score with audio links).

## Files (this folder)

| File | What | In git |
|---|---|---|
| `Propreantepenultimatum_Spencer-music.ily` | The music and print layouts of Spencer's version (from his MusicXML from Logic, cleaned up); prints nothing | yes |
| `Propreantepenultimatum_Spencer.ly` | Short score, MIDI and full score, from the `.ily` | yes |
| `Propreantepenultimatum_Spencer_Parts.ly` | The parts, from the same `.ily`: `_Parts-Ww-1/2/3`, `-Tpt-1/2`, `-Tbn`, `-Tuba`, `-Perc.pdf` | yes |
| `audio-clips.sh`, `audio-links.py` | Section clips from the rendered WAV, and the short score with play buttons linking to them in Drive (see Open ends) | yes |
| `propreantepenultimatum.xml` | Spencer's original MusicXML export | yes |
| `Propreantepenultimatum.ly`, `_Parts.ly`, `_All.ly` | The earlier arrangement (A1–A5 countdown) with its parts and score | yes |
| `Propreantepenultimatum_Spencer.pdf` / `.midi` / `.mp3` | Renders of the Spencer score: 1 page; MIDI of the whole form (Ww 1–3 on their own tracks); audio, 4:17 (FluidR3_GM: clarinet for winds, trumpet, trombone, tuba, Standard kit on channel 10) | no (ignored) |

## Rebuild

`./spencer.sh build` (PDFs and MIDI), `./spencer.sh book` (`Propreantepenultimatum_Spencer_Book.pdf`: the short score, then every part; one LilyPond per book in parallel, picked by `SPENCER_BOOK`, stitched with `pdfunite`, about 10 s against 23 s for `build` + `parts`), `./spencer.sh mp3` (adds the audio), `./spencer.sh watch C` (rebuild and replay on save). See `OFFLINE.md`.

`eris/build.sh` builds only `*_Parts.ly`. The Spencer score isn't part of it.

## Form

The whole piece is A B C A B C. Each A is its five passes (A1–A5, starting from the snare solo), B is the call-and-response below, and C is Spencer's closing long notes (his bars 17–24). The MIDI and the long score (`Propreantepenultimatum_Spencer-full.pdf`, 28 pages, 208 bars) play and print that whole form, written out. The one-page short score prints each section once.

In A5, the bass drum plays the tuba's rhythm in the tail's first two bars (full score 73–74: bd8 bd4. r2 | bd8 bd4. r4. bd8). In C, it plays bd4 bd bd bd | bd2 r2 | bd4 bd bd bd | bd4 bd bd2, four times, bass drum only.

In B, the tuba and drums rest for its first four bars. The trombone's first low-block bars (audit bars 80 and 88) are four quarter notes, like the bass drum.

## Sections (score bars, 2/2, as in the short score)

| Section | Bars | Who plays |
|---|---|---|
| A1 | 1–16 | Snare only, with the countdown words in bars 15–17 |
| A2 | 17–32 | + trombone |
| A3 | 33–48 | + winds: Spencer's trumpet melody in 6/8, on one staff, with the half-way bar lines hidden |
| A4 | 49–64 | Trombone, winds, trumpet 2 (the snare drops out) |
| A5 | 65–80 | Tutti: trumpet 1, tuba, bass drum and cymbal join |
| B | 81–96 | Spencer's bars 9–16. High and low trade 4-bar blocks: trumpets (both on one staff) in 81–84 and 89–92, trombone in 85–88 and 93–96. The tuba's ostinato plays throughout and is printed with the trombone (85–88, 93–96). In the high systems the trumpets (both) play the top line and the winds the second; they print on one "Tpt / Ww" staff. Spencer's half bars 84, 88 and 92 are joined to the bar before them as 3/2 bars (83–84, 87–88, 91–92), so B prints 13 bars; bar 96 is a full bar where tuba and trombone play the tuba's A bar 4 figure, c4 d8 c c4 d8 c (the "pre ante pen ulti" rhythm). Trumpets in 89–91 take the rhythm of 81–83. Spencer's long-note bars 17–24 are dropped. |

Printed layout (1 page; `spencerPrintA` and `spencerPrintB` are two scores, so A's short second line can stay ragged):
- **Snare staff:** the snare is the top line (one-line staff) of both A systems; the big grey A sits on it, the tempo mark above it. Then trombone, winds with trumpet 2, and trumpet 1 with "Tuba / Bass Drum" ("Tba / BD") in one brace. Instrument names are singular (Snare, Trombone, Trumpet 1, Tuba, Bass Drum…; "Winds" stays as the section name), in the scores, cue list and part headers. Staff size 17.
- **Section letters:** a big grey "A", "B" and "C", drawn as watermarks in the left margin at the top of each section (`sectionWatermark letter indent`). They sit behind the notation and take no space. Each call passes its score's indent in mm (A 20, B and C 12) so the letters line up vertically on the page. A letter must not reach above its own section's first staff, because an earlier system would be covered.
- **C** prints after B as one justified system, named "All" with a 12 mm indent: a grand staff of four held chords, each tied over two bars inside a 2× repeat, 8 bars in all, ending on a repeat (trumpets 1 and 2 above, trombone and tuba below).
- **Staff size** is 17 (Global.ly's default is 20), so the whole short score, C included, fits on page 1.
- **Bar numbers:** one at the start of each system, counted as in the written-out form (each section's first time): A 1 and 13, B 76, 79, 82, 85, C 89.
- **Names and outlines:** Ragged left: each score is indented just enough for its names and brace; the names are measured in the .ily (`names-indent-mm`), and each grey letter is placed from its own score's indent so they still line up. Staff size 17 is set at the top of the .ily so the measuring uses the right fonts (the parts file resets 20). A names its staves on the first system only; its second system has no names or indent. B prints as two scores: systems 1–2 with names (Trumpets / Winds on system 1; Tbn, Tba on system 2; trombones and tubas braced), systems 3–4 without names or indent. C is named "All". No bracket at the system start, only braces. Names, braces, clefs, accidentals, rests, beams, ties and slurs have a white outline where they sit on a grey letter, drawn below the staff lines (layer -1) and above the letters (-5). Note heads have the outline too (layer -1, so staff and ledger lines still draw over them); stems have none. Outlines on notes, rests, accidentals, dots, beams, flags, ties and slurs are drawn only in the first bar of each system (`first-bar-outline`, set after line breaking); clefs, keys and time signatures keep theirs everywhere.
- **A1–A5** share their music, so the page prints them once, on two systems: 4 bars, then 3. The short second line is ragged; to its right a big grey repeat sign with "5×" over it (A is five passes) and the cue list. The cue list numbers the passes 1–5 in bold (A1–A5). The short score has a title and composer but no form line; no form marks by default. Form marks are small grey stacked words at the lower right of a section ("to A / then end"), worked out from `spencerForm` and `spencerPrintOrder` (`form-mark-lines`) and shown only where the form does not just read on to the next printed section. `showFormMarks = ##t` in the .ily turns them on. `spencerForm` (now `A B C A B C`) also drives the MIDI, the full score and the parts (`formOf`, `spencer-form`).
  - bars 1–4 under a 3× repeat, then bars 13–15, then a double bar. Sections repeat as a rule, so there's no repeat sign at the end.
  - Every phrase ends on the "ultimatum" bar: bar 16's figure is now bar 4, and bar 16 is gone.
  - Bars keep their old numbers (1–4, 13–15) in the source, but no numbers are printed.
  - The winds' last 6/8 bar keeps only its first half, marked 3/8.
- **Cue list** (no box, right of A's second system): 1 Snare; 2 + Trombone; 3 + Winds; 4 + Trumpet 2 / − Snare; 5 + Snare / + Trumpet 1 / + Tuba / + Bass Drum. The winds' first chord has its note heads numbered 1–3 low to high (black heads, white numbers: `\numberFirstChord`).
- **Staves** (A, top to bottom):
  - Snare, one line, first system only.
  - Trombone, printing its A2–A4 line (its A5 figure, `spencer-tbn-A-five`, is for the parts).
  - Winds and trumpet 2 ("Ww / Tpt 2") on one staff in 6/8, written as one voice of chords. They rest on beats 1 and 2, with the rest beamed in (`r8[ x x]`). A short stem hangs from the beam over each beamed rest, not touching it (`beam-rest-stub`). Phrase ends tie over.
  - Staff names are short (Tpt 1, Ww / Tpt 2, Tbn, Tba), with a 10 mm indent. Section boxes are smaller and set to the left. Repeats are plain (`.|:`, `:|.`, `:|.|:`), not `Global.ly`'s bracketed `[|:`, `:|]`, `:|][|:`.
  - Trumpet 1.
  - Tuba.
  - Bass drum and cymbal are not printed (they come in at a5); the MIDI plays them.
  - In the .ly, trumpet 1 is `spencer-tpt-one-*` and trumpet 2 is `spencer-tpt-two-*`.
- **Bar lines:** inside a 6/8 bar the half-way bar line is hidden on the winds staff and stops at trumpet 1; the full 6/8 bar lines cross. No bar numbers are printed.
- **Countdown:** not printed in the score, since it went with the drum staff. The words are still in `spencer-words`.

The MIDI (`spencerScore`) plays every pass written out, with its own players. The printed page comes from `spencerPrint`.

Durations are written in Spencer's note values and doubled by `\cut`. The staves are hidden in a system where they rest throughout (French score).

## Logic

Import with File > Import > MIDI File. Each staff is a named track (Winds, Trumpet 2, Trumpet 1, Trombone, Tuba, Cymbal, Snare, Kick), and there's a tempo track. Logic shows 2/2 at 200 bpm per quarter note. Because of the cut-time doubling, that plays at Spencer's original speed.

In A5 the cymbal plays open hi-hat on beat 1 of each phrase, closed on beat 4 of the phrase's third bar, then open on 1 and closed on 3 of its fourth bar. In A5's last three bars, trumpet 1 follows the trombone's rhythm: d4 r4 r2 | es1( | c2) r4 d4.

The drums are General MIDI notes:
- snare: E2 (acoustic snare D2)
- kick: F2 (high floor tom G2)
- crash: C♯3
- open hi-hat: B♭2
- closed hi-hat: F♯2

There's no MusicXML export. LilyPond 2.24 can't write it, and a converter (music21 or python-ly) would be a new dependency.

## C glissandi: integrating `Propreantepenultimatum_CGliss.ly`

`Propreantepenultimatum_CGliss.ly` is a sketch of C with feathered trombone glissandi (issue #40: the research and slide-position numbers are in its report). It came from branch `eris-gliss`, built on the earlier arrangement, and is on master now as a standalone file. It compiles on its own (`lilypond -I .. Propreantepenultimatum_CGliss.ly`, no warnings) and nothing includes it yet.

What it does, per 2-bar unit (B♭3, A3, B♭3, G3 held): Tbn 1 glides from the held note to F3 (6th position) over beats 1–3 and fades; Tbn 2 enters on F3 (1st) on beat 4, glides to C3 (6th) and fades; Tbn 3 (F attachment, optional) carries C3 to B♭2 after bars 20 and 22. Positions 1–6 only; hand-offs on a held F3 and C3, under crossing niente hairpins.

How it maps onto Spencer's C (`spencer-*-C`):
- The held notes are the same pitches as `spencer-tbn-C` (bes a bes g) and the trumpets match `spencer-tpt-one-C` / `-two-C`, so the sketch's `trumpet` and `baritone` need no change. Its durations are 4/4 at ♩ = 100, the same units as Spencer's: paste them in and `\cut` doubles them like the rest.
- Decide who holds and who glides. Spencer's score has one trombone. Either the winds (or a baritone) take `spencer-tbn-C`'s held notes and the trombone plays `tbnI`, or two trombones split it. `tbnII` needs a second trombone; `tbnIII` a third with an F attachment, else it is tacet.
- Note names: the sketch uses `\language "english"` (bf, ef, df); the Spencer file uses Dutch (bes, ees, des). Convert when pasting, or wrap the pasted music in `\language "english" { ... }`.
- Copy its two helpers, `pos` (position above the note) and `niente`, next to the other functions in the Spencer file.
- Add the new lines to `form-tbn` (and a new `form-tbn-two` staff in `spencerScore` for a second trombone), and to `spencerPrintC`: the grand staff of chords then needs a trombone staff under it, which may push C off page 1.
- MIDI: LilyPond's MIDI does not play glissandi (each note sounds at its start pitch), so `spencer.sh play C` will hear the hand-off pitches, not the slides.

## Winds and parts

Three winds. Numbered low to high: Ww 1 plays the bottom note of the short score's winds chords, Ww 3 the top, Ww 2 the middle (`\windsPlayer` takes each line out of the chords, so a part cannot drift from the page). In a3 they come in low to high over the 3× repeat: 1× Ww 1, 2× + Ww 2, 3× + Ww 3, all from one table, `winds-entries`; a4 and a5 all three every time. Trumpet 2's A line is Ww 1's (it joins Ww 1 in a4); built from it, it is note-for-note the line it replaced (checked in the MIDI). In B all three play the winds' B line; in C they rest.

What the short score hides and the parts show lives in the shared music, tagged:
- `\tag #'part`: the marks a1–a5 / B / C (`\partMark`), the winds' a3 written out with "1× 2× 3×" over each time and Ww 1's line as cue notes where a player waits, "with Ww 1" in trumpet 2, and real 6/8 and 3/8 bars.
- `\tag #'score`: the 2/2 score's version of the same bars (6/8 drawn over two 2/2 bars).
The parts are `\keepWithTag #'part`; the short score, full score and MIDI `\keepWithTag #'score`. The short score shows the numbering on the first chord's note heads.

The parts (`./spencer.sh parts`; `./spencer.sh book` after every change: Zach reads the book in evince, which reloads it):
- **Winds** (one part for all three players): A in 6/8 on three staves (Ww 3 top), the entry pass written out from `winds-entries`, then the later passes as a repeat. B as chords on one staff, with Spencer's held notes in the low blocks. C in the short score's repeats (`cFold`). No cue staves.
- **Trumpets** (one part for both): valve-number rows, each centred on its own notes (`valveRow`). A: Trumpet 2 in 6/8 over Trumpet 1 in 2/2, with a volta-style bracket on Trumpet 1 for the passes it plays. B with Spencer's held notes in the low blocks. C in the short score's repeats. No cue staves.
- **Trombone, Tuba:** as written; a pass they sit out is one bar-count rest (15).
- **Percussion:** cymbal, snare and bass drum on three one-line staves, repeats kept so the staves line up.
- No explanatory text on any page (no legends, no "Form:" line, no printed cue list).
- Who plays which pass of A is the one table `spencer-a-plays` in the .ily. The short score's cue list, the MIDI passes, the hidden 6/8 bar lines and the parts' pass numbers are all read from it.

## Open ends (2026-12-23)

- **Spencer has an older score.** What he got on 12-23 predates PRs #91–#94: the "to A / then end" mark is still on it, and it has no note-head outlines and no opening repeat sign. Nothing has been sent since.
- **Audio-link PDF:** `audio-links.py` stamps blue play buttons linking to the Drive clips onto the short score, and `audio-clips.sh` cuts the clips from `~/.cache/eris-render/spencer.wav`. The clips live in Drive, in the folder "Propreantepenultimatum audio" (dangerpine), shared view-only with Spencer. The file ids are hard-coded in `audio-links.py`. The button positions were placed by hand for the PR #90 layout, so after any layout change re-check them, re-cut and re-upload the clips if the music changed, and rebuild. It needs pypdf and reportlab (`python3 -m venv`; neither is installed system-wide). The working copies sent were in `~/Documents/Project Archive/Brass Charts/penultimatum/`.
- **Clip timings** come from `./spencer.sh bars` and were never checked by ear.
- **Short score page "compressed" warning:** since the snare staff went back on both A systems, LilyPond squeezes page 1 to fit one page. It looks fine, but the page is tight.
- **Opening repeat sign** (`bigRepeatOpen`, `repeatOpenRoom`): this is a first placement. It sits between A's names and staves and overlaps the right leg of the grey A, so tune `repeatOpenRoom` and the `-1.6` offset by eye.
- **Form marks** are off (`showFormMarks = ##f`). When on, A's mark hangs below the cue list (`formMarkA`, translate `(28 . -31)`). With a longer form it can run into the right margin of B's first system.
- **"Winds"** stayed plural when the other names went singular (it is three parts). Change it in `nameWwA`/`nameHighB` if wanted.
- **Subagents:** on mandark a hook blocks build agents. Builds go to dexter as an issue pass (`ssh dexter /srv/agent/current/agent/nightly.sh --send 1 ...`).

## Later

- "to A" after B (a grey watermark-style "to A" under B's last bar, or a grey A with an up arrow): parked when the form became A B C A B C.

## Open questions

- Should the staves that enter partway through (Trumpet 1, Tuba and Bass Drum at bar 65; Trumpet 2 at bar 49) show the cut-time sign when they appear?
- Bass drum in B, bars 97–112: keep the figure over the tuba's whole notes, or hit only with them?
- Spencer's drum kit mapping (F2/G2 kick/tom) is a guess.
