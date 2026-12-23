# Propreantepenultimatum: handoff

Status: Spencer's version is cleaned up and in cut time. Sent to Spencer 2026-12-22 (short score PDF + full-form MIDI).

## Files (this folder)

| File | What | In git |
|---|---|---|
| `Propreantepenultimatum_Spencer.ly` | Spencer's score: his MusicXML from Logic, cleaned up | yes |
| `propreantepenultimatum.xml` | Spencer's original MusicXML export | yes |
| `Propreantepenultimatum.ly`, `_Parts.ly`, `_All.ly` | The earlier arrangement (A1–A5 countdown) with its parts and score | yes |
| `Propreantepenultimatum_Spencer.pdf` / `.midi` / `.mp3` | Renders of the Spencer score: 1 page; MIDI of the whole form; audio, 6:56 (FluidR3_GM: clarinet for winds, trumpet, trombone, tuba, Standard kit on channel 10) | no (ignored) |

## Rebuild

```sh
cd eris/Propreantepenultimatum
lilypond -I .. Propreantepenultimatum_Spencer.ly          # writes the .pdf and .midi
fluidsynth -ni -g 0.8 -r 44100 -F /tmp/spencer.wav /usr/share/sounds/sf2/FluidR3_GM.sf2 Propreantepenultimatum_Spencer.midi
lame -V2 /tmp/spencer.wav Propreantepenultimatum_Spencer.mp3
```

`eris/build.sh` builds only `*_Parts.ly`. The Spencer score isn't part of it.

## Form

The whole piece is A A B A B C A. Each A is its five passes (A1–A5, starting from the snare solo), B is the call-and-response below, and C is Spencer's closing long notes (his bars 17–24). The MIDI and the long score (`Propreantepenultimatum_Spencer-full.pdf`, 46 pages, 348 bars) play and print that whole form, written out. The one-page short score prints each section once.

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
| B | 81–96 | Spencer's bars 9–16. High and low trade 4-bar blocks: trumpets (both on one staff) in 81–84 and 89–92, trombone in 85–88 and 93–96. The tuba's ostinato plays throughout and is printed with the trombone (85–88, 93–96). In the high systems the trumpets (both) play the top line and the winds the second; they print on one "Tpt / Ww" staff. Bars 84, 88 and 92 are half bars (1/2); bar 96 is a full bar where tuba and trombone play the tuba's A bar 4 figure, c4 d8 c c4 d8 c (the "pre ante pen ulti" rhythm). Trumpets in 89–91 take the rhythm of 81–83. Spencer's long-note bars 17–24 are dropped. |

Printed layout (1 page; `spencerPrintA` and `spencerPrintB` are two scores, so A's short second line can stay ragged):
- **No snare line:** the snare loop is not printed (the cue box names the snare; the MIDI plays it). The tempo mark and the "A" letter sit on the first A system.
- **Section letters:** a big grey "A", "B" and "C", drawn as watermarks in the left margin at the top of each section (`sectionWatermark letter indent`). They sit behind the notation and take no space. Each call passes its score's indent in mm (A 20, B and C 12) so the letters line up vertically on the page. A letter must not reach above its own section's first staff, because an earlier system would be covered.
- **C** prints after B as one justified system, named "All" with a 12 mm indent: a grand staff of four held chords, each tied over two bars inside a 2× repeat, 8 bars in all, ending on a repeat (trumpets 1 and 2 above, trombone and tuba below).
- **Staff size** is 17 (Global.ly's default is 20), so the whole short score, C included, fits on page 1.
- **Names and outlines:** A's first system has full instrument names and its second short ones (Tpt 1, Ww / Tpt 2, Tbn, Tba); B has short names on every system; C is named "All". Names, braces, clefs, accidentals, rests, beams, ties and slurs have a white outline where they sit on a grey letter, drawn below the staff lines (layer -1) and above the letters (-5). Note heads and stems have no outline: on layer -1 the staff lines ran over them.
- **A1–A5** share their music, so the page prints them once, on two systems: 4 bars, then 3. The short second line is ragged, with the cue box to its right.
  - bars 1–4 under a 3× repeat, then bars 13–15, then a double bar. Sections repeat as a rule, so there's no repeat sign at the end.
  - Every phrase ends on the "ultimatum" bar: bar 16's figure is now bar 4, and bar 16 is gone.
  - Bars keep their old numbers (1–4, 13–15) in the source, but no numbers are printed.
  - The winds' last 6/8 bar keeps only its first half, marked 3/8.
- **Cue list** (no box): A1 snare starts; A2 trombone joins; A3 winds join; A4 trumpet 2 joins / snare drops out; A5 all. The subtitle reads "Form: A A B A B C A", small enough that the systems do not move; the composer is "Raw Potato". It uses the same words as the staff names: snare (S.D.), trombone (Tbn), winds (Ww), trumpet 1/2 (Tpt 1/2), tuba (Tba).
- **Staves:**
  - Trumpet 1.
  - Winds and trumpet 2 ("Ww / Tpt 2") on one staff in 6/8, written as one voice of chords. They rest on beats 1 and 2, with the rest beamed in (`r8[ x x]`). Phrase ends tie over.
  - Staff names are short (Tpt 1, Ww / Tpt 2, Tbn, Tba), with a 10 mm indent. Section boxes are smaller and set to the left. Repeats are plain (`.|:`, `:|.`, `:|.|:`), not `Global.ly`'s bracketed `[|:`, `:|]`, `:|][|:`.
  - Trombone, printing its A2–A4 line (its A5 figure, `spencer-tbn-A-five`, is for the parts).
  - Tuba.
  - No drum staff: the cue box names the drums, and the MIDI plays them.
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

## Open questions

- Should the staves that enter partway through (Trumpet 1, Tuba and Bass Drum at bar 65; Trumpet 2 at bar 49) show the cut-time sign when they appear?
- Bass drum in B, bars 97–112: keep the figure over the tuba's whole notes, or hit only with them?
- Spencer's drum kit mapping (F2/G2 kick/tom) is a guess.
