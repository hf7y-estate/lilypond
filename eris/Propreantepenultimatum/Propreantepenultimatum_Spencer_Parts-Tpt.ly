\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tpt.ly: the trumpets part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% ---- trumpets: fingerings only, at a height that follows the pitch ------------
% B-flat trumpet, written pitch. No note heads, stems, beams or staff lines:
% each note is its valve combination, drawn where the note would sound, one
% half staff space per semitone (written C5 on the middle line). Bar lines, bar-count rests and
% meters stay (short rests are left out: an eighth rest reads as a 7); the spacing follows the durations as in any part. A tied-over
% note shows nothing.
#(define tpt-valves  ; written semitones above c' -> valves
   '((-6 . "123") (-5 . "13") (-4 . "23") (-3 . "12") (-2 . "1") (-1 . "2")
     (0 . "0") (1 . "123") (2 . "13") (3 . "23") (4 . "12") (5 . "1") (6 . "2")
     (7 . "0") (8 . "23") (9 . "12") (10 . "1") (11 . "2") (12 . "0")
     (13 . "12") (14 . "1") (15 . "2") (16 . "0") (17 . "1") (18 . "2") (19 . "0")
     (20 . "23") (21 . "12") (22 . "1") (23 . "2") (24 . "0")))
#(define (tpt-semis grob)
   (ly:pitch-semitones (ly:event-property (event-cause grob) 'pitch)))
#(define (tpt-valve-stencil grob)
   (let ((v (assv (tpt-semis grob) tpt-valves)))
     (grob-interpret-markup grob
       (markup #:sans #:bold (if v (cdr v) "?")))))
#(define (tpt-valve-y grob) (* 1/2 (- (tpt-semis grob) 12)))
% the note a tie ends on is not played again: blank it
#(define (tpt-blank-tie-end grob)
   (let ((right (ly:spanner-bound grob RIGHT)))
     (if (grob::has-interface right 'note-head-interface)
         (ly:grob-set-property! right 'stencil empty-stencil))))
valveStaff = \with {
  \omit StaffSymbol \omit Clef \omit KeySignature \omit LedgerLineSpanner
  \omit Stem \omit Flag \omit Beam \omit Dots \omit Accidental \omit Slur
  \omit TupletBracket \omit Rest \override Tie.stencil = ##f
  \override Tie.after-line-breaking = #tpt-blank-tie-end
  \override NoteHead.stencil = #tpt-valve-stencil
  \override NoteHead.Y-offset = #tpt-valve-y
  \override BarLine.bar-extent = #'(-2 . 2)
  \override VerticalAxisGroup.default-staff-staff-spacing = #'((basic-distance . 14) (padding . 3))
}

% ---- Trumpets: one part for both, valve numbers ----------------------------
% A: Trumpet 2 in 6/8 (Ww 1's line) over Trumpet 1 in 2/2, one 6/8 bar over two
% 2/2 bars, under one repeat for the passes trumpet 2 plays; trumpet 1's row has
% a volta bracket for the passes it plays (both from spencer-a-plays). B, C: both.
#(define tpt-a-passes (a-passes 'tptTwo))
% the passes of the A repeat that trumpet 1 plays, as a volta label ("2.")
#(define tpt-one-times
   (string-join (map (lambda (n) (number->string (+ 1 (list-index (lambda (x) (= x n)) tpt-a-passes))))
                     (a-passes 'tptOne)) ", "))
% a row of valve numbers centred on its own notes: height still follows pitch,
% but each row stays round its own bar lines
valveRow = #(define-music-function (m) (ly:music?)
  (let* ((ps (map (lambda (e) (ly:pitch-semitones (ly:music-property e 'pitch)))
                  (extract-typed-music m 'note-event)))
         (c (if (null? ps) 12 (round (/ (apply + ps) (length ps))))))
    #{ \override NoteHead.Y-offset = #(lambda (g) (* 1/2 (- (tpt-semis g) c))) $m #}))
tptValveStaff = \with { \valveStaff
  \override VerticalAxisGroup.default-staff-staff-spacing = #'((basic-distance . 12) (padding . 5)) }
% trumpet 1's bracket over the A repeat, drawn like a volta, labelled with its times
voltaLikeSpanner = \with {
  \override TextSpanner.direction = #UP
  \override TextSpanner.style = #'line
  \override TextSpanner.bound-details.left.text = \markup \bold #(string-append tpt-one-times ".")
  \override TextSpanner.bound-details.left.attach-dir = #LEFT
  \override TextSpanner.bound-details.left-broken.text = ##f
  \override TextSpanner.bound-details.left.stencil-offset = #'(0 . -2)
  \override TextSpanner.bound-details.right.text = \markup \draw-line #'(0 . -2)
  \override TextSpanner.bound-details.right.attach-dir = #RIGHT
  \override TextSpanner.outside-staff-priority = #100
}
% the 6/8 staff's half-way bar lines hidden (one 6/8 bar = two 2/2 bars)
tptSixBars = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f s1 } s1 }  % folded: the 3x body (two 6/8 bars), then the tail (6/8 + 3/8)
\book { \paper { \partPaper } \header { instrument = "Trumpets (B♭)" }
  \score { <<
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 2"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 14) (padding . 5)) }
        << \tptSixBars
           \valveRow \transpose bes c' { \time 2/2 \mark \markup \box \bold "A"
             \tptSix { \counted \repeat volta #(length tpt-a-passes)
               { \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'score \windsPlayer 1 \windsTail } } } >>
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" \voltaLikeSpanner }
        \valveRow \transpose bes c' {
          \spanAll \repeat volta #(length tpt-a-passes) { \cut \spencer-tpt-one-A } }
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 2" }
        \valveRow \transpose bes c' { \tempo 2 = 100 \mark \markup \box \bold "B" \B-tptTwo \bar "||" }
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" }
        \valveRow \transpose bes c' { \cut \spencer-tpt-one-B-played }
    >> \layout { \partLayoutTied } }
  \score { <<
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 2" }
        \valveRow \transpose bes c' { \time 2/2 \mark \markup \box \bold "C" \cFold #(list spencer-tpt-two-C) \bar "|." }
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" }
        \valveRow \transpose bes c' { \time 2/2 \cFold #(list spencer-tpt-one-C) }
    >> \layout { \partLayoutTied } }
}
