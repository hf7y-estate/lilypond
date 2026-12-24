\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% tuba B: the cue, then Spencer's bars 11-16 as a 3x loop of bar 11 with the
% bar after it as alternatives (his 12, 14, then 16's closing figure)
tubaB = #(let ((bars (source-bars spencer-tuba-B)))
  #{ \cueTptB \spencer-tuba-B
     \repeat volta 3 { \dbl $(list-ref bars 2) }
     \alternative {
       \volta 1 { \dbl $(list-ref bars 3) }
       \volta 2 { \dbl $(list-ref bars 5) }
       \volta 3 { \dbl $(list-ref bars 7) } } #})
% tuba A: a5 only, so A is played once
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \markA \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \markB \tubaB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
