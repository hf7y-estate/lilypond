# lilypond

LilyPond scores and sketches by Z.V. Pine. Each `.ly` file or folder is a piece;
`template.ly` starts a new one and `z/` holds the shared includes (noteheads, beams,
glissandos, time signatures). `archive/` is older work.

`muertos/` is the mellophone songbook for the Día de los Muertos band, published at
<https://hf7y.com/ddlm/>:

```bash
muertos/build.sh OUT     # engrave the cards into the folder OUT (LilyPond 2.24 and gs)
muertos/chords.sh        # read the chords off the source PDFs (not in this repo)
muertos/publish.sh       # build and push to the site
```
