\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tuba.ly: the tuba part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% fingerings (Zach, Dec 24) for the part's lowest octave, G1 up to F-sharp2:
% 3-valve B-flat tuba (as PLAYABILITY.md assumes), above the staff, each pitch
% marked only where it first comes in each system (in A's octaves, the lower note)
#(define tuba-fingerings  ; semitones from middle C -> valves
   '((-32 . "123") (-31 . "13") (-30 . "23") (-29 . "12") (-28 . "1") (-27 . "2")
     (-26 . "0") (-25 . "123") (-24 . "13") (-23 . "23") (-22 . "12") (-21 . "1")
     (-20 . "2") (-19 . "0") (-18 . "23")))
#(define (tuba-first-in-system grob)
   (let* ((key (assoc-get 'tuba-pitch (ly:grob-property grob 'details) #f))
          (sys (ly:grob-system grob))
          (when (lambda (g) (ly:grob-property (ly:item-get-column g) 'when))))
     (if (and key sys)
         (let ((same (filter (lambda (g) (and (eq? 'TextScript (grob::name g))
                                              (eqv? key (assoc-get 'tuba-pitch (ly:grob-property g 'details) #f))))
                             (ly:grob-array->list (ly:grob-object sys 'all-elements)))))
           (if (any (lambda (g) (ly:moment<? (when g) (when grob))) same) (ly:grob-suicide! grob))))))
#(define (tuba-finger-event st)
   (let ((f (assv st tuba-fingerings)))
     (and f (make-music 'TextScriptEvent 'direction UP 'text (markup #:fontsize -2 (cdr f))
              'tweaks `((details . ((tuba-pitch . ,st))) (after-line-breaking . ,tuba-first-in-system) (outside-staff-horizontal-padding . 1))))))
tubaFingers = #(define-music-function (m) (ly:music?)
  (map-some-music
    (lambda (x)
      (cond ((music-is-of-type? x 'event-chord)  ; a chord: on the chord, for its lowest note
             (let* ((ns (filter (lambda (e) (music-is-of-type? e 'note-event)) (ly:music-property x 'elements)))
                    (sts (map (lambda (e) (ly:pitch-semitones (ly:music-property e 'pitch))) ns))
                    (ev (and (pair? sts) (tuba-finger-event (apply min sts)))))
               (if ev (ly:music-set-property! x 'elements (append (ly:music-property x 'elements) (list ev))))
               x))
            ((music-is-of-type? x 'note-event)
             (let ((ev (tuba-finger-event (ly:pitch-semitones (ly:music-property x 'pitch)))))
               (if ev (ly:music-set-property! x 'articulations (cons ev (ly:music-property x 'articulations))))
               x))
            (else #f)))
    m))
% tuba B: after the cue (cueTptOneB, which carries the B box), Spencer's bars 11-16
% written out (Dec 24: bar 12 lost its 2/4 bar and 14 is whole, so the old 3x
% loop no longer fits), lines broken at the phrase ends
tubaB = \dbl $(seam-breaks (cdddr (source-bars spencer-tuba-B)))
% tuba A: a5 only, so A is played once, after a cue of trumpet 2's A4
\book { \paper { \partPaper } \header { instrument = "Tuba" }
  \cueTptTwoSolo c' \tubaSolo  % with the tuba's solo (the lower player) under it, Zach, Dec 25
  \score { \new Staff \tubaFingers { \clef bass \sixToCut \mark \markup \box \bold "A5" \counted \cut \spencer-tuba-A \bar "||" }
    \layout { \partLayoutTied } }
  \cueTptOneB
  \score { \new Staff \tubaFingers { \clef bass \time 2/2 \counted \tubaB \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff \tubaFingers { \clef bass \time 2/2 \markC \cFold #(list spencer-tuba-C) \bar "|." }
    \layout { \partLayoutTied } }
}
