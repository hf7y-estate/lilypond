\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% tuba B: after the cue (cueTptOneBFlush, which carries the B box), Spencer's bars 11-16 as a 3x loop (bar 11
% and the first half of 12), ending 1-2 the 2/4 bar, ending 3 bar 16's closing figure
tubaB = #(let ((bars (source-bars spencer-tuba-B)))
  #{ \repeat volta 3 { \dbl { $(list-ref bars 3) $(list-ref bars 4) } }
     \alternative {
       \volta 1,2 { \once \override Score.VoltaBracket.text = \markup \number "1.–2." \dbl $(list-ref bars 5) }
       \volta 3 { \dbl $(list-ref bars 11) } } #})
% tuba A: a5 only, so A is played once, after a cue of trumpet 2's A4
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \cueTptTwoA c'
  \score { \new Staff { \clef bass \sixToCut \mark \markup \box \bold "A5" \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \cueTptOneBFlush
  \score { \new Staff { \clef bass \time 2/2 \counted \tubaB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
