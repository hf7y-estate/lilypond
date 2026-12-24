\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Ww.ly: the winds part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% ---- Winds: one part for all three players --------------------------------
% A in 6/8 on three staves (Ww 3 top, Ww 1 bottom: the chord's notes), its entry
% pass written out from winds-entries, then the later passes as a repeat. B and C
% as chords on one staff, C folded into the short score's repeats.
#(define winds-later-passes (cdr (a-passes 'winds)))
% Ww 3's repeat counts are added by \counted round it
wwStaffA = #(define-music-function (p) (integer?)
  (let ((body (windsPlayer p winds-body))
        (tail (windsPlayer p #{ \keepWithTag #'part \windsTail #})))
    #{ \time 6/8
       $(make-sequential-music
          (map (lambda (k) (if (memv k (assoc-get p winds-entries)) (ly:music-deep-copy body) #{ R2.*2 #}))
               '(1 2 3)))
       $(ly:music-deep-copy tail) \bar "||" \time 6/8
       \repeat volta #(length winds-later-passes) { \repeat volta 3 $body $tail } #}))
\book { \paper { \partPaper } \header { instrument = "Winds" }
  \score { <<
      \new Staff \with { instrumentName = "Ww 3" }
        { \clef treble \key d \minor \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
          \mark \markup \box \bold "A" \counted \wwStaffA 3 }
      \new Staff \with { instrumentName = "Ww 2" } { \clef treble \key d \minor \wwStaffA 2 }
      \new Staff \with { instrumentName = "Ww 1" } { \clef treble \key d \minor \wwStaffA 1 }
    >> \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \key d \minor \tempo 2 = 100 \mark \markup \box \bold "B" \B-winds \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \key d \minor \time 2/2 \mark \markup \box \bold "C"
      \cFold #(list spencer-tpt-two-C spencer-tpt-one-C) \bar "|." }
    \layout { \partLayoutTied } }
}
