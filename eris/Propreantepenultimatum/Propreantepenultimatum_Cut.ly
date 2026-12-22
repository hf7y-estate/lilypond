\version "2.24.0"
\include "../Global.ly"
#(set-global-staff-size 17)
\paper { system-system-spacing.basic-distance = 12 }  % a section a page

% Cut-time (2/2) prototype of Propreantepenultimatum_All.ly, issue #39.
% Every duration of Propreantepenultimatum.ly doubled: each 4/4 bar is two
% 2/2 bars (48 bars), half = 100, so it sounds the same. Grace notes doubled
% too: x16 there, x8 here. Bar comments give the 4/4 bar each pair comes from.
\language "english"

propre-cut-high = {
  \clef treble
  \key d \minor \time 2/2 \tempo 2 = 100
  \tuplet 3/2 { d'2 d'2 d'2 } | \tuplet 3/2 { ef'2 d'2 d'2 } |  % 1
  c'4. d'8~ d'4 ef'8 d'8 | r1 |  % 2
  \tuplet 3/2 { <d' f'>2 <d' f'>2 <d' f'>2 } | \tuplet 3/2 { <ef' bf'>2 <d' a'>2 <d' bf'>2 } |  % 3
  <c' c''>4. <d' bf'>8~ <d' bf'>4 <ef' g'>8 <d' f'>8 | r1 |  % 4
  \tuplet 3/2 { <d' d''>2 <d' d''>2 <d' d''>2 } | \tuplet 3/2 { <ef' ef''>2 <d' d''>2 <d' d''>2 } |  % 5
  <c' c''>4. <d' d''>8~ <d' d''>4 <ef' ef''>8 <d' d''>8 | r1 |  % 6
  \tuplet 3/2 { <d' ef''>2 <f' d''>2 <g' c''>2 } | \tuplet 3/2 { <ef' d''>2 <g' c''>2 bf'2 } |  % 7
  \tuplet 3/2 { <a' c''>2 <g' ef''>2 <bf' e''>2 } | <b' f''>1 |  % 8
  f''8 ef''4. f''8 ef''4. | d''4 df''4 d''4 df''4 |  % 9
  c''4 bf'4 a'4 af'4 | \tuplet 3/2 { g'4 f'4 ef'4 } d'2 |  % 10
  d'1~ | d'1~ |  % 11
  d'1~ | d'2 gf'2 |  % 12
  d'8 ef'4. f'8 gf'4. | g'4 af'4 a'4 bf'4 |  % 13
  c''4 df''4 d''4 ef''4 | <d'' f''>4 <d'' f''>4 <d'' f''>4 <d'' f''>4 |  % 14
  <gf' ef''>1~ | <gf' ef''>1~ |  % 15
  <gf' ef''>1 | <g' d''>1 |  % 16
  <df' ef''>1~ | <df' ef''>1~ |  % 17
  <df' ef''>1~ | <df' ef''>1 |  % 18
  <d' d''>1~ | <d' d''>1~ |  % 19
  <d' d''>1~ | <d' d''>1 |  % 20
  <df' ef''>1~ | <df' ef''>1~ |  % 21
  <df' ef''>1~ | <df' ef''>1 |  % 22
  <ef' c''>1~ | <ef' c''>1~ |  % 23
  <ef' c''>1~ | <ef' c''>1 |  % 24
  \bar "|."
}

