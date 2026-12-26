\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Perc.ly: the percussion part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the B cue

% percussion A: the five passes under one repeat, each line bracketed with the times it plays;
% the lines' own 3x written out (no nested repeats)
#(define perc-passes (iota spencer-a-count 1))
percA = #(define-music-function (key m) (symbol? ly:music?)
  #{ \time 2/2 \repeat volta #spencer-a-count {
       \passBracket #(times-label perc-passes (a-passes key)) \dbl \spencerDrums \writtenOut $m } #})
% percussion C: four times two of Spencer's bars (one held chord of the short
% score's C), the second bar in alternatives where the cymbal's pickup changes
percC = #(define-music-function (m) (ly:music?)
  (let* ((bars (source-bars m))
         (second (lambda (i) (list-ref bars (+ 1 (* 2 (- i 1)))))))
    #{ \time 2/2 \bar ".|:" \repeat volta 4 { \dbl \spencerDrums $(car bars) }
       \alternative {
         \volta 1,3 { \once \override Score.VoltaBracket.text = \markup \number "1., 3." \dbl \spencerDrums $(second 1) }
         \volta 2 { \dbl \spencerDrums $(second 2) }
         \volta 4 { \dbl \spencerDrums $(second 4) } } #}))
percStaff = \with { drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 3) (stretchability . 1)) }
  \header { instrument = "Percussion" }
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "Cym" }
        { \bpm \tempo 2 = 100 \markA \counted << \percA #'cym \spencer-cym-A { s1*8 \break } >> \bar "||" }
      \new DrumStaff \with { \percStaff instrumentName = "S.D." } { \percA #'snare \spencer-snare-A }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." } { \percA #'kick \spencer-kick-A }
    >> \layout { \partLayoutTied } }
  % B: the cymbal is out; snare and bass drum come in after trumpet 1's first
  % bars (the cue, with the B box), as the trombone and tuba do
  \cueTptOneB
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "S.D." }
        { \time 2/2 \dbl \spencerDrums $(seam-breaks (cdddr (source-bars spencer-snare-B))) \bar "||" }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." }
        { \time 2/2 \dbl \spencerDrums $(seam-breaks (cdddr (source-bars spencer-kick-B))) }
    >> \layout { \partLayoutTied } }
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "Cym" } { \markC \percC \spencer-cym-C \bar "|." }
      \new DrumStaff \with { \percStaff instrumentName = "S.D." } { \percC \spencer-snare-C }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." } { \percC \spencer-kick-C }
    >> \layout { \partLayoutTied } }
}
