# Editing offline

Everything runs locally: LilyPond, FluidSynth (FluidR3_GM sound font) and VLC. No network needed.

```sh
cd ~/Documents/Projects/lilypond/eris/Propreantepenultimatum
./spencer.sh watch C     # rebuild + replay from C every time you save the .ly
```

1. Open `Propreantepenultimatum_Spencer.ly` in your editor, and `Propreantepenultimatum_Spencer.pdf` in Evince (it reloads by itself).
2. Run `./spencer.sh watch FROM` in a terminal. Each save: engrave (about 17 s; it also writes the 46-page full score), render audio (about 4 s), play from FROM. Ctrl-C stops it and the playback.
3. Errors print in the terminal with line numbers; the full log is `~/.cache/eris-render/lilypond.log`.

| Command | Does |
|---|---|
| `./spencer.sh build` | PDF, full-score PDF, MIDI only |
| `./spencer.sh play [FROM]` | build, render, play once |
| `./spencer.sh watch [FROM]` | rebuild and replay on every save |
| `./spencer.sh mp3` | build and write `Propreantepenultimatum_Spencer.mp3` |
| `./spencer.sh bars` | the sections with their full-score bars and start times |

FROM is a section (`a1`–`a5` for the first A's passes, `B`, `A2nd`, `B2nd`, `C`, `Alast`), a full-score bar (`b120`) or seconds (`95`). The section table in `spencer.sh` assumes the form A A B A B C A; change it there if the form changes.

## Where things are in the .ly

- Each part's music: `spencer-<part>-A`, `-B`, `-C` (parts: `tpt-one`, `tpt-two`, `tbn`, `tuba`, `cym`, `snare`, `kick`; winds `spencer-winds-*`). Written in Spencer's 4/4 values; `\cut` doubles them into 2/2.
- Who plays in which pass: the `through-<part>` lines (`\tacetA` = rests for one pass).
- The form: the `form-<part>` lines and `spencer-form`.
- The printed page: `spencerPrintA`, `spencerPrintB`, `spencerPrintC` (the MIDI ignores them).

## Audio

It plays on the default output: the headset when it is connected. If it plays in mono and sounds thin, the headset is in call mode; switch it to "High Fidelity Playback (A2DP)" in Sound settings, or:

```sh
pactl set-card-profile bluez_card.41_42_D9_3D_BE_82 a2dp-sink
```

## Saving work

Commit locally on a branch (`git switch -c <name>`, `git commit -a`); push and open the PR when you are back online.