propre-cut-mid = {
  \clef bass
  \key d \minor \time 2/2 \tempo 2 = 100
  d2 r2 | \grace { d8 } ef2 r2 |  % 1
  \grace { ef8 } f8 f8 r4 r2 | \grace { gf8 } gf2 r2 |  % 2
  d2 r2 | \grace { d8 } ef2 r2 |  % 3
  \grace { ef8 } f8 f8 r4 r2 | \grace { af8 } af2 r2 |  % 4
  d2 r2 | \grace { d8 } ef2 r2 |  % 5
  \grace { ef8 } f8 f8 r4 r2 | \grace { gf8 } gf2 r2 |  % 6
  d1 | g1 |  % 7
  bf1~ | bf1 |  % 8
  a1 | af1 |  % 9
  g1 | f2 d2 |  % 10
  d4. d8 r4 d4 | ef2 ef4 ef4 |  % 11
  f4. g8~ g4 af4 | b2 c'2 |  % 12
  d1 | f1 |  % 13
  g1 | af2 a2 |  % 14
  \tuplet 3/2 { c'2 c'2 c'2 } | \tuplet 3/2 { bf2 a2 g2 } |  % 15
  f4. ef8~ ef4 f4 | d1 |  % 16
  bf1~ | bf1~ |  % 17
  bf1~ | bf1 |  % 18
  a1~ | a1~ |  % 19
  a1~ | a1 |  % 20
  bf1~ | bf1~ |  % 21
  bf1~ | bf1 |  % 22
  g1~ | g1~ |  % 23
  g1~ | g1 |  % 24
  \bar "|."
}

propre-cut-bass = {
  \clef bass
  \key d \minor \time 2/2 \tempo 2 = 100
  d,2 r2 | \grace { d,8 } d,2 r2 |  % 1
  \grace { d,8 } d,8 d,8 r4 r2 | \grace { d,8 } d,2 r2 |  % 2
  d,2 r2 | \grace { d,8 } d,2 r2 |  % 3
  \grace { d,8 } d,8 d,8 r4 r2 | \grace { d,8 } d,2 r2 |  % 4
  d,2 r2 | \grace { d,8 } d,2 r2 |  % 5
  \grace { d,8 } d,8 d,8 r4 r2 | \grace { d,8 } d,2 r2 |  % 6
  d,8 d,8 r4 r4. ef,8 | ef,2 r4. e,8 |  % 7
  e,2 r2 | f,1 |  % 8
  d,2 r4 ef,4 | d,2 df,2 |  % 9
  d,4. ef,8 r4 f,4 | ef,2 d,2 |  % 10
  d,2 r4 ef,4 | d,2 df,2 |  % 11
  d,4. ef,8 r4 g,4 | ef,2 d,2 |  % 12
  d,2 r4 ef,4 | d,2 df,2 |  % 13
  d,4. ef,8 r4 f,4 | ef,2 d,2 |  % 14
  d,2 r4 ef,4 | d,2 df,2 |  % 15
  d,4. ef,8 r4 f,4 | r8 g,8 r4 a,2 |  % 16
  ef,1~ | ef,1~ |  % 17
  ef,1~ | ef,1 |  % 18
  d,1~ | d,1~ |  % 19
  d,1~ | d,1 |  % 20
  ef,1~ | ef,1~ |  % 21
  ef,1~ | ef,1 |  % 22
  f,1~ | f,1~ |  % 23
  f,1~ | f,1 |  % 24
  \bar "|."
}

\language "nederlands"

% Middle-school range colour code, on WRITTEN pitch, as in
% Propreantepenultimatum_All.ly.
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

% Sections A (1-16), B (17-32), C (33-48); four bars a line, every section
% on a new page.
form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \mark \default s1*4 \break s1*4 \break s1*4 \break s1*4 \pageBreak
  \mark \default s1*4 \break s1*4 \break s1*4 \break s1*4 \pageBreak
  \mark \default s1*4 \break s1*4 \break s1*4 \break s1*4
}

\header {
  title = \markup \fontsize #-3 "Propreantepenultimatum"
  subtitle = "for Eris — score in cut time"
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
      << \form \msRange g f'' fis a'' { \transpose bes c' \propre-cut-high } >>
    \new Staff \with { instrumentName = "Tbn / Bar" shortInstrumentName = "Tbn" }
      \msRange g, es' f, f' { \propre-cut-mid }
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
      \msRange g,, es g,, f { \propre-cut-bass }
  >>
  \layout { indent = 22\mm short-indent = 10\mm
    \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (minimum-distance . 11) (padding . 2)) } }
  \midi { }
}
