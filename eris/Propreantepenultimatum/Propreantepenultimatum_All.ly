\version "2.24.0"
\include "../Global.ly"
\include "Propreantepenultimatum.ly"

% Middle-school range colour code, on WRITTEN pitch.
%   black  = Grade 2 range (comfortable for most middle-school players)
%   orange = Grade 3 only (a stretch: strong 8th graders)
%   red    = past Grade 3
% Ranges: TRN Music's grade range guide (Darrell Anderson), with the octaves
% placed by the Grade 2/3 trumpet and trombone tops in the SDBA jazz criteria.
msStretch = "darkorange"
msOut = "red"

#(define (ms-color lo2 hi2 lo3 hi3)
   (lambda (m)
     (if (music-is-of-type? m 'note-event)
         (let* ((s (ly:pitch-semitones (ly:music-property m 'pitch)))
                (c (cond ((or (< s (ly:pitch-semitones lo3)) (> s (ly:pitch-semitones hi3))) msOut)
                         ((or (< s (ly:pitch-semitones lo2)) (> s (ly:pitch-semitones hi2))) msStretch)
                         (else #f))))
           (if c
               (let ((col (x11-color (string->symbol c))))
                 (ly:music-set-property! m 'tweaks
                   (append (list (cons 'color col) (cons '(Accidental . color) col))
                           (ly:music-property m 'tweaks)))))))
     m))

msRange = #(define-music-function (lo2 hi2 lo3 hi3 music) (ly:pitch? ly:pitch? ly:pitch? ly:pitch? ly:music?)
  (music-map (ms-color lo2 hi2 lo3 hi3) music))

% Sections A (1-8), B (9-16), C (17-end), boxed letters as in the Eris books;
% four bars a line, every section on a new line.
form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \mark \default s1*4 \break s1*4 \break
  \mark \default s1*4 \break s1*4 \break
  \mark \default s1*4 \break s1*4
}

\header {
  title = \markup \fontsize #-3 "Propreantepenultimatum"
  subtitle = "for Eris — score"
  composer = "raw potato"
}

\markup \small \line {
  "Middle-school range (written):" "black = Grade 2,"
  \with-color #(x11-color 'darkorange) "orange = Grade 3 stretch,"
  \with-color #(x11-color 'red) "red = beyond Grade 3"
}

\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = "B♭ Tpt / Cl" shortInstrumentName = "B♭" }
      << \form \msRange g f'' fis a'' { \transpose bes c' \propre-high } >>
    \new Staff \with { instrumentName = "Tbn / Bar" shortInstrumentName = "Tbn" }
      \msRange g, es' f, f' { \propre-mid }
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
      \msRange g,, es g,, f { \propre-bass }
  >>
  \layout { indent = 22\mm short-indent = 10\mm
    \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (minimum-distance . 11) (padding . 2)) } }
}
