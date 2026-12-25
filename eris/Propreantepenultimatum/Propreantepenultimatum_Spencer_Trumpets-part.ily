\version "2.24.0"
% Propreantepenultimatum_Spencer_Trumpets-part.ily: one trumpet's part, B-flat,
% written pitch, after the Winds parts' pattern: a cue of the winds (A3), who
% play just before it in A, then its own line, coloured by
% range (ww-ranges). Set tptPlayer (1 or 2) first.
#(define tpt-key (if (= tptPlayer 1) 'tpt1 'tpt2))
% written a major second up
#(define tpt-bes (ly:make-pitch -1 6 -1/2))
tptPlayerStaff = #(define-music-function (m) (ly:music?)
  #{ \new Staff \with { \override Beam.stencil = #beam-rest-stub }
       \colourRange #tpt-key \restsNearNotes \transpose #tpt-bes c' { \clef treble #m } #})
% A: trumpet 2 is Ww 1's line, in 3/8, on its passes (a4-a5); trumpet 1 its own
% line, in 2/2, on its pass (a5)
#(define tpt-passes (a-passes (if (= tptPlayer 1) 'tptOne 'tptTwo)))
tptAMark = \markup \box \bold #(if (= (length tpt-passes) 1)
                                   (format #f "A~a" (car tpt-passes))
                                   (format #f "A~a–~a" (car tpt-passes) (last tpt-passes)))
% trumpet 2's A pass (Ww 1's line), in 3/8: a4 as written; a5 tptTwoFive
tptTwoAPass = { \counted \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'part \windsPlayer 1 \windsTail }
% A4's end: \counted's start-repeat bar for A5 (.|:) would leave the line
% end bare; .|:-|| puts the || there and the repeat sign after the break
endWithDouble = #(define-music-function (m) (ly:music?)
  (let ((bars (extract-typed-music m 'bar-event)))
    (if (pair? bars) (ly:music-set-property! (car bars) 'bar-type ".|:-||"))
    m))
tptA = #(if (= tptPlayer 1)
   #{ \time 2/2 \counted \repeat volta #(length tpt-passes) { \cut \spencer-tpt-one-A } #}
   #{ \time 3/8 \mark \markup \box \bold "A4" \tptTwoAPass
      \break \mark \markup \box \bold "A5" \endWithDouble \counted \keepWithTag #'part \tptTwoFive #})
% trumpet 1's cue of trumpet 2's a4, after the winds' (A3)
cueTptTwo = \cueTptTwoSolo #tpt-bes \tptOneSolo #tpt-bes  % with trumpet 1's solo under it
tptB = #(if (= tptPlayer 1) #{ \cut \spencer-tpt-one-B-played #} #{ \B-tptTwo #})
tptC = #(if (= tptPlayer 1) #{ \cFold #(list spencer-tpt-one-C) #} #{ \cFold #(list spencer-tpt-two-C) #})
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1)) }
  \header { instrument = #(format #f "Trumpet ~a in B♭" tptPlayer) }
  $(if (= tptPlayer 1) cueTptTwo #{ \cueWindsSolo #tpt-bes #})  % each with its solo under it: trumpet 1 under trumpet 2's A4, trumpet 2 under the winds' A3 (Zach, Dec 25)
  \score { \tptPlayerStaff { #(if (= tptPlayer 1) #{ \sixToCut \mark \tptAMark #} #{ #}) \tptA \bar "||" }
    \layout { \partLayoutTied } }
  \score { \tptPlayerStaff { #(if (= tptPlayer 1) #{ #} #{ \sixToCut #}) \mark \markup \box \bold "B" \tptB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \tptPlayerStaff { \time 2/2 \mark \markup \box \bold "C" \tptC \bar "|." }
    \layout { \partLayoutTied } }
}
