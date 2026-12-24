\version "2.24.0"
% trumpet-valves.ily: B-flat trumpet parts as valve numbers instead of notes.
% Usage: \include "trumpet-valves.ily", then
%   \new Staff \with { \valveStaff } \valveRow \transpose bes c' { ...concert pitch... }
% (\valveRow centres a row on its own notes; drop it to place by absolute pitch.)
% See trumpet-valves-example.ly. Parked from eris/Propreantepenultimatum's
% Trumpets part (2026-12), which now uses regular notation.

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

% a row of valve numbers centred on its own notes: height still follows pitch,
% but each row stays round its own bar lines
valveRow = #(define-music-function (m) (ly:music?)
  (let* ((ps (map (lambda (e) (ly:pitch-semitones (ly:music-property e 'pitch)))
                  (extract-typed-music m 'note-event)))
         (c (if (null? ps) 12 (round (/ (apply + ps) (length ps))))))
    #{ \override NoteHead.Y-offset = #(lambda (g) (* 1/2 (- (tpt-semis g) c))) $m #}))
tptValveStaff = \with { \valveStaff
  \override VerticalAxisGroup.default-staff-staff-spacing = #'((basic-distance . 12) (padding . 5)) }
