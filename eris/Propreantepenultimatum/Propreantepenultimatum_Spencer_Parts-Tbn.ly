\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tbn.ly: the trombone part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% trombone A: passes 2-4 as a repeat at the written octave, then pass 5 written
% out an octave up (Zach, Dec 24; the MIDI plays A5 at the written octave).
% Each pass is one line, its 3x written out (no nested repeats).
#(define tbn-passes (a-passes 'tbn))
#(define tbn-low (drop-right tbn-passes 1))
tbnPass = #(define-music-function () ()
  #{ \dbl \writtenOut $(a-body spencer-tbn-A) \dbl $(a-tail spencer-tbn-A) #})
tbnA = {
  \time 2/2 \mark \markup \box \bold #(format #f "A~a–~a" (car tbn-low) (last tbn-low))
  \counted \repeat volta #(length tbn-low) { \tbnPass }
  \mark \markup \box \bold #(format #f "A~a" (last tbn-passes))
  \transpose c c' \tbnPass
}
\book { \paper { \partPaper } \header { instrument = "Trombone" }
  \cueSnareLead  % A1: the snare, and under its last three bars the trombone's lead
  \score { \new Staff { \clef bass \tbnA \bar "||" } \layout { \partLayoutTied } }
  \cueTptOneBFlush  % trumpet 1's first B bars, with the B box (as the tuba's)
  \score { \new Staff { \clef bass \time 2/2
      \dbl $(make-sequential-music (cdddr (source-bars spencer-tbn-B-played))) \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \time 2/2 \markC \cFold #(list spencer-tbn-C) \bar "|." }
    \layout { \partLayoutTied } }
}
