\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tpt.ly: the trumpets part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % colourRange, ww-ranges

% ---- Trumpets: one part for both, B-flat, written pitch ---------------------
% (the valve-number version is parked in ../../trumpet-valves.ily)
% Score order, trumpet 1 above trumpet 2. A: trumpet 2 alone in a4 (Ww 1's
% line, 6/8, one line), then both in a5, trumpet 2 an octave up (its tail its own), one 6/8 bar
% over two of trumpet 1's 2/2 bars. B, C: both.
% the 6/8 staff's half-way bar lines hidden (one 6/8 bar = two 2/2 bars):
% the 3x body (two 6/8 bars), then the tail (6/8 + 3/8)
tptSixBars = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f s1 } s1 }
tptTwoA = { \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'score \windsPlayer 1 \windsTail }
tptOneStaff = \with { instrumentName = "Tpt 1"
  \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (padding . 4)) }
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1)) }
  \header { instrument = "Trumpets (B♭)" }
  % cue: the winds (A3), who play just before the trumpets come in
  \cueWinds #(ly:make-pitch -1 6 -1/2)
  \score { \new Staff \with { instrumentName = "Tpt 2" }
      \colourRange #'tpt2 \transpose bes c' { \clef treble \time 6/8 \mark \markup \box \bold "A4"
        \counted \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'part \windsPlayer 1 \windsTail \bar "||" }
    \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with \tptOneStaff
        \colourRange #'tpt1 \transpose bes c' { \clef treble \sixToCut \mark \markup \box \bold "A5"
          \counted \cut \spencer-tpt-one-A \bar "||" }
      \new Staff \with { instrumentName = "Tpt 2" }
        << \tptSixBars
           \colourRange #'tpt2 \transpose bes c' { \clef treble \time 2/2 \tptSix \keepWithTag #'score \tptTwoFive } >>
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with \tptOneStaff
        \colourRange #'tpt1 \transpose bes c' { \clef treble \mark \markup \box \bold "B" \cut \spencer-tpt-one-B-played \bar "||" }
      \new Staff \with { instrumentName = "Tpt 2" }
        \colourRange #'tpt2 \transpose bes c' { \clef treble \B-tptTwo }
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with \tptOneStaff
        \colourRange #'tpt1 \transpose bes c' { \clef treble \time 2/2 \mark \markup \box \bold "C" \cFold #(list spencer-tpt-one-C) \bar "|." }
      \new Staff \with { instrumentName = "Tpt 2" }
        \colourRange #'tpt2 \transpose bes c' { \clef treble \time 2/2 \cFold #(list spencer-tpt-two-C) }
    >> \layout { \partLayoutTied } }
}
