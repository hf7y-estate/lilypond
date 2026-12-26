\version "2.24.0"
% Propreantepenultimatum_Spencer.ly: short score, MIDI and full score. The music is in
% Propreantepenultimatum_Spencer-music.ily, its print layout in Propreantepenultimatum_Spencer-score.ily; the parts are Propreantepenultimatum_Spencer_Parts-<part>.ly.
\include "Propreantepenultimatum_Spencer-music.ily"
\include "Propreantepenultimatum_Spencer-short-score.ily"
% details (\detail, -music.ily: e.g. the trombone's "A5: 8va"): ##t prints them here too
shortDetails = ##f

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "Rapa Tato" }

\paper {
  #(set-paper-size "letter")  % as the parts (Zach, Dec 24)
  % LilyPond's own margins and spacing, over Global.ly's
  top-margin = 5\mm bottom-margin = 6\mm left-margin = 10\mm right-margin = 10\mm
  system-system-spacing = #'((basic-distance . 12) (minimum-distance . 8) (padding . 1) (stretchability . 60))
  markup-system-spacing = #'((basic-distance . 5) (padding . 0.5) (stretchability . 30))
  ragged-bottom = ##f
  % Global.ly's page headers without its "2026" watermark
  oddHeaderMarkup = \markup \fill-line { \null \null \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \fill-line { \fromproperty #'page:page-number-string \null \null }
}
\score { \shortScore \spencerPrintAOne \layout { \spencerPrintLayout indent = 20\mm } }
\score { \shortScore \spencerPrintATwo \layout { \spencerPrintLayout indent = 20\mm } }
\score { \shortScore \spencerPrintAThree \layout { \spencerPrintLayout indent = 20\mm } }
\score { \shortScore \spencerPrintAFour \layout { \spencerPrintLayout indent = 20\mm } }
\score { \shortScore \spencerPrintAFive \layout { \spencerPrintLayout indent = 20\mm } }
\pageBreak
\score { \shortScore \spencerPrintB \layout { \spencerPrintLayout indent = 15\mm short-indent = 12\mm } }
\score { \shortScore \spencerPrintC \layout { \spencerPrintLayout indent = 15\mm short-indent = 12\mm } }

\score { \unfoldRepeats \keepWithTag #'score \spencerScore \midi { } }

% ---- the long score: the whole form written out, every part, drums below -----
% (Propreantepenultimatum_Spencer-full.pdf)
\book {
  \bookOutputSuffix "full"
  \header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "full score: A B C" composer = "Rapa Tato" }
  \paper { #(set-paper-size "letter") page-count = ##f  % not the short score's one page
    bookTitleMarkup = \markup \column {
    \fill-line { \huge \larger \larger \bold \fromproperty #'header:title }
    \fill-line { \large \bold \fromproperty #'header:subtitle }
    \fill-line { \null \fromproperty #'header:composer } } }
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
