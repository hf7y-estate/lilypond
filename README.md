# lilypond

LilyPond scores and sketches by Z.V. Pine. Each `.ly` file or folder is a piece;
`template.ly` starts a new one and `z/` holds the shared includes (noteheads, beams,
glissandos, time signatures). `archive/` is older work.

`muertos/` is the mellophone songbook for the Día de los Muertos band, published at
<https://hf7y.com/ddlm/>:

```bash
muertos/build.sh OUT     # engrave the cards into the folder OUT (LilyPond 2.24 and gs)
muertos/recheck.sh       # compare the notes with the source PDFs, which are not in this repo
muertos/chords.sh        # compare the chords with the same PDFs
muertos/publish.sh       # both checks, then build, push to the site and read it back
```

`bin/tests/ci.sh` runs the songbook's tests. The ones that engrave skip themselves where
LilyPond is missing.
