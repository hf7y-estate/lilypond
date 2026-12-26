\version "2.24.0"
% Propreantepenultimatum_Spencer_Winds-part.ily: one wind player's part, written
% pitch. Set wwPlayer (1 alto sax, 2 clarinet, 3 flute: ww-instruments) first.
#(define ww-inst (assv wwPlayer ww-instruments))
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1)) }
  \header { instrument = #(cadr ww-inst) }
  \cueTromboneSolo #(caddr ww-inst) \wwSolo
  \score { \wwPlayerStaff #wwPlayer { \cutToSix #(if (= wwPlayer 2) clarinetA #{ \mark \wwAMark \counted \wwStaffA #wwPlayer #}) }
    \layout { \partLayoutTied } }
  \score { \wwPlayerStaff #wwPlayer { \sixToCut \mark \markup \box \bold "B" \transpose c #(ww-octave-B wwPlayer) \windsPlayer #wwPlayer \cut $(seam-breaks (source-bars spencer-winds-B-played)) \bar "||" }
    \layout { \partLayoutTied } }
  \score { \wwPlayerStaff #wwPlayer { \time 2/2 \mark \markup \box \bold "C" \wwC #wwPlayer \bar "|." }
    \layout { \partLayoutTied } }
}
