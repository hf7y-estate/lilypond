\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Ww.ly: the winds part, concert pitch.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"

% ---- Winds: all three players on one staff, as chords -----------------------
% After the cues (A1 snare, A2 trombone with the winds' solo), A in 3/8 under a repeat
% for the winds' passes (3x), each of the three times written out with the
% players who play it (winds-entries): Ww 1 alone, then + Ww 2, then all. B and C
% as the short score's chords, C folded into its repeats. The players' own
% parts, in their keys: Parts-Fl, Parts-Cl, Parts-ASx.
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1)) }
  \header { instrument = "Winds" }
  \cueTromboneSolo c' \wwSolo
  \score { \new Staff \with { \override Beam.stencil = #beam-rest-stub }
      \restsNearNotes { \clef treble \cutToSix \mark \wwAMark \counted \wwChordsA }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \sixToCut \mark \markup \box \bold "B" \cut $(seam-breaks (source-bars spencer-winds-B-played)) \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \time 2/2 \mark \markup \box \bold "C"
      \cFold #(list spencer-tpt-two-C spencer-tpt-one-C) \bar "|." }
    \layout { \partLayoutTied } }
}
