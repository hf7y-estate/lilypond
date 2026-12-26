\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tbn.ly: the trombone part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% trombone A: passes 2-4 printed once under their box "A2–4", then A5 on a new
% system (its body an octave up, tail at A2-4's octave). Each pass is one line:
% the body under a 3x repeat, then the tail (Zach, 2026-12-25).
#(define tbn-passes (a-passes 'tbn))
#(define tbn-low (drop-right tbn-passes 1))
% one 3-bar body under a 3x repeat, then the tail once (Zach, 2026-12-25). The body
% has no C-sharp now, so the old D-flat respelling of the first two copies is gone.
tbnPassOf = #(define-music-function (line) (ly:music?)
  (let ((b (ly:music-property (a-body line) 'element)))
    #{ \counted \repeat volta 3 { \dbl $b }
       \dbl $(a-tail line) #}))
tbnPassLow = #(define-music-function () () #{ \tbnPassOf \spencer-tbn-A #})
tbnA = {
  \time 2/2 \mark \markup \box \bold #(format #f "A~a–~a" (car tbn-low) (last tbn-low))
  \tbnPassLow \break
  \mark \markup \box \bold #(format #f "A~a" (last tbn-passes))
  \endWithDouble \tbnPassOf \spencer-tbn-A-five  % the body 8va, the tail at A2-4's octave (Zach, 2026-12-25)
}
\book { \paper { \partPaper } \header { instrument = "Trombone" }
  \cueSnareSolo  % A1: the snare, and under its last four bars the trombone's solo
  \score { \new Staff { \clef bass \tbnA \bar "||" } \layout { \partLayoutTied } }
  \cueTptOneB  % trumpet 1's first B bars, with the B box (as the tuba's)
  \score { \new Staff { \clef bass \time 2/2
      \dbl $(seam-breaks (cdddr (source-bars spencer-tbn-B-played))) \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \time 2/2 \markC \cFold #(list spencer-tbn-C) \bar "|." }
    \layout { \partLayoutTied } }
}
