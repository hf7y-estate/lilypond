\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% tuba A: a5 only, so A is played once
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \markA \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \markB \cut \spencer-tuba-B \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
