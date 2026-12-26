# Overnight improvement loop, 2026-12-26

Branch `spencer-overnight-result`, from `spencer-overnight` (19d6b0c). Each cycle: a Forte agent (opus, high) and a playability
agent (opus, high) edit their own copies; a scorer agent (sonnet, high) merges. After every merge: build, ten parts at one page, the
two-page short score, and every line at 105.5 whole notes. Pitches are concert (C4 = middle C); bars as the short score numbers them.

**Result: no sounding note changed.** 17 page and notation changes accepted in 4 cycles, none rejected or in conflict at a merge, no merge reverted; every check
passed after each. The MIDI before and after is byte for byte the same. Before and after: `overnight/short-score-before.pdf`, `overnight/short-score-after.pdf`.

**Why it stopped:** in cycle 5 (the end of round 1 of 4) both reviewers proposed no change.

**Forte census**, in-family share (3-7; 3-1 to 3-5), the same before and after because the notes are the same:

| | A | B | C | Whole |
|---|---|---|---|---|
| Chord time before (quarters) | 26.2 of 31.1, 84.2 % | 12.2 of 27.0, 45.2 % | 64.0 of 64.0, 100 % | 102.4 of 122.1, 83.9 % |
| Chord time after | 84.2 % | 45.2 % | 100 % | 83.9 % |
| Line groups before (windows) | 113 of 135, 83.7 % | 104 of 116, 89.7 % | 7 of 7, 100 % | 224 of 258, 86.8 % |
| Line groups after | 83.7 % | 89.7 % | 100 % | 86.8 % |

The Forte agent tried every single-note change of 1 or 2 semitones, and pairs of notes in A and B. Many raise the share; each one it weighed cost a
leading tone, a bass or a climb, or one of Zach's or Spencer's own notes. All of this is computed from the MIDI: nobody has listened.

**For Zach to rule**

