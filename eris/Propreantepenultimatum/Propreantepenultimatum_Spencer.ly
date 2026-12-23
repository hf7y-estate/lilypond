\version "2.24.0"
% Propreantepenultimatum_Spencer.ly: short score, MIDI and full score. The music is in
% Propreantepenultimatum_Spencer-music.ily; the parts are Propreantepenultimatum_Spencer_Parts.ly.
\include "Propreantepenultimatum_Spencer-music.ily"
#(set-global-staff-size 16.5)  % one page, C included

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "Rapa Tato"
          subtitle = \markup \fontsize #-6 "Form: A A B A B C A" }

% one page: tighter spacing between systems and between the A and B scores
\paper {
  system-system-spacing = #'((basic-distance . 11) (minimum-distance . 8) (padding . 2) (stretchability . 4))
  score-system-spacing = #'((basic-distance . 12) (minimum-distance . 10) (padding . 3) (stretchability . 4))
  markup-system-spacing.padding = #1
  % Global.ly's page headers without its "2026" watermark
  oddHeaderMarkup = \markup {
    \if \should-print-page-number
      \fill-line { \null
        \unless \on-first-page-of-part \concat { \fromproperty #'header:title " – " \fromproperty #'header:instrument }
        \fromproperty #'page:page-number-string } }
  evenHeaderMarkup = \markup {
    \if \should-print-page-number
      \fill-line { \fromproperty #'page:page-number-string
        \unless \on-first-page-of-part \concat { \fromproperty #'header:title " – " \fromproperty #'header:instrument }
        \null } }
}
\score { \spencerPrintA \layout { \spencerPrintLayout indent = 30\mm ragged-last = ##t short-indent = 12\mm } }  % short names on the 2nd system
\score { \spencerPrintB \layout { \spencerPrintLayout } }  % short names on every system
\score { \spencerPrintC \layout { \spencerPrintLayout ragged-right = ##f } }  % one justified system, named All

\score { \unfoldRepeats \keepWithTag #'score \spencerScore \midi { } }

% ---- the long score: the whole form written out, every part, drums below -----
% (Propreantepenultimatum_Spencer-full.pdf)
\book {
  \bookOutputSuffix "full"
  \header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "full score: A A B A B C A" composer = "Rapa Tato" }
  \score {
    \unfoldRepeats \keepWithTag #'score \spencerScore
    \layout { indent = 20\mm short-indent = 10\mm
      \context { \Score \undo \omit BarNumber
        barNumberVisibility = #all-bar-numbers-visible
        \override BarNumber.break-visibility = ##(#f #f #t) }
      \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
        \remove Rest_engraver \consists Completion_rest_engraver }
      \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
      \context { \DrumStaff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
    }
  }
}
