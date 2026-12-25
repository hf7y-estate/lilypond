\version "2.24.0"
% Propreantepenultimatum_Spencer.ly: short score, MIDI and full score. The music is in
% Propreantepenultimatum_Spencer-music.ily, its print layout in Propreantepenultimatum_Spencer-score.ily; the parts are Propreantepenultimatum_Spencer_Parts-<part>.ly.
\include "Propreantepenultimatum_Spencer-music.ily"
\include "Propreantepenultimatum_Spencer-score.ily"
% staff size 17 is set in the score .ily, before the names are measured
% details (\detail, -music.ily: e.g. the trombone's "A5: 8va"): ##t prints them here too
shortDetails = ##f

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "Rapa Tato" }

% one page: tighter spacing between systems and between the A and B scores
\paper {
  #(set-paper-size "letter")  % as the parts (Zach, Dec 24)
  page-count = 1  % letter is 18 mm shorter than A4: squeeze to one page
  system-system-spacing = #'((basic-distance . 14) (minimum-distance . 11) (padding . 3) (stretchability . 4))
  score-system-spacing = #'((basic-distance . 12) (minimum-distance . 10) (padding . 3) (stretchability . 4))
  markup-system-spacing = #'((basic-distance . 1) (minimum-distance . 0) (padding . 3))
  top-margin = 6\mm  bottom-margin = 6\mm
  % the short score's title block: title centred, composer on the same line at the right
  bookTitleMarkup = \markup \fill-line {
    \null \fontsize #8 \fromproperty #'header:title \fromproperty #'header:composer }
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
\score { \shortScore \spencerPrintA \layout { \spencerPrintLayout indent = #(* indentAFirst mm) ragged-last = ##t short-indent = 2.5\mm
    \context { \Score \override InstrumentName.self-alignment-X = #LEFT  % the pass numbers in a column
      \override InstrumentName.extra-offset = #(cons (- (/ indentAExtra watermarkStaffSpaceMm) repeatOpenRoom) 0)
      % A's staves start clear of its watermark: no white outline round the notes
      \revert Accidental.after-line-breaking \revert Rest.after-line-breaking \revert MultiMeasureRest.after-line-breaking \revert NoteHead.after-line-breaking \revert Dots.after-line-breaking \revert Beam.after-line-breaking \revert Flag.after-line-breaking \revert Tie.after-line-breaking \revert Slur.after-line-breaking } } }
\score { \shortScore \spencerPrintB \layout { \spencerPrintLayout indent = #(* indentB mm) short-indent = #(* shortIndentB mm) } }  % B's systems 1-2, long names
\score { \shortScore \spencerPrintBTwo \layout { \spencerPrintLayout indent = 2.5\mm short-indent = 2.5\mm \context { \Staff \omit InstrumentName } } }  % B's systems 3-4, no names
\score { \shortScore \spencerPrintC \layout { \spencerPrintLayout indent = #(* indentC mm) ragged-right = ##f } }  % one justified system, named All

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