1. P1.4 takes his slur A♯2-B2 off the trombone's A2-A4 (kept in A5). P2.1 takes his cautionary natural off bar 43. P3.1 changes which pitches the one-page score's winds chords show.
2. Bars 45/60/75: the clarinet's A4 B4 (his, Dec 26) sounds under the flute's B♭5 C6 (his choice of Spencer's chords, Dec 25): two minor ninths in a row. Worth an ear.
3. A5 bars 65-67: the alto still plays the pedal under a tune the clarinet no longer plays there, so A5's times 1 and 2 are the same. Give the alto the tune in time 2?
4. Trombone page, "A2–4" with "3×": the 3× counts the body, and only the box says the whole line is played three times.
5. One-page score: the grey "C" runs off the foot of the page.

**Tokens** (as each agent run reported them)

| Cycle | Forte (opus) | Playability (opus) | Scorer (sonnet) | Total |
|---|---|---|---|---|
| 1 | 140,520 | 180,669 | 48,373 | 369,562 |
| 2 | 142,613 | 153,424 | 61,958 | 357,995 |
| 3 | 151,450 | 159,615 | 76,099 | 387,164 |
| 4 | 101,155 | 154,796 | 33,804 | 289,755 |
| 5 | 117,726 | 139,847 | not run, nothing to merge | 257,573 |
| All | 653,464 | 788,351 | 220,234 | 1,662,049 |

The session that ran the loop is not counted: it cannot see its own usage.


## Cycle 1

Accepted (page and notation only: the MIDI is identical, 0 part-bars differ):

| Id | Bar | Part | Before -> after | Agent | Reason |
|---|---|---|---|---|---|
| F1.1 = P1.1 | 43-45 | Trumpet 2 page, A3 cue | solo printed under bars 40-42 -> under bars 43-45, the tail it doubles | both | the skips still counted the old 13-bar A: trumpet 2 would lead in three bars early |
| P1.2 | 45/60, 75 | Clarinet page | A3-4 ends in a double bar -> an end-repeat sign; A5 ends in a single bar -> double | playability | nothing told the clarinet to go back for A4 |
| P1.3 | 60 | Trombone page | A2-4 line ends with no bar line -> double bar | playability | the line looked cut off |
| P1.4 | 18, 22, 26 and the same bars of A3, A4 | Trombone; short score; A2 cue | A♯2 slurred to B2 -> the same notes, no slur (A5, an octave up, keeps it) | playability | A♯2 is 1st position, B2 is 7th: the slur asks for the whole slide in one move. **Overrides a ruling**, for the slur only: Zach, Dec 25, "ais2.( b4)" |
| P1.5 | 31-60 | Clarinet A3-4, trumpet 2 A4 pages | 15 bars on one line -> two lines (times 1-2; time 3 and the tail) | playability | the densest line on the page; now broken as the alto's and flute's |
| P1.6 | 82-83 | Trumpet 2 page, B (shared `seam-breaks`) | line breaks after bar 83, inside the phrase -> after bar 82 | playability | breaks only at phrase seams, as in every other part |
| P1.7 | 91 | C on every part and in the score | first repeat has no start sign -> start repeat printed | playability | its end-repeat sign had no partner on the line |
| P1.8 | 80, 87 | Short score, lower staff | tuba's beat-3 rest missing, bar 80's B♭1 on the trombone's stem -> rest printed, tuba stems down | playability | the tuba's bar did not add up on the page |
| P1.9 | 85-86 | Short score, upper staff | trumpet 1's A4, B♭4, A4 printed a second time beside the winds' chords -> once | playability | read as a cluster or a misprint |

Rejected or conflicting at the merge: none. Considered and turned down by the Forte agent itself:

- Trombone tail G3 -> G♯3 (bars 30/45/60/75, the candidate fix): in-family chord time in A 84.2 -> 91.3 %, but line groups in A 83.7 -> 80.7 % (E F♯ G♯ is whole-tone);
  in bar 75 it meets the tuba's G2 and spoils the G bass that leads to B's opening C; F♯ G A already steps into the next pass. Zach set the bar ("fis2 r4 g4").
- One-note fixes that raise the chord census but weaken the line: trumpet 1 bar 74 B♭4 -> A4 (loses A A♯ B), trombone bar 82 E♭3 -> D3 (stalls C D E♭),
  tuba bar 85 A1 -> A♭1 (breaks A B♭ C), trombone bar 87 G3 -> A♭3 (loses A7♭9's seventh).
- The winds' tune D4 -> C♯4 (bars 37/41/52/56/71) and tuba bar 90 A2 -> A♭2: these lower the chord share (to 83.9 % in A, 41.5 % in B).
- Dynamics and articulation: neither of Spencer's files has any; marks would be ours.

## Cycle 2

Accepted (page and notation only: the MIDI is identical):

| Id | Bar | Part | Before -> after | Agent | Reason |
|---|---|---|---|---|---|
| P2.1 | 43 | Alto, Winds, short score, the A3 cue on the trumpet pages | D4 with a forced natural -> no sign | playability | nothing printed before it has a D♭ any more. **Overrides a ruling**: Zach, Dec 24, "cautionary natural, after the body's last bar has d-flat'"; his own later build took that D♭ out. (The older one-page layout, `-score.ily`, still prints the D♭; the D reads correctly there without the sign.) |
| P2.2 | 82, beat 4 | Trombone; short score | D♯3 -> E♭3, same pitch | playability | the line reads C D E♭, as the trumpets' bar 78 does |
| P2.3 | 91-94, 99-102 | C chords 1 and 3: clarinet, trumpet 2, Trumpets, Winds, both score layouts | G♯3 -> A♭3, same pitch (clarinet and trumpet 2 read B♭3, not A♯3) | playability | a held, exposed A♯3 for young players; the chord is B♭ F A♭ |
| P2.4 | 7-8 of a pass | Percussion page | line breaks after bar 7 -> after bar 8 | playability | the 4-bar loop is no longer split |

The Forte agent proposed no change. Rejected or conflicting at the merge: none. Considered and turned down by the Forte agent, which moved every
pitch by 1 and 2 semitones through the census (share gained in the section's chords):

- Clarinet and trumpet 2 bars 45/60/75 B4 -> B♭4 (A +7.3 points): loses the leading tone to B's C5; Zach's own notes. Alto, the same place, A4 -> B♭4 (+6.9): a semitone against B4.
- Trombone bars 29/44/59/74 E3 -> F3 (A +5.7): breaks D E F♯ G and holds F3 under F♯4.
- Bar 87's held chord, B♭ or C♯ moved (B +6.5 to +10.1): takes the flat ninth or the third out of A7♭9. Trombone bar 85 D3 -> C3 (+5.9): stalls the climb.
- Bar 84 beat 4 F -> G (+3.7): flattens the rise. Bar 90 D or A moved (+3.7): loses the Dsus arrival.

## Cycle 3

Accepted (page only: the MIDI is identical):

| Id | Bar | Part | Before -> after | Agent | Reason |
|---|---|---|---|---|---|
| F3.1 | 61-75 | Winds page, A5 | "A3–5, 3×" with A3's music for every pass -> "A3–4, 2×", then an A5 line of its own with the clarinet's real notes: times 1 and 2 rests / C E F, G D C -> A4 A4, A4 A4, C♯5 B♭4 A4; time 3's bar 71 A4 B♭4 A4 -> C♯5 B♭4 A4 | forte | the page disagreed with the clarinet's own part and the MIDI (Zach, Dec 25: the clarinet plays "exactly what trumpet 2 plays") |
| P3.1 | A body, bars 1-3 | One-page score, winds' chords | the old chords (G4 G4, G♯4 G♯4, A4 B4 C♯5 on top) -> time 3 as played, everyone in (C4 A4 A5 twice; E4 A4 A5, F4 A4 A5; G4 A4 A5, D4 B♭4 B♭5, C4 A4 A5) | playability | that top line is a flute line no part has played since Dec 25. **May touch a ruling**: Zach, Dec 25, "written as chords in the short sheet": they are still chords, but he did not rule on which pitches. Undo: `\winds-body` in `spencer-winds-tpt-print` |
| P3.2 | 85-86 | One-page score, upper staff | trumpet 1's notes a second time beside the winds' chords -> single chords | playability | as P1.9, which only reached the two-page score |

Rejected or conflicting at the merge: none. Considered and not proposed:

- Alto, A5 time 2 (bars 65-67): times 1 and 2 of A5 are the same in every pitched part, so the tune sounds only in time 3. Giving the alto the tune in time 2 would
  restore the build, but it changes Spencer's build, which Zach took: a question for Zach.
- Flute in C an octave up (it is in unison with trumpet 1): taste.
- One-page score: the grey "C" watermark runs off the foot of the page; the alto and clarinet unison F♯4 prints as two heads. Left for Zach's eye.

## Cycle 4

Accepted (page only: the MIDI is identical):

| Id | Bar | Part | Before -> after | Agent | Reason |
|---|---|---|---|---|---|
| P4.1 | 46-60 | Trumpets page, trumpet 2's A4 | 15 bars on one line -> two lines; the gap between the two trumpet staves slightly smaller (12/4 -> 11/3) to stay on one page | playability | as P1.5, which missed this page. The page is now nearly full |

The Forte agent proposed no change. Rejected or conflicting at the merge: none. Considered and turned down:

- Forte, pairs of notes changed together in the A tails and in B (the best of 672 that pass the census): winds F♯ -> E with clarinet and trumpet 2 B4 -> B♭4 (A +10.2 points),
  bar 87 B♭ -> C with the tuba's A1 -> A♭1 or G1 (B +11.9), trombone bars 84-85 C3 D3 -> B♭2 E3 (+10.6). Each takes away a leading tone, A7♭9's flat ninth and root, or the climb.
- Playability: trumpet 1's written A♯4 in C chord 2 -> B♭4: easier alone, but it would sit over trumpet 2's B natural in a chord spelled A E G♯.

## Cycle 5

Both agents: no change. Nothing to merge, so the scorer was not run. Considered and turned down:

- Forte, pairs of notes in the A bodies (191 pass the census, the best +3.8 points): the 30 best all move the trombone's A in bar 1 or 2 of the loop, Zach's own body and the section's ground.
- Forte, clarinet and trumpet 2 bars 45/60/75 B4 -> C5: chords in A 84 -> 91 %, lines 83.7 -> 80.5 %; loses the leading tone, and Zach cut that C himself on Dec 26.
  The flute a semitone lower there: chords fall to 81-82 %, and it undoes Spencer's chords.
- Playability: the trombone's "A2–4, 3×", trumpet 1's A♯4 in C and the unison F♯4 heads, all already logged above.
