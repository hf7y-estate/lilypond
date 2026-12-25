\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tpt.ly: the trumpets part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % colourRange, ww-ranges

% ---- Trumpets: one part for both, B-flat, written pitch ---------------------
% (the valve-number version is parked in ../../trumpet-valves.ily)
% Score order, trumpet 1 above trumpet 2. A: trumpet 2 alone in a4 (Ww 1's
% line, 3/8, one line), then both in a5, trumpet 2 an octave up (its tail its own), one 3/8 bar
% over each of trumpet 1's 2/2 bars. B, C: both.
tptOneStaff = \with { instrumentName = "Tpt 1"
  \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (padding . 4)) }
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1)) }
  \header { instrument = "Trumpets (B♭)" }
  % cue: the winds (A3), who play just before the trumpets come in
  \cueWinds #(ly:make-pitch -1 6 -1/2)
  \score { \new Staff \with { instrumentName = "Tpt 2" }
      \colourRange #'tpt2 \transpose bes c' { \clef treble \time 3/8 \mark \markup \box \bold "A4"
        \soloMark "solo" \keepWithTag #'part \windsPlayer 1 \windsTail \counted \repeat volta 3 { \windsPlayer 1 \winds-body } \bar "||" }
    \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with \tptOneStaff
        \colourRange #'tpt1 \transpose bes c' { \clef treble \sixToCut \mark \markup \box \bold "A5"
          \soloMark "solo" \counted \cut \spencer-tpt-one-A \bar "||" }
      \new Staff \with { instrumentName = "Tpt 2" }
        \colourRange #'tpt2 \transpose bes c' { \clef treble \time 2/2 \tptSix \keepWithTag #'score \tptTwoFive }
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
