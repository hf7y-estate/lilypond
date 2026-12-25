# Open ends (audited 2026-12-25, HEAD of `spencer-audit-fixes`)

The old 37-item list, HANDOFF's open ends, PLAYABILITY, FORTE and Spencer's
Dec 25 diff, folded into one. Each row was checked against the current
source; "proof" is the check. Closed items are at the bottom, one line each.
Feed them to Zach one at a time, multiple choice.

## Zach's to rule

| # | Item | Proof / state |
|---|---|---|
| 1 | **Short score, trombone A5.** The short score prints the A2–4 line once for all of A2–5; A5's own body (A3 A3 A♯3 B3, Zach 2026-12-25) is not shown, and the old "A5: 8va" detail is hidden (`shortDetails = ##f`). Options: show A5 as its own line, a text cue, or leave it to the part. | `-score.ily:202` prints `\spencer-tbn-A` only |
| 2 | **S3: trumpet 1 in A4.** Spencer's trumpet 1 copies his Winds 1 note for note in A4; Zach: "shouldn't this be Trumpet 2's job with trumpet 1 waiting for the A5 fortissimo?" Deferred. | `archive/eris-propreantepenultimatum-2026/SPENCER-DEC25.md` S3 |
| 3 | **Send Spencer the files.** He asked (Dec 24) for the latest pdf, lilypond, midi and mp3; Zach: "Not yet". He has only the score from before PR #91. | nothing sent |
| 4 | **Spencer's Dec 25 mp3** (16.6 MB, Gmail) not downloaded or heard: too big for the connector. Zach to listen, or save it to the repo folder. | — |
| 5 | **Trumpet 2 A5, written E♭5** (concert C♯5, 16ths after it): the only orange (past comfortable) note. Fix: the figure an octave down, or 8ths. | MIDI Trumpet 2 note 73 at tick 83456 |
| 6 | **Trombone A5 tail now tops at concert G♯4** (the whole pass 8va, Zach's "A5 is A4 up an octave"): E4 F♯4 G4 G♯4 above the grade 2–3 ceiling (~F4). Fix: tail at the A2–4 octave, or split. | MIDI Trombone 62 64 66 67 68 at ticks 93696–98304 |
| 7 | **Breath in C** (all winds and brass): tied whole pairs under 2× repeats, ~19–38 s, no rest; B runs straight into C. Fix: end each tied pair early, or stagger. | PLAYABILITY winds 1, brass 2; C unchanged since |
| 8 | **Tuba lowest octave at speed** (A bars 1–3 B♭1–A1 8ths; B end G1 A1 G1): lower player to long notes only, or up an octave; check what tubas the band has. | PLAYABILITY brass 1 |
| 9 | **Clips by ear.** Zach checks the clip edges (fade now 0.1 s). | `audio-clips.sh` |

## Machine work (no ruling needed first)

| # | Item | Proof / state |
|---|---|---|
| 10 | **Re-run the playability sweeps** on the current source (A restructure, Spencer S1–S9, trombone A5); the archived PLAYABILITY.md bar numbers are stale. Items 5–8 are the ones still verifiably true. | archived report predates 13-bar A |
| 11 | **Forte pass on Spencer's Dec 25 additions** (winds build, tail chords, trumpet 2 A4, tuba tail, trombone A5): not run. | FORTE.md's last pass is Dec 24 |
| 12 | **dexter #114** (seam breaks in every part) still OPEN, no PR. Asked to restart from f3585c9; its branch predates `\phraseEnd`, so merge `seam-breaks` (`_Parts.ily`) keeping the 2/4 rule and `phrase-end?`. | `gh issue view 114`: OPEN |

## Closed (2026-12-25)

Rebase #114 asked · PR #115 merged · tail-first trial tagged `trial/tail-first`, branch deleted · long score letter, rebuilt on request · B fill on the short score left off · short score forced to one page kept · trumpet 1 / tuba A4 cue + solo · trumpet 2 and tuba solos · harmonies folded into Forte · long-score percussion from Spencer's original · Spencer S1, S2, S4, S6, S7 (Zach's A5 body), S8, S9 (bar 76 trumpet 1 A) taken; S5, S10 declined; S11 nothing to rule · tuba A4 cue 6 bars early fixed · MIDI trombone A5 octave matched to the part.
