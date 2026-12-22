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

% Option 3 notation: every duration doubled (16th -> 8th, quarter -> half), so
% each original bar is two bars here (4/4 -> two 4/4, 3/4 -> two 3/4). The
% section-A trumpet is written in 6/8, one 6/8 bar against two low-brass bars;
% every staff keeps its own bar lines, so a line crosses the staves only where
% all of them have one.
% Form A B A B A B A B A C (see Propreantepenultimatum.ly): A written out five
% times for the tuba's countdown ending, boxed letters as in the Eris books,
% four original bars a line, each section on a new line.
form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \tempo 2 = 100
  % A: a system every 4 bars, one per phrase (the fourth is the tail)
  \propre-markA "A1" \repeat unfold 4 { s1*4 \break }
  \propre-markA "A2" \repeat unfold 4 { s1*4 \break }
  \propre-markA "A3" \repeat unfold 4 { s1*4 \break }
  \propre-markA "A4" \repeat unfold 4 { s1*4 \break }
  \propre-markA "A5" \repeat unfold 4 { s1*4 \break }
  \grace s8 \mark #2 s1*2 s2.*2 s1*2 s2.*2 \break s1*2 s2.*2 s1*4
}

% \tempo is two things in 2.24: the printed mark (TempoChangeEvent) and
% \set Score.tempoWholesPerMinute, which MIDI reads; drop both.
#(define (tempo-bit? x)
   (or (music-is-of-type? x 'tempo-change-event)
       (eq? (ly:music-property x 'symbol) 'tempoWholesPerMinute)
       (and (eq? (ly:music-property x 'name) 'ContextSpeccedMusic)
            (let ((e (ly:music-property x 'element)))
              (and (ly:music? e) (eq? (ly:music-property e 'symbol) 'tempoWholesPerMinute))))))
#(define (no-tempo m) (music-filter (lambda (x) (not (tempo-bit? x))) m))
noTempo = #(define-music-function (m) (ly:music?) (no-tempo m))
% Tacets and drums: the parts' whole-bar rests (R) become plain rests here, split at the
% bar lines; R running into B's grace-note downbeat trips per-staff timing.
#(define (mm-to-rests m)
   (music-map (lambda (x)
     (if (music-is-of-type? x 'multi-measure-rest)
         (make-music 'RestEvent 'duration (ly:music-property x 'duration))
         x)) m))
plainRests = #(define-music-function (m) (ly:music?) (mm-to-rests m))
doubled = #(define-music-function (m) (ly:music?) #{ \shiftDurations #-1 #0 \noTempo #m #})

\header {
  title = \markup \fontsize #-3 "Propreantepenultimatum"
  subtitle = "for Eris — score"
  composer = "raw potato"
}

\markup \small \line {
  "Middle-school range (written):" "black = Grade 2,"
  \with-color #(x11-color 'darkorange) "orange = Grade 3 stretch,"
  \with-color #(x11-color 'red) "red = beyond Grade 3"
  "   " \with-url #(string-append "file://" (getcwd) "/" (ly:parser-output-name) ".midi")
    \with-color #(x11-color 'blue) \bold "▶ play MIDI"
}

% A3, A4: trumpet 1, trombone 2 and tuba are in 4/4 against 6/8 in trumpet 2
% and trombone 1. At the half-way bar lines of the 6/8 bars, trumpet 1's bar
% line does not reach down, so only trombone 2 and tuba are joined.
midBars = { s1*32 \repeat unfold 16 { s1 \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
tbnA = { \time 4/2 \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 \propre-mid-A-trip-six }
tptOne = { \time 4/2 \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 \propre-high-A-one-six }
tptTwoDrop = { \time 4/2 \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 \propre-high-A-two-drop-six }
tptTwo = { \time 4/2 \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 \propre-high-A-two-six }

propreScore = <<
  \new StaffGroup <<
    \new Staff \with { instrumentName = "B♭ Tpt 1" shortInstrumentName = "B♭ 1" midiInstrument = "trumpet" }
      << \form \midBars \msRange g f'' fis a'' \plainRests { \transpose bes c' { \clef treble \key d \minor
           \time 4/4 \doubled \propre-tacet-A \doubled \propre-tacet-A
           \doubled \propre-high-A-one-hits \doubled \propre-high-A-one-fill
           \tptOne \time 4/4 \doubled \propre-high-B \bar "|." } } >>
    \new Staff \with { instrumentName = "B♭ Tpt 2" shortInstrumentName = "B♭ 2" midiInstrument = "trumpet" }
      \msRange g f'' fis a'' \plainRests { \transpose bes c' { \clef treble \key d \minor
           \time 4/4 \doubled \propre-tacet-A \doubled \propre-tacet-A
           \tptTwoDrop \tptTwoDrop \tptTwo \time 4/4 \doubled \propre-high-B \bar "|." } }
    \new Staff \with { instrumentName = "Tbn 1" shortInstrumentName = "Tbn 1" midiInstrument = "trombone" }
      \msRange g, es' f, f' \plainRests {
        \doubled { \clef bass \propre-start \propre-tacet-A \propre-tacet-A }
        \tbnA \tbnA \time 4/4 \doubled { \propre-mid-A-ulti \propre-mid-B } \bar "|." }
    \new Staff \with { instrumentName = "Tbn 2" shortInstrumentName = "Tbn 2" midiInstrument = "trombone" }
      \msRange g, es' f, f' \plainRests { \doubled \propre-mid-two }
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      \msRange g,, es g,, f \plainRests { \doubled \propre-bass }
  >>
  \new StaffGroup <<
    \new DrumStaff \with { instrumentName = "Snare" shortInstrumentName = "S.D."
      drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
      { \plainRests \doubled \propre-sn }
    \new DrumStaff \with { instrumentName = "Bass Drum" shortInstrumentName = "B.D."
      drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
      { \plainRests \doubled \propre-bd }
    \new Lyrics \with { \override LyricText.font-series = #'bold \override LyricText.extra-spacing-width = #'(-0.5 . 0.5) } { \shiftDurations #-1 #0 \propre-count }
  >>
>>

\score {
  \propreScore
  \layout { indent = 22\mm short-indent = 10\mm
    \context { \Score \remove Timing_translator }
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    \context { \DrumStaff \consists Timing_translator }
    \context { \DrumVoice \remove Rest_engraver \consists Completion_rest_engraver }
    \context { \Staff \RemoveAllEmptyStaves \consists Timing_translator
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 12) (minimum-distance . 11) (padding . 2)) } }
}

% MIDI: click "▶ play MIDI" in the PDF (opens the .midi with the system player).
% (bar checks are for the page; the MIDI pass, with per-staff meters, drops them)
noBarChecks = #(define-music-function (m) (ly:music?)
  (music-filter (lambda (x) (not (music-is-of-type? x 'bar-check))) m))
\score {
  \noBarChecks \unfoldRepeats \propreScore
  \midi {
    \context { \Score \remove Timing_translator }
    \context { \Staff \consists Timing_translator }
    \context { \DrumStaff \consists Timing_translator }
  }
}
