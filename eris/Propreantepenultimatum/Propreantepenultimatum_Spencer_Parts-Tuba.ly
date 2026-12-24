\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% tuba B: the cue, a line break, then Spencer's bars 11-16 as a 3x loop (bar 11
% and the first half of 12), ending 1-2 the 2/4 bar, ending 3 bar 16's closing figure
tubaB = #(let ((bars (source-bars spencer-tuba-B)))
  #{ \cueTptB \spencer-tuba-B \break
     \repeat volta 3 { \dbl { $(list-ref bars 3) $(list-ref bars 4) } }
     \alternative {
       \volta 1,2 { \once \override Score.VoltaBracket.text = \markup \number "1.–2." \dbl $(list-ref bars 5) }
       \volta 3 { \dbl $(list-ref bars 11) } } #})
% tuba A: a5 only, so A is played once
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \score { \new Staff { \clef bass \key d \minor \bpm \tempo 2 = 100 \markA \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \bpm \tempo 2 = 100 \markB \tubaB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \key d \minor \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
