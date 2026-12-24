\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Perc.ly: the percussion part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% percussion A: the five passes under one repeat, each line bracketed with the times it plays
#(define perc-passes (iota spencer-a-count 1))
percA = #(define-music-function (key m) (symbol? ly:music?)
  #{ \time 2/2 \repeat volta #spencer-a-count {
       \passBracket #(times-label perc-passes (a-passes key)) \dbl \spencerDrums $m } #})
% percussion C: four times two of Spencer's bars (one held chord of the short
% score's C), the second bar in alternatives where the cymbal's pickup changes
#(define (source-bars m)  ; a line's bars, split at its bar checks
   (let loop ((els (flatten-seq (ly:music-deep-copy m))) (bar '()) (acc '()))
     (cond ((null? els) (reverse (if (null? bar) acc (cons (make-sequential-music (reverse bar)) acc))))
           ((music-is-of-type? (car els) 'bar-check)
            (loop (cdr els) '() (cons (make-sequential-music (reverse bar)) acc)))
           (else (loop (cdr els) (cons (car els) bar) acc)))))
#(define (flatten-seq m)
   (cond ((music-is-of-type? m 'sequential-music)
          (append-map flatten-seq (ly:music-property m 'elements)))
         ((music-is-of-type? m 'repeated-music)  ; written out (snare and kick C are unfolds)
          (append-map flatten-seq (map (lambda (i) (ly:music-deep-copy (ly:music-property m 'element)))
                                       (iota (ly:music-property m 'repeat-count)))))
         (else (list m))))
percC = #(define-music-function (m) (ly:music?)
  (let* ((bars (source-bars m))
         (second (lambda (i) (list-ref bars (+ 1 (* 2 (- i 1)))))))
    #{ \time 2/2 \repeat volta 4 { \dbl \spencerDrums $(car bars) }
       \alternative {
         \volta 1,3 { \once \override Score.VoltaBracket.text = \markup \number "1., 3." \dbl \spencerDrums $(second 1) }
         \volta 2 { \dbl \spencerDrums $(second 2) }
         \volta 4 { \dbl \spencerDrums $(second 4) } } #}))
percStaff = \with { drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
\book { \paper { \partPaper } \header { instrument = "Percussion" }
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "Cym" }
        { \tempo 2 = 100 \markA \counted \percA #'cym \spencer-cym-A \bar "||" }
      \new DrumStaff \with { \percStaff instrumentName = "S.D." } { \percA #'snare \spencer-snare-A }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." } { \percA #'kick \spencer-kick-A }
    >> \layout { \partLayoutTied } }
  % the cymbal is out in B
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "S.D." }
        { \tempo 2 = 100 \markB \cut \spencerDrums \spencer-snare-B \bar "||" }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." } { \cut \spencerDrums \spencer-kick-B }
    >> \layout { \partLayoutTied } }
  \score { \new StaffGroup <<
      \new DrumStaff \with { \percStaff instrumentName = "Cym" } { \markC \percC \spencer-cym-C \bar "|." }
      \new DrumStaff \with { \percStaff instrumentName = "S.D." } { \percC \spencer-snare-C }
      \new DrumStaff \with { \percStaff instrumentName = "B.D." } { \percC \spencer-kick-C }
    >> \layout { \partLayoutTied } }
}
