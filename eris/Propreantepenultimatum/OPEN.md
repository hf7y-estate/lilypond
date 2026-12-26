# Open ends (audited 2026-12-25, HEAD of `spencer-audit-fixes`)

The old 37-item list, HANDOFF's open ends, PLAYABILITY, FORTE and Spencer's
Dec 25 diff, folded into one. Each row was checked against the current
source; "proof" is the check. Closed items are at the bottom, one line each.
Feed them to Zach one at a time, multiple choice.

## Zach's to rule

| # | Item | Proof / state |
|---|---|---|
| 3 | **Send Spencer the files: DRAFTED, unsent.** Gmail draft on his thread (dangerpine, 2026-12-25): one clean 5-page PDF, score + Tbn, Ww, Tpt, Tuba parts, no links, `showSpencerNew = ##f`. File: `Project Archive/Brass Charts/penultimatum/to-spencer-2026-12-25/Propreantepenultimatum.pdf`. Zach sends. | draft in Gmail |
| 15 | **Score audio links fail** (Zach: clicking the Drive mp3 links doesn't play). Rebuild them on maitre's play-on-demand mechanism (`~/.config/systemd/user/maitre-player.service`, `~/.local/bin/play-on-demand`, pd:// links); maitre-style `spencer://` prototype built (job tmp `links/`, handler run by hand, not clicked; local only). Recommended instead: embed the mp3 clips in the PDF as file attachments. Until then the archive's audio-links PDF is unreliable and Spencer gets no links. | Zach, 2026-12-25 |

| 16 | **Flute enters at A5, with trumpet 1** (Zach, 2026-12-26), not A3. Given as a verbal instruction; the short-score draft (job scratch `deep2.pdf`) leaves the flute (Ww 3) out of A3 by `\dropFlute`. Parts and MIDI still bring the flute in at A3: rule whether they follow. | Zach, 2026-12-26 |

## Machine work (no ruling needed first)

| # | Item | Proof / state |
|---|---|---|
| 12 | **dexter #114** (seam breaks in every part) still OPEN, no PR. Asked to restart from f3585c9; its branch predates `\phraseEnd`, so merge `seam-breaks` (`_Parts.ily`) keeping the 2/4 rule and `phrase-end?`. | `gh issue view 114`: OPEN |

## Closed (2026-12-25)

Rebase #114 asked · PR #115 merged · tail-first trial tagged `trial/tail-first`, branch deleted · long score letter, rebuilt on request · B fill on the short score left off · short score forced to one page kept · trumpet 1 / tuba A4 cue + solo · trumpet 2 and tuba solos · harmonies folded into Forte · long-score percussion from Spencer's original · Spencer S1, S2, S4, S6, S7 (Zach's A5 body), S8, S9 (bar 76 trumpet 1 A) taken; S5, S10 declined; S11 nothing to rule · tuba A4 cue 6 bars early fixed · MIDI trombone A5 octave matched to the part · OPEN 1: every trombone A pass takes A5's body (A A | A♯–B); part and MIDI A5 8va; short score one line · playability and Forte sweeps run (13, 14) · S3: trumpet 1 rests in A4; trumpet 2's A4 tail is the flute's tail verbatim an octave down (was Spencer's c' d' | d' f' | f' a'); clears Forte outlier A4 bar 50 · OPEN 5: trumpet 2 A5 E♭5 kept (Zach) · OPEN 6: trombone A5 tail at the A2–4 octave, only the body 8va (tops at B3) · OPEN 7: C breath left as is (Zach) · OPEN 8: tuba A's fast notes (under a quarter, 4/4 values) the upper octave only, long notes keep the octaves (`octaves`); B bar 80 8va; removes the F1 · Forte: Ww 2 F♯→G time 2 bar 3 (bars 32/45/58, and winds-body); outliers 1 and 4 gone with the trombone body and trumpet 2 tail; trombone tail bar 12 F♯2 r G (Zach's, for the A♭→G), tuba body bar 3's last G→A, tuba tail bar 64 F→G and bar 65 beat 3 B♭→A (from the before/after sheet); Forte bar 58 and 64 6-2 not otherwise touched · OPEN 4: Spencer's Dec 25 mp3 skipped (Zach) · OPEN 9: clips measured (8/8 exact length, onset at 0, no note across a cut, no clicks; sustain closed by the 0.1 s fade on A, A3, A5, B) · OPEN 14: alto and trumpet 2 endurance, trumpet 1 C5–C♯5, clarinet break crossings accepted (Zach).
