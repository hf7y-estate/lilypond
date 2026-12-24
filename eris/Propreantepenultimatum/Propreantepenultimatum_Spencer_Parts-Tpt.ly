\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tpt.ly: the trumpets part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% ---- Trumpets: one part for both, B-flat, written pitch ---------------------
% (the valve-number version is parked in ../../trumpet-valves.ily)
% A: Trumpet 2 in 6/8 (Ww 1's line) over Trumpet 1 in 2/2, one 6/8 bar over two
% 2/2 bars, under one repeat for the passes trumpet 2 plays; trumpet 1's row has
% a volta bracket for the passes it plays (both from spencer-a-plays). B, C: both.
#(define tpt-a-passes (a-passes 'tptTwo))
% the passes of the A repeat that trumpet 1 plays, as a volta label ("2.")
#(define tpt-one-times
   (string-join (map (lambda (n) (number->string (+ 1 (list-index (lambda (x) (= x n)) tpt-a-passes))))
                     (a-passes 'tptOne)) ", "))
% trumpet 1's bracket over the A repeat, drawn like a volta, labelled with its times
voltaLikeSpanner = \with {
  \override TextSpanner.direction = #UP
  \override TextSpanner.style = #'line
  \override TextSpanner.bound-details.left.text = \markup \bold #(string-append tpt-one-times ".")
  \override TextSpanner.bound-details.left.attach-dir = #LEFT
  \override TextSpanner.bound-details.left-broken.text = ##f
  \override TextSpanner.bound-details.left.stencil-offset = #'(0 . -2)
  \override TextSpanner.bound-details.right.text = \markup \draw-line #'(0 . -2)
  \override TextSpanner.bound-details.right.attach-dir = #RIGHT
  \override TextSpanner.outside-staff-priority = #100
}
% the 6/8 staff's half-way bar lines hidden (one 6/8 bar = two 2/2 bars)
tptSixBars = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f s1 } s1 }  % folded: the 3x body (two 6/8 bars), then the tail (6/8 + 3/8)
\book { \paper { \partPaper } \header { instrument = "Trumpets (B♭)" }
  \score { <<
      \new Staff \with { instrumentName = "Tpt 2"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (padding . 4)) }
        << \tptSixBars
           \transpose bes c' { \clef treble \key d \minor \time 2/2 \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } } \mark \markup \box \bold "A"
             \tptSix { \counted \repeat volta #(length tpt-a-passes)
               { \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'score \windsPlayer 1 \windsTail } } } >>
      \new Staff \with { instrumentName = "Tpt 1" \voltaLikeSpanner }
        \transpose bes c' { \clef treble \key d \minor
          \spanAll \repeat volta #(length tpt-a-passes) { \cut \spencer-tpt-one-A } }
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with { instrumentName = "Tpt 2" }
        \transpose bes c' { \clef treble \key d \minor \tempo 2 = 100 \mark \markup \box \bold "B" \B-tptTwo \bar "||" }
      \new Staff \with { instrumentName = "Tpt 1" }
        \transpose bes c' { \clef treble \key d \minor \cut \spencer-tpt-one-B-played }
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with { instrumentName = "Tpt 2" }
        \transpose bes c' { \clef treble \key d \minor \time 2/2 \mark \markup \box \bold "C" \cFold #(list spencer-tpt-two-C) \bar "|." }
      \new Staff \with { instrumentName = "Tpt 1" }
        \transpose bes c' { \clef treble \key d \minor \time 2/2 \cFold #(list spencer-tpt-one-C) }
    >> \layout { \partLayoutTied } }
}
