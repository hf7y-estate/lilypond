# Propreantepenultimatum (Spencer)

## Files

| File | What it holds |
|---|---|
| `Propreantepenultimatum_Spencer-music.ily` | All the music, the form, the pass table, the MIDI score. |
| `Propreantepenultimatum_Spencer-score.ily` | The short score's print layout. |
| `Propreantepenultimatum_Spencer.ly` | The one-page short score, the MIDI, and the long score. |
| `Propreantepenultimatum_Spencer_Parts.ily` | What the parts share: paper, layout, helpers. |
| `Propreantepenultimatum_Spencer_Parts-<part>.ly` | One file per part: Ww, Tpt, Tbn, Tuba, Perc. Edit one part, only that PDF rebuilds. |
| `propreantepenultimatum.xml` | Spencer's original. |
| `audio-clips.sh`, `audio-links.py` | The short score with play buttons that link to the clips in Drive. Button positions were placed by hand. |
| `archive/eris-propreantepenultimatum-2025/` (repo root) | The earlier arrangement and the C glissando sketch (issue #40). |

## Commands

| Command | Does |
|---|---|
| `./spencer.sh book` | Short score plus every part, in `_Book.pdf`; rebuilds only the PDFs whose sources changed. Run it after every change: Zach reads this file in evince. |
| `./spencer.sh build` | Short score and MIDI. |
| `./spencer.sh full` | Adds the long score. |
| `./spencer.sh parts` | The parts. |
| `./spencer.sh play [FROM]` | Build, then play. |
| `./spencer.sh watch [FROM]` | Rebuild and replay on every save. |
| `./spencer.sh mp3` | The audio file. |
| `./spencer.sh bars` | Each section's bars and start time. |

## Where things are

- **Form:** `spencerForm` (A B C A B C).
- **Who plays which pass of A:** the table `spencer-a-plays`. The short score's A names (the bold pass numbers), the MIDI, the hidden 6/8 bar lines and the parts all read from it.
- **Who plays which time of the winds' A:** `winds-entries` (Ww 1, + Ww 2, + Ww 3). The staggered entry happens on every pass the winds play; the Winds part prints it once, no repeat. The MIDI still has it on their first pass only.
- **Music values:** written in Spencer's 4/4 note values. `\cut` doubles them into 2/2.
- **B's short bars:** Spencer's half bars (10, 12, 14) are a 2/2 bar and a 2/4 bar, not 3/2. Tuba bar 12 plays F where Spencer has G, so the tuba part's loop shares one ending for its first two times.
- **Trumpets part:** regular notation, B♭ written pitch. The earlier valve-number version is the repo-root utility `trumpet-valves.ily` (example: `trumpet-valves-example.ly`).
- **Leads (Zach, new):** each section has a lead, one player whose solo line signals the section's entry in A. So far only the winds: Ww 3's last three bars of A, printed full size under the trombone's last three bars in the Winds part's A2. Not in the MIDI.
- **B's low blocks:** the trumpets and winds hold Spencer's notes from his bars 11–12 and 15–16 (`spencer-*-B-fill-*`).

## Rules for the parts (Zach)

- One part per section, not per player.
- No counted rests. Waiting is shown by music or by repeats.
- The form reads left to right, as on the short score, with each section printed once.
- Normal staff size. Don't squeeze a part onto half a page.
- No explanatory text of any kind: no legends, no cue lists, no pass numbers, no "1×/2×" entry labels, no "Form:" line. Repeat counts (3×) are fine. Exception (Zach): the Winds part's A shows the snare (A1) and trombone (A2) passes on their own staves, in 2/2 as written, before the winds (A3–5, 3×).
- No cue staves. In particular, never rewrite a drum part into 6/8 rhythm with its note heads unchanged.
- C prints with the short score's repeats.
- A part that plays only some passes of a repeat gets a volta-style bracket over that line with the times it plays ("1, 2, 3.", "5."), as on trumpet 1.

## Open ends

- The short score's B doesn't show the low-block notes yet (trumpets, winds, trombone bars 13-14).
- Spencer has only the score from before PR #91.
- The audio-link buttons and clips date from the PR #90 layout. Re-place the buttons and re-cut the clips. Their timings were never checked by ear.
- Short score page 1 is compressed. The opening repeat sign sits after A's time signatures; `repeatOpenRoom` sets the room.
