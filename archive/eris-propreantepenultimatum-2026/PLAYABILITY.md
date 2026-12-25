# Propreantepenultimatum (Spencer): playability notes

Instrument-specific problem spots, found by read-only sweeps (a subagent
dumping each part's written pitches from the source). Not yet acted on:
each is a choice for Zach. Bar numbers are per printed section (B 16 bars,
C 8). Re-run after material changes.

## Winds (sweep of Dec 24, against commit 9bb8427)

Every written note is inside `ww-ranges`' comfortable range (no range colour).

Ranked:

1. **All three, C: breath.** Tied whole-note pairs under 2x repeats, 16 bars
   (~38 s at half = 100) with no rest. Fix: breath commas at the repeat ends
   (break the ties), or stagger (e.g. the flute rests the 2nd time of groups 2 and 4).
2. **Clarinet, B bars 2-3 and 11: break and throat tones, exposed.** Bar 2 B4
   to A4 (clarion into throat); bar 3 G#4 (throat, held) F#4 F4; bar 11 A4 B4
   C5 across the break at the top of the rising line from bar 9. Fix: those
   bars an octave down (stays above written G3), or swap with the alto there
   (same concert pitch in B).
3. **Clarinet, A body bar 2 (every time it plays): G#4 throat 8th, then E4 D4
   16ths.** Fix: Ww 2's line an octave up there (G#5 E5 D5), or simplify the 16ths.
4. **Alto, B bar 3: D#5 C#5 C5.** C#5 stuffy and out of tune; octave-key flips
   in quick steps. Fix: avoid C#5 as a held target, or move bars 1-3.
5. **Alto, B bar 1: A5 G5 A5 G5,** near the top of its comfortable range, the
   riskiest high spot for a young alto. Fix: B bars 1-3 an octave down.
6. **Alto and clarinet, B bar 16: repeated 8ths** at 400/min (quarter = 200):
   beginner tonguing limit. Fix: quarters, or leave the figure to the flute.
7. **Flute, B bars 13-16: A5 B-flat5 alternation** at 400/min. Playable
   (thumb B-flat); watch intonation at the top.
8. **Tuning: alto and clarinet in unison** (B, C, the A tail); chalumeau
   clarinet + mid alto drift. Tell the players, or give Ww 2 C an octave up.
9. **Sharp-heavy spellings** for middle school: clarinet C A#3 (B-flat3 reads
   easier), B G#4 F#4 D#4 A#4; alto F#, A#, D#, C#. Fix: respell flats where easier.
10. Alto A tail B4 to D5 across the octave key at 150/min: fine for grade 2-3.

Clean: alto never below F4, no palm keys or low B-flat/B/C; flute nothing in
C4-E4 or above C6; clarinet nothing above C5; A body repeated 8ths easy; no
excessive leaps.

Not verified: slurs/articulation; system numbers on the ASx and Fl pages.

## Brass (sweep of Dec 24, against commit 6b13615)

Positions and fingerings from standard charts; B-flat tuba assumed. No
trombone or tuba range table in the repo: those judgments are general grade
2-3 knowledge.

Ranked:

1. **Tuba, lowest octave at speed.** A body bar 4 (3x): G1 Ab1 G1 G1 Ab1 G1 at
   quarter = 200; A bars 1-3 B-flat1 8th to A1; B bar 16 G1 A1 G1 repeated.
   Sharp low valve combinations, slow to speak; on an E-flat tuba or 3-valve
   sousaphone G1-A1 are pedal-region. Fix: the lower player plays only the
   long notes in the 8th bars (or drops the Ab1), mark 4th valve / lip down
   for G1, or those 8th passages up an octave. Check what tubas the band has.
2. **All brass, B into C, and C itself: no breath.** Every part's last B bar
   is full into C; C is tied whole pairs under 2x repeats (~19 s brass, no
   rest; tuba worst). Fix: cut the last 8th pair of B to a rest; end each
   tied pair early (8th + 8th rest) at the repeat; stagger breaths.
3. **Trombone lead glissando E3 to G#3.** A true slide gliss only on one
   partial: E3 in 7th (4th partial) up to G#3 in 3rd. From E3 in 2nd it can't
   reach. 7th is a long reach for small arms. Fix: mark "E in 7th", or start
   the gliss at the F#3 (5th) only.
4. **Trombone A5 8va: E4 F#4 G#4** above the usual grade 2-3 ceiling (~F4);
   the E4-F#4 slur skips a partial (2nd to 5th). Fix: 8va only through D4,
   tongue E4-F#4, or split 1 up / 2 down.
5. **Trombone, A tail E3 to F#3 slur** (3 positions out, partial change):
   will smear. Tongue it. (Other slide moves in A and B are fine.)
6. **Trumpet 2, A5 body bar 2: E-flat5 C5 B4** (8th, 16ths), the orange
   note, a partial change on 16ths. Fix: that figure an octave down, or
   8th-8th-8th.
7. **Trumpets, low valve tuning and one slur.** D4 (1-3, sharp): T1 B bar 9,
   T1/T2 B bar 4 triplet E4 D4 C4, T2 A4 tail. D#4 (2-3, sharp) held 3+ bars
   by T2 in B bars 13-15 against T1's C5. T1 A5 tail C5 slurred to C#5 (4th to
   5th partial, 1-2): a young player will crack it. Fix: tongue it, change the
   line, mark 3rd-slide for D4/E-flat4.
8. **Repeated-note tonguing:** T2 B bar 16 E4 8th pairs at 400/min, the edge of
   single tongue for beginners.
9. **Tuning:** T1/T2 in unison in B bars 2-4; an octave stack on A in B bars
   5-8 (T1/T2 A3, trombone A2, tuba A1); A5's semitone clashes between the
   trumpets need the 2/2 and 6/8 beats lined up.
10. **Sharp spellings:** A#4, A#3, D#4, G#4, F#4, C#5 (B-flat, E-flat,
   A-flat, D-flat in function); T2's C is eight bars of A#3. Optionally respell flats.

Clean: T1 all in range (B-flat3-D5); trumpet lows never below A#3/B3;
trumpets have a rest every 2 bars in A; trombone endurance fine apart from
A5; tuba A upper line comfortable; no B hold longer than a whole note.

Not verified: system/page positions (pitches from the dump, not the PDFs).
