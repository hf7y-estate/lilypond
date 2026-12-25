\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tbn.ly: the trombone part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% trombone A: passes 2-4 printed once under their box (no repeat signs or
% count: the box "A2–4" says it, Zach, Dec 24), at the written octave; then
% pass 5 on a new system, written out an octave up (Zach, Dec 24; the MIDI
% plays A5 at the written octave). Each pass is one line, its 3x written out.
#(define tbn-passes (a-passes 'tbn))
#(define tbn-low (drop-right tbn-passes 1))
% C-sharp spelled D-flat (Zach, Dec 24): in A2-4 and A5 the body's C-sharp falls back
% to the A the first two times (D-flat), and rises to the tail's D the third (C-sharp)
cisToDes = #(define-music-function (m) (ly:music?)
  (for-each (lambda (n)
              (let ((p (ly:music-property n 'pitch)))
                (if (and (= (ly:pitch-notename p) 0) (= (ly:pitch-alteration p) 1/2))
                    (ly:music-set-property! n 'pitch (ly:make-pitch (ly:pitch-octave p) 1 -1/2)))))
            (extract-typed-music m 'note-event))
  m)
tbnPassOf = #(define-music-function (line) (ly:music?)
  (let ((b (ly:music-property (a-body line) 'element)))
    #{ \dbl { \cisToDes $(ly:music-deep-copy b) \cisToDes $(ly:music-deep-copy b) $(ly:music-deep-copy b) }
       \dbl $(a-tail line) #}))
tbnPassLow = #(define-music-function () () #{ \tbnPassOf \spencer-tbn-A #})
tbnA = {
  \time 2/2 \mark \markup \box \bold #(format #f "A~a–~a" (car tbn-low) (last tbn-low))
  \tbnPassLow \bar "||" \break
  \mark \markup \box \bold #(format #f "A~a" (last tbn-passes))
  \transpose c c' \tbnPassOf \spencer-tbn-A-five  % its own body (Zach, 2026-12-25), the same spelling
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
