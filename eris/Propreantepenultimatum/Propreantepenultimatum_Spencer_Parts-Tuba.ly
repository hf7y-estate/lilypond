\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% tuba B: after the cue (cueTptOneB, which carries the B box), Spencer's bars 11-16
% written out (Dec 24: bar 12 lost its 2/4 bar and 14 is whole, so the old 3x
% loop no longer fits), lines broken at the phrase ends
tubaB = \dbl $(seam-breaks (cdddr (source-bars spencer-tuba-B)))
% tuba A: a5 only, so A is played once, after a cue of trumpet 2's A4
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \cueTptTwoA c'
  \score { \new Staff { \clef bass \sixToCut \mark \markup \box \bold "A5" \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \cueTptOneB
  \score { \new Staff { \clef bass \time 2/2 \counted \tubaB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
