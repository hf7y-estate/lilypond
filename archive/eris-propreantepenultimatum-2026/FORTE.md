# Forte set-class pass (Dec 24)

Set-class analysis of the chart (sounding pitch, from the MIDI at f6f2f58/7da7c11), with Zach's decisions on its proposals. The analysis report follows below; the source for each change is `-music.ily` unless noted. Written = the `\concert` source (sounds a fourth lower).

## Changes made (Zach, Dec 24)

| # | Where | Concert before → after | Source edit | Zach |
|---|---|---|---|---|
| 1 | Trombone, A bar 13, last note (so also the trombone solo) | C♯3 → A2 | `spencer-tbn-A`: `fis8` → `d8` | okay |
| 2 | Ww 2, A bar 12, 2nd eighth (so also the winds' solo) | B♭4 → A4 | `windsTail`: `\wb bes'` → `\wb a'` | okay |
| 3 | Ww 3 and trumpet 1, C chord 2 | A4 → G♯4 (proposed G4) | `C-winds` `<d' d''>` → `<d' cis''>`; `spencer-tpt-one-C` `d''` → `cis''`; `-score.ily` short score C the same | "g sharp/a flat" |
| 4 | Trombone, C chord 4 | D3 → C3 | `spencer-tbn-C`: `g1` → `f1`; `-score.ily` `<f, g>` → `<f, f>` | okay |
| 5 | Ww 3, A body bar 2, 3rd eighth | A4 → G♯4 (Ww 3 now gis gis) | `winds-body`: `<a f' a'>` → `<a f' gis'>` | "okay as gis" |
| 6 | Ww 2, A bar 11, 3rd eighth | chord F♯4 F4 F♯5 → F♯4 A4 F♯5 (proposed Ww 2 E4) | `windsTail`: `\wb f'` → `\wb a'` | "change the chord to <fis a fis'>" |

## Zach's ideas, audited by the same Forte pass (Dec 24)

| # | Where | Concert before → after | Source edit | Audit |
|---|---|---|---|---|
| Z1 | Winds, bar 75 (B, Spencer's bar 14 first half) | g'4. a'8 r4 bes'4 → g'4. <f' g' a'>8 r4 <f' gis' bes'>4 | `spencer-tpt-two-B-two` bar 14: `c''8. <bes' c'' d''>16 r8 <bes' cis'' ees''>8` | fits, mild: verticals 4-20 → 5-27, 4-22 → 5-34 (supersets); chord 2 = 3-7, C chord 1's set; F-collection fit of bar 75 100% → 95.5% |
| Z2 | Trombone, bar 79 (B, Spencer's bar 16 first half) | aes4 → gis4 (respelled, same pitch) | `spencer-tbn-B-two-low`: `des8` → `cis8` | no pitch change; G♯ suits (resolves up to A, matches Z1's gis) |
| Z3 | Trombone, A bar 13 (solo bar 4), every A pass | A2 → G2, then E2, then E3 mid-staff (Zach, Dec 24) | `spencer-tbn-A`: `d8` → `c8` → `a,8` → `a8` | neutral on verticals (A3/A4 bar 13 3-3 → 3-4); undoes the trombone's shared 5-24 phrase (now 5-9) |
| Z4 | Ww 2 tail (the clarinet solo), bars 10-13 | bes a g \| a g a \| g a b \| c → bes a g \| a g fis \| g a b16 c~ \| c4. (supersedes 6's a') | `windsTail` Ww 2: bar 11 `\wb fis'`, bar 12 `\wb b'16 \wb c''~` | not audited |

Notes:
- 3: the winds pages print the trumpets' C (`cFold` of `spencer-tpt-two-C`, `spencer-tpt-one-C`), so trumpet 1 changed with Ww 3: they are one line.
- 6: Zach's `<fis a fis'>` taken in the chord's own register (Ww 1 fis', Ww 2 a', Ww 3 fis''). Ww 2's tail is now B♭ A G | A G A | G A B | C, so its 6-9 set (Spencer's trumpet 1 bars 5-8) is gone, as the analysis said for its own version of 6.
- 3 and 6 differ from the proposals; their actual results are in the audit below (3: C chord 2 {A E} → 3-4 {A E Ab}, so C is 3-7 plus 3-4; 6: Ww 2's phrase 6-9 → 5-2, the winds' only ic1 clash gone).

## Analysis report (agent, sonnet; 238k tokens)

# Forte-style pitch-class analysis, Propreantepenultimatum (concert pitch, HEAD 7da7c11)

Read-only; nothing in the repo was edited. Scratch: this directory (midi.py, pcs.py, an.py, run1-9.py, t1-t6.py, trial.py, search.py; outputs run2.txt, run6.txt, xml.txt).

## Method
- Pitches: `lilypond -I .. -o SCRATCH Propreantepenultimatum_Spencer.ly` -> o.midi (one track per staff, sounding pitch; \concert is a plain -5 semitone transposition, verified against the xml: Spencer's D -> A). Parsed with a small MIDI parser. Time in quarter notes: A pass k starts at 52(k-1); A=260q (5 x 13 bars of 4q), B = 260..318 (58q, bar 69 is the 2/4 bar), C = 318..382 (4 chords x 16q; the printed 2x repeat is not in the MIDI).
- Set classes: C=0, Forte numbers/prime forms from a Forte table I typed in for cardinality 3-7 (validated: 12/29/38/50/38 distinct classes, no collisions); 8-9 by complement (same Forte number), their prime forms are packed-left, may differ from Forte's printed form in a few cases. ICVs computed. T/I relations by brute force over 24 operations.
- Vertical sonorities: at every attack point of any pitched part, the pitch-class set of everything sounding (held notes included); consecutive identical sets merged; set classes of 3+ pcs weighted by duration. Dyads/unisons noted but not counted as "set classes".
- Previous states: `git archive` of 60c867f, 148f9e9, f6f2f58, 9bb8427 into scratch, rendered the same way. Original: propreantepenultimatum.xml, pitches -5 semitones.
- NOT analysed / could not verify: drums; trombone lead and windsLead (not in MIDI); tuba's octave doubling collapses in pc-space; A1-A4 have no tuba/Tpt1 (Tpt1 and tuba enter in A5), so full verticals exist only in A5; A3/A4 differ only by Tpt2. I did not audition anything. Spencer's xml has no winds (the old winds lines are his trumpet melody).

## 1. Within parts (A5 = fullest pass; pc sets identical on every pass a player plays)
Segmentation: A body = bars 1-3 (rep 3 of the 3x, where all winds have entered; per-player content is the same on each rep), A phrase = bars 10-13, B = Spencer's 2-bar blocks B1 66-69 (0-14q), B2 70-72 (14-26, low block), B3 73-76 (26-42, melody), B4 77-80 (42-58, low block); C whole.

| part | A body | A phrase | B1 | B2 | B3 | B4 | C |
|---|---|---|---|---|---|---|---|
| Ww1 | 3-3 {A Bb Db} | 5-24 {A D E F# Ab} | 8-27 | A pedal | 7-27 {A Bb C Db D F G} | {Db D} | 3-1 {A Bb Ab} |
| Ww2 | 5-9 {C D E F F#} | 6-9 {A Bb B C F G} | 8-27 | A | 7-27 | {Db D} | 3-1 |
| Ww3 | 5-9 {A B Db G Ab} | 5-24 {A D E F# Ab} | 8-27 | A | 7-27 | {A Bb} | 3-2 {A Bb G} |
| Tpt2 | 3-3 | 5-24 | 8-27 | A | 7-27 | {Db D} | 3-1 |
| Tpt1 | 3-1 {A Bb Ab} | 3-1 {A Bb B} | 8-27 | A | 7-27 | {A Bb} | 3-2 |
| Tbn | 4-2 {A B C Db} | 5-24 {Db D E F# Ab} | tacet | 5-Z12 {A Bb C D Eb} | 5-Z36 {A C D Eb E} | 8-22 | 3-2 {D E F} |
| Tuba | 3-2 {A Bb G} | 4-1 {G Ab A Bb} | tacet | 4-2 {A Bb C Ab} | 4-2 | 5-2 | 3-2 {A Bb C} |

Recurring cells / relations
- Chromatic "A-Bb + x" trichords dominate melodically (3-1, 3-2, 3-3: Ww1/Tpt2 x=Db, Tpt1 x=Ab, tuba x=G). Melodic-trichord census: Tpt1 A = 12x 3-1; tuba A 10x 3-2; B lines 3-2 (10 of ~16 for the winds).
- Ww2 and Ww3 bodies are the same set class 5-9 and exactly T1I of each other (x -> 1-x) as sets, not as ordered lines (bar 2 runs the opposite way; bar 3 is one note off: Ww3 A B Db vs the image G B Db).
- A phrase: Ww1 = Ww3 = Tpt2 are the identical set (5-24, octave doubling); the trombone is 5-24 too, T10I (it has Db where Ww1 has A). Ww2's phrase 6-9 is exactly Spencer's original trumpet-1 bars 5-8 set (T0).
- Tpt1 body {A Bb Ab} -> phrase {A Bb B}: exact T1 (3-1).
- Trombone B2 5-Z12 and B3 5-Z36 are Z-related (same ICV 222121); tuba B2 and B3 are the same 4-2 as the A-body trombone 4-2 (T9I).
- Winds' body chords (3-voice, per attack): bar 1 {A C G} 3-7 x2; bar 2 {A E Ab} 3-3, {A F} (dyad); bar 3 {Db F# A} 3-11, {Bb D B} 3-3, {A C Db} 3-3. So 3-3 (014) is the winds' own chord class (4 of 7), 3-7 the bar-1 spine.
- Phrase winds are almost all two-voice (dyads): ic sequence between Ww1/Ww3 and Ww2: 5,3,3,1,4,2,3,4; the only ic1 is bar 11 beat 3 (Ww1/Ww3 F# vs Ww2 F).
- B1 is unison/octave (one line C Bb C Bb A G F# E Eb D C Bb, 8-27; Tpt2 differs only in bars 66-67: G G A).

## 2. Within sections: verticals (3+ pcs, duration weighted)
- A5 body (rep 3): 3-7 2.7q, 5-5 1.3, 5-19 1.3, 3-4 1.3, 3-1 0.8, 4-Z15 0.7, 4-2, 6-Z10. Aggregate 11-1 for whole A5 (all but Eb). A3/A4 body: 3-7 2.7, 4-14 1.3 {A B E Ab}, 4-18 1.3 {A C Db F#}, 3-3 0.7.
- A5 phrase: 3-4 2.7, 4-4 2.0, 5-6 1.5, 4-13 1.3, 4-7 1.3, 3-5 1.3, 3-6 1.0, 4-5 0.8, 4-2, 3-3: ten classes, no dominant one; bar 13 = 4-4 {A C G Ab}, 3-6 {Bb C Ab}, 5-6 {A C Db G Ab}. A3/A4 phrase: 3-4 2.0, 3-1 1.3, 3-2 0.3 (mostly dyads).
- B1 dyads only. B2 3-4 {A Bb D} 1.5, 3-10 1.0. B3: 4-20 3.5 ({A Bb D F}, {A C E F}), 3-7 2.0 ({A C D}), 5-29 2.0, 3-9 1.5, 3-3, 3-11, 4-22. B4: 3-9 3.0 ({A D G}), 4-12 2.0, 3-10 2.0, 4-19 2.0, 4-Z15 2.0, 4-3 1.5.
- C: 3-7 32q ({Bb F Ab} x2), dyad {A E} 16q, 4-22 16q ({Bb C D G}). Aggregate 8-22.
- Trichord content of verticals (all 3-subsets): A body 3-7 34%, 3-4 17%, 3-1 14%; A phrase 3-4 35%, 3-3 17%, 3-5 17%; B3 3-11 27%, 3-7 22%, 3-9 18%; B4 3-9 21%, 3-10 19%; C 3-7 75%.
- Aggregates per phrase: A body 11-1 ({A Bb B C Db D E F F# G Ab}); A phrase 11-1 (same); A5 body rep 1 (Ww1 only) 7-1; B 11-1 (adds Eb, lacks B natural); B1 8-27; B3 7-27; B4 9-11; C 8-22 {A Bb C D E F G Ab}.

## 3. Across sections
- Invariants: A is in every segment; the A-Bb semitone is in every part's A, B and C except trombone C. Intersection of the A, B and C aggregates = {A Bb C D E F G Ab} = 8-22 = C's whole content. So C is the common core: 7-35 (A Phrygian = F-major collection {A Bb C D E F G}) + Ab. A-only pitch class: B natural. B-only: Eb (Spencer's trombone/trumpets).
- Not A natural minor 7-35 (T0) but its neighbour: weight inside diatonic collections: A5 body F-major/A-Phrygian 83% vs A minor 78%; A5 phrase 67% F, 60% A minor (A major / G major collections 67-69%: the tail is A-major-ish, F# and G#); B 82% F (B2 96%); C 79% F vs 46% A minor. Outsiders from A minor: Bb (pervasive 8-30%), Db, Ab, F#, Eb.
- The A tail 5-24 {D E F# Ab A} is a subset of A major (7-35 T9), not of A minor; it embeds in 7-35 only at T3 and T1I.
- Exact set reuse: C's Ww1/Ww2/Tpt2 pitch set {A Bb Ab} = A's Tpt1 body set (T0); C's Ww3/Tpt1 {A Bb G} = A's tuba body set (T0); C tuba {A Bb C} and tbn {D E F} are 3-2 (T7I, T5) of it. C chord 1 and the A winds' bar-1 chord are both 3-7 (T5I).
- Identical vertical sets in two sections: {A Bb Db G} 4-12 (A5 body rep 1 bar 3 beat 4 and B4 bar 77 downbeat); {A Bb D} 3-4 (A phrase, B2, B4); {A D G} 3-9 (B3, B4); 3-7 in A body, B3, C; 3-4 in A body, A phrase, B2, B4.
- A -> B T/I table (part level): 3-1 Tpt1 A ~ C Ww (T1); 4-2 Tbn A body ~ Tuba B2/B3 (T9I); Ww2/Ww3 A body 5-9 embeds only twice in B4 aggregate; A cells 3-3/3-1/3-2 embed in B1's 8-27 6/2/6 ways, in B4's 9-11 10/6/8 ways, in C's 8-22 4/4/6 ways.
- Z-relations among part segments: only Tbn B2/B3 (5-Z12/5-Z36); among verticals 4-Z15 (0146) recurs in A5 body ({A C Db G}) and B4 twice ({Bb Db D Ab}, {A C D Ab}); its Z-mate 4-Z29 never occurs.

## 4. Original (Spencer xml, concert) vs current
- Spencer's A (his 4 parts, bars 1-8) was already chromatic: aggregate bars 1-4 9-7, 5-8 10-1, 1-8 11-1. Per bar: 2-1, 5-10, 5-20, 7-35, 2-1, 5-10, 7-23, 8-16. Parts: Tpt1 bars 1-4 5-23 {C D E F G} (inside A minor), bars 5-8 6-9; Tpt2 3-2 then 8-22; Tbn 5-10 / 6-14; Tuba 3-2 / 5-2. B and C are unchanged from the original (his B sets 9-9 / 9-5 / 10-1 / 9-11, C 3-7, 3-7, dyad, 4-22 by bar: C is {Bb F Ab}, {A E}, {Bb F Ab}, {Bb C D G}).
- Revision history of A5 (sonority time by class, A-minor fit / F-collection fit of weighted pcs):
  - 9bb8427 (pre-restructure): 3-4 5.8, 3-1 3.8, 3-8 3.7 ; 79% / 85%.
  - 60c867f (13-bar A, winds 3/8): 3-4 5.8, 3-1 3.8, 4-13 2.8, 3-7 1.3 ; 76% / 82%. Bar 13 (Spencer's bar 8 beats 3-4 moved in) = 4-13 {A C F# G}, 4-21, 5-19: outliers.
  - 148f9e9 (Ww2 r8 c c|e f|fis d c; flute g g|gis a|a b cis): 3-7 up from 1.3 to 4.0, 5-19 2.3, Ww3 body becomes 5-9 = T1I of Ww2 (toward consistency; away from Ww3 = Spencer's 6-9 melody). Fit unchanged.
  - f6f2f58 (tail: Zach's line + Ww2 descending line): 3-7 4.0 -> 2.7, 3-4 up to 6.7, new 4-4 2.0 and 5-6 1.5, old bar-13 outliers 4-13/4-21/5-19 gone; A-minor fit 76% -> 72%, F-collection 82% -> 78% (F#, G#, Ab). Ww1 7-21 -> 7-30, Ww3 8-14 -> 8-23, Tpt2 7-32 -> 7-30. Toward: four lines share 5-24 (Ww1, Ww3, Tpt2, T10I Tbn), Ww2's phrase back to Spencer's 6-9. Away: from 3-7 (the cross-section spine) and from the F/A-minor collection; the tail introduces the only ic1 clash in the winds (Ww2 F vs F#).
- Bar 13 additions: moved from 4-13/4-21/5-19 (60c867f) to 4-4/3-6/5-6 (now): fewer outlier classes but 4-4 and 3-6 are not B/C classes either.
- Spencer's descending line (Ww2): set 6-9 identical to his own bars 5-8; harmonically it is the source of the 3-4/3-5 clusters against the F#/G# line.

## 5. Proposals (concert pitch; each is a single note, applies to every pass in which that player plays; before/after computed by re-deriving sonorities from the MIDI model)
Prevailing picture used: verticals 3-7 (A bar 1, B3, C), 3-4 (A, B), 3-3 (the winds' chord class), melody 3-1/3-2; tonal ground A Phrygian + Ab, tail A-major.

1. Trombone, A phrase bar 13 (3rd beat, last note), Db3 -> A2 (source: spencer-tbn-A last `fis8` -> `d8`, written). Before: Tbn phrase {Db D E F# Ab} = 5-24 (T10I of Ww1's); bar-13 sonority 5-6 {A C Db G Ab}. After: Tbn phrase = {A D E F# Ab}, identical to Ww1/Ww3/Tpt2 (T0); A5 bar-13 beat 3 sonority 5-6 -> 4-4 {A C G Ab} (the bar's own class; A3: 3-4 {C Db Ab} -> 3-3 {A C Ab}); removes Db from the phrase. Keeps the downward direction; A2 is the body's first note.
2. Ww2, A phrase bar 12 beat 2 (the Bb), Bb4 -> A4 (windsTail `\wb bes'` in bar 12 chord 2 -> `a'`). Before: A5 sonority {Bb B F# G} 4-7 (0145), Ww2 line Bb A G | A G F | G Bb B | C. After: {A B F# G} 4-11 (0135), line ... G A B C (scalar), A5 phrase 4-4 time 2.0 -> 3.0q; Ww2's set stays 6-9 (the first Bb remains), so Spencer's set identity is kept.
3. Ww3, C chord 2 (bars 85-88), A4 -> G4 (C-winds `<d' d''>` -> `<d' c''>`; Tpt1 plays the same A, leave it or change it too). Before {A E} dyad 2-5. After {A E G} 3-7, and C chord 2 becomes exactly T11 of chord 1 ({F Ab Bb} -> {E G A}); Ww3 line Bb G Bb G.
4. Trombone, C chord 4 (bars 93-96), D3 -> C3 (spencer-tbn-C `g1~ g1` -> `f1~ f1`, written). Before {Bb C D G} 4-22; after {Bb C G} 3-7 = exact T2 of chord 1 ({F Ab Bb} -> {G Bb C}). With 3, all four C chords are 3-7 (T0, T11, T0, T2) and C is one class; costs Spencer's 4-22 (still 3-7 inside it). Optional: the trombone line F E F D becomes F E F C.
5. Ww3, A body bar 2, second note A4 -> Ab4 (winds-body `<a f' a'>` -> `<a f' gis'>`; this reverts dd5c20a's `gis gis`, which Zach later changed to `gis a`, so it is his call). Before {A F} dyad (A5 and A3/A4); after {A F Ab} 3-3, so all six chord attacks of bars 2-3 except one are 3-3. Ww3 line G G | Ab Ab | A B Db.
6. Ww2, A phrase bar 11 beat 3, F4 -> E4 (windsTail `\wb f'` -> `e'`; optional). Before: only ic1 in the tail (F vs Ww1/Ww3 F#), A3/A4 {E F F#} 3-1; after {E F#} 2-2 (A3/A4), A5 {Bb E F F#} 4-5 -> {Bb E F#} 3-8, {A Bb E F F#} 5-6 -> {A Bb E F#} 4-Z15. Cost: Ww2's phrase leaves Spencer's 6-9 ({A Bb B C E G} 6-Z40) and, together with 2, the line becomes Bb A G | A G E | G A B | C. Take it only if the semitone clash bothers; otherwise leave Spencer's F.
Combined effect of 1+2(+6) in A5 phrase: A-minor weight 60% -> 63%, F-collection 67% -> 68%; A3 phrase classes 3-4/3-1/3-2 -> 3-3/3-2 (with 6).
Combined effect of 3+4: C vertical classes {3-7, 4-22} -> {3-7} only.

Considered and rejected (so you do not retry them)
- Tbn body bar 2 B2 -> Bb2 (restores Spencer): fixes the B/Bb clash against Tpt1/tuba in A5 (3-1 time 2.2 -> 0) but turns the A3/A4 sonority {A B E Ab} 4-14 into {A Bb E Ab} 4-5 (0126): net worse.
- Tbn B3 bar 76 Eb3 -> D3: 5-29 -> 5-27 but destroys the Z-related 5-Z12/5-Z36 pair of the trombone's blocks (Spencer's).
- Ww3 A bar 3 first note A -> G (would make bar 3 an exact T1I image of Ww2's F# D C): turns the F# minor triad (3-11) into 3-5; not worth it.
- Tpt1 phrase Bb -> B: makes {A B E G} 4-22 but gives a repeated B and kills Spencer's Bb-B slide.
- Tuba bar 3 G -> F#: would turn the A5 outlier 5-19 into 4-18 but F#1 is below the tuba's stated lowest note.

## Caveats
- "Rationalizing" here means moving toward the classes already prevailing (3-7/3-4/3-3, the shared 5-24, T/I exactness); A5's tutti verticals are inherently cluster-heavy (Bb against A, B natural against Bb), and some of that is Spencer's. Items 5 and 6 undo Zach's explicit choices.
- Segmentation of B (Spencer's 2-bar blocks, including the 2/4 bar 69 in B1) is mine; B2/B3's sets for the winds are mostly the held A pedal, so their per-part set classes are trivial.
- Sonorities include sustained notes, so a single held tone colours several attacks.


## Audit of Zach's ideas (agent, sonnet/medium)

# Forte audit 2: Z1, Z2, Z3 (and earlier changes 3, 6), concert pitch

Read-only; nothing in the repo edited. Nothing auditioned. Method as before: `lilypond -I ..` render of 64a4f54 and 41a4d97 (git archive under `rev/`), MIDI parsed for sounding pitch, duration-weighted verticals (sonorities of 3+ pcs, held notes included), segments A body/A phrase/B1-B4/C. Scripts: `audit2.py`, `helpers2.py`, `run_a2..a7.py` in this folder. For changes 3 and 6 the "before" is the f6f2f58 render (already in `rev/`, before the six changes).

Whole-piece MIDI diff 64a4f54 -> 41a4d97 (every pitched part, note by note): only Ww1 @295.5 A4->F4, @297 Bb4->F4; Ww2 @295.5 A4->G4, @297 Bb4->Ab4; Tbn A2->G2 at 102/154/206/258 (A2-A5 bar 13). Nothing else changed: Ww3, Tpt1, Tpt2, tuba untouched; the trombone bar-79 note is the same MIDI pitch (Z2). Ww3 is the flute, an octave up in B (A5/Bb5), as stated. Q positions: B3 = 286-302, bar 75 = 294-298 (chord 1 at 295.5, chord 2 at 297).

## Z1 Winds bar 75 (B3), chords F G A then F G# Bb

Per part (B3 set): Ww1 7-27 {A Bb C Db D F G} -> 7-27 (F was already in it); Ww2 7-27 -> 8-14 {+Ab}; Ww3 unchanged 7-27 (still A Bb line, top voice). Tpt1, Tpt2 7-27 unchanged. So the winds' shared B3 7-27 is now broken only by Ww2, which gets 8-14 (a superset).

Verticals (bar 75 changes; others identical; Tbn D3 held, tuba Bb1 then C2, Tpt2 F4, Tpt1 A4/Bb4):

| t (q) | dur | before | after |
|---|---|---|---|
| 294.0 | 1.5 | {A D G} 3-9 | same |
| 295.5 | 1.5 | {A Bb D F} 4-20 | {A Bb D F G} 5-27 (contains 4-20) |
| 297.0 | 1.0 | {Bb C D F} 4-22 | {Bb C D F Ab} 5-34 (contains 4-22) |

Chord-only trichords (Ww1-3): {F G A} 3-6; {F Ab Bb} 3-7. The second is the exact set of C chord 1 ({Bb F Ab}, T0), and 3-7 is the spine class (A bar 1, B3, C).

Section aggregates: B3 10-1 -> 10-1 (Ab was already there via the tuba); whole B 11-1 -> 11-1. Section class time: B3 4-20 3.5q -> 2.0q (the B3 dominant class), 4-22 1.0q gone, new 5-27 1.5q, 5-34 1.0q; 3-7 2.0, 5-29 2.0, 3-9 1.5, 3-3, 3-11 unchanged. Bar 75 alone aggregate 6-32 {A Bb C D F G} -> 7-23 {+Ab}.

Collection fit (voice-time weighted): bar 75 F-collection 100% -> 95.5%, A-minor 79.5% -> 84.1% (A, Bb to F, G, Ab); B3 88.5 -> 87.5 F; whole B 82.1 -> 81.8 F. Negligible at section level.

Direction: slightly toward (3-7 chord = C chord 1; new classes are strict supersets of the old ones; Ab is already in C's core 8-22 and in B3 via the tuba; the G#->A resolution in bar 76 is Ww2 Ab4 -> A4, clean) and slightly away (loses the F-collection purity of bar 75; 5-27 and 5-34 are not classes found elsewhere; B3's shared 7-27 now has Ww2 as the odd 8-14; new tritone Ab4/D3 and Ab4 vs Tpt1 Bb4/Ww3 Bb5 are only M2). No new ic1 inside the winds' chord (G and Ab are never simultaneous). Verdict: fits; mild, no objection. Spelling note: `<f' gis' bes'>` has an augmented 2nd/diminished 3rd inside the chord (F-G#-Bb); `aes` would read as a plain Bb9-type stack and matches Spencer's own aes in bars 73-74, but G# leads to the A of bar 76. Notational choice only; pitches same.

Alternatives (one note each, relative to HEAD):
| alt | change | chord 1 / chord 2 vertical | notes |
|---|---|---|---|
| Z1-a | Ww2 chord 1 G -> Ab (`<f' aes' a'>`) | {F Ab A} 3-3 (the winds' own chord class; the same set as A body bar 2 after change 5) / unchanged; vertical 5-27 -> 5-Z38 {A Bb D F Ab} 1.5q | keeps the G#; Ab becomes a common tone Ab-Ab in Ww2 then A; F-fit bar 75 93.2%; costs the 5-27 (a Z class replaces it) |
| Z1-b | Ww2 chord 2 Ab -> G (`<f' g' bes'>`) | 5-27 / {Bb C D F G} 5-35 (pentatonic), chord {F G Bb} 3-7 | F-collection 100% again, B3 back to all-7-27, but drops the chromatic G# that is Zach's evident point; use only if he wants the cleanest fit |

## Z2 Trombone bar 79: Ab -> G#

Verified in the MIDI: pitch identical (Ab2 in both renders; trombone notes identical in every pass). So no set class, vertical, aggregate or fit changes at all (B4 classes and aggregate 9-11 identical before/after). The source `cis8` under `\concert` transposes to gis (LilyPond fourth-down: cis -> gis), and naturalize only touches double accidentals, so the page prints G#. I did not open the rendered PDF to see the printed accidental (unverified).
Context: bar 79 trombone is C3 Bb2 Ab2 -> A2 Bb2 A2; against it Tpt1 A4 and Ww3 A5 sound at the Ab2 (vertical {Ab C D A}). G# fits: it is a minor 2nd below A (not an augmented unison, as Ab-A would be), it resolves upward to the A of bar 80, and it matches the gis of Z1's chord 2 (also resolving to A). It costs the stepwise flat descent C-Bb-Ab (Bb->G# is a diminished 3rd). Fine either way; G# is the tidier reading here.

## Z3 Trombone A bar 13 last note: A2 -> G2

Trombone phrase set (A2-A5; same as the solo's notes): 5-24 {A D E F# Ab} -> 5-9 {D E F# G Ab}. The set that equalled Ww1/Ww3/Tpt2's 5-24 (the first-pass reason for A2) is gone; 5-9 has no relation to it (not Z, not T/I). Leap Ab3 -> G2 is a minor 9th (was a major 7th).

Verticals at bar 13 beat 3 (2.0q on the 3/8-era grid; bar 13 last note):
| pass | before | after |
|---|---|---|
| A2 (trombone solo only) | {A} | {G} |
| A3 / A4 (winds, +Tpt2 in A4) | {A C Ab} 3-3, 2.0q | {C G Ab} 3-4, 2.0q |
| A5 (full) | {A C G Ab} 4-4, 1.0q | identical set: Tpt1 A4 and tuba G1/G2 already supply A and G |

Aggregates unchanged (A3 phrase 9-6, A5 11-1). A3 whole: 3-3 5.0q -> 3.0q, 3-4 +2.0q (3-4 and 3-3 are both prevailing classes; a swap). A5: no change in any class. Collection fit unchanged (A3 phrase 61.2/61.2, A5 phrase 68.1/62.8 F/Am; A3 whole and A5 whole unchanged). G2 sounds the same pc as the tuba's G2 in A5 (unison with it).
Direction: neutral on verticals (A5 untouched, A3/A4 3-3 <-> 3-4); away on the part level (loses the shared 5-24 identity the previous proposal bought; replaces it with 5-9). It is toward the F-collection only in the sense that G replaces A (both are in it).

Alternatives (one note, keep final G2; relative to HEAD):
| alt | change | trombone phrase | A5 bar-13 effect | A3/A4 effect |
|---|---|---|---|---|
| Z3-a | Ab3 -> A3 (4th note) | 5-23 {A D E F# G} (diatonic, A-major/D-major fragment) | {A B G Ab} 4-2 splits into {A B G} 3-6 (0.33q) + 4-2 (0.67q), F fit 68.1 -> 69.1 | {A B} 2-2 0.33q, {A B Ab} 3-2 0.67q |
| Z3-b | Ab3 -> G3 | 4-11 {D E F# G} | {A B G Ab} 4-2 -> {A B G} 3-6 (0.33q) | {A B G} 3-6, {B G Ab} 3-3 |
Both remove the trombone's Ab against the winds' Ab (the trombone Ab3 is in the 5-24 core, though). Neither restores 5-24; only reverting to A2 does that.

## Earlier changes, actual results (f6f2f58 -> 64a4f54)

Change 3 (C chord 2, Ww3 + Tpt1 A4 -> G#4, bars 85-88, 16q): vertical {A E} 2-5 -> {A E Ab} 3-4 (16q; the proposal's G would have given 3-7). C classes now 3-7 48q (chords 1, 3, 4) + 3-4 16q; C aggregate 8-22 {A Bb C D E F G Ab} -> 7-11 {A Bb C E F G Ab}; note the loss of D comes from change 4 (D3 -> C3), not 3. Chord 4 is now {Bb C G} 3-7 as proposed. 3-4 is a prevailing A/B class but C is no longer one class; the A-Ab semitone cluster of chord 2 is new in C (A3 pedal under Ab4). The "8-22 common core" is no longer exactly C's content.

Change 6 (Ww2 A bar 11 third eighth, chord F#4 A4 F#5): Ww2 phrase 6-9 {A Bb B C F G} -> 5-2 {A Bb B C G} (line Bb A G A G A G A B C). A3/A4 vertical {E F F#} 3-1 -> {A E F#} 3-7 (1.33q; the spine class, better than the proposed 2-2/3-8); A5: {Bb E F F#} 4-5 (0.83q) and {A Bb E F F#} 5-6 (0.5q) -> both {A Bb E F#} 4-Z15 (1.33q total; 4-Z15 recurs in A5 body and B4). The only ic1 (Ww2 F vs F# in Ww1/Ww3) is gone. Combined with change 2 and Forte 1 the A5 phrase after 64a4f54: 4-4 3.0, 3-4 2.7, 4-13 1.3, 4-11 1.3, 3-5 1.3, 4-Z15 1.3, 3-6 1.0, 3-3 0.7; aggregate 11-1 -> 9-6 {A Bb B C D E F# G Ab} (Db and F gone, a side effect of changes 1, 2, 6 together).
Spencer's 6-9 identity for Ww2 is lost, as FORTE.md notes.

## Could not verify / caveats
- Nothing auditioned. Printed accidental on the part pages not inspected (Z2).
- Vertical classes include held notes of all players, so Z1's 5-27/5-34 are partly the held trombone D3 and tuba Bb1/C2; the winds' chord alone is 3-6 and 3-7.
- Segment time grid: B3 and A phrase boundaries as in the first pass; bar numbers 73-76 / 77-80 assumed from that segmentation (the changed note times match bar 75 and bar 79 beat 4).
- HEAD also changed the winds' solo cue to Ww2's line only (clarinet, `wwSolo`) and its label; that is a part-page change, not in the MIDI, not audited.
- Alternatives were ranked by the same weighted classes only; they are not claimed to sound better.

## Harmony work

Harmonies under the melodies (fitting the players' ranges, more expressive) go through these Forte passes; the separate HANDOFF item waiting on Spencer's rewrite was dropped (Zach, 2026-12-25: "we are already doing this with forte").
