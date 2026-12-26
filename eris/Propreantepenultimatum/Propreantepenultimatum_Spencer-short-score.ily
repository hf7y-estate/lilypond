\version "2.24.0"
% Propreantepenultimatum_Spencer-score.ily: the short score's print layout (names,
% indents, section marks). Included by Propreantepenultimatum_Spencer.ly after the music.
% A1-A5 share their music, so the page prints A once, with the pass each player
% comes in on by their name, then B and C. (The MIDI score plays the passes written out.)
% Repeat count after muertos/Style.ily's numRepeats, but at the repeat's start.
numRepeats = #(define-scheme-function (arg) (markup?)
  #{ \textMark \markup { #arg } #})
% Build one book only (for `spencer.sh book`, which runs one LilyPond per book in
% parallel): SPENCER_BOOK=<its \bookOutputSuffix>, e.g. Ww-1 or full, or "-" for
% the file's own book (the short score). Unset, every book is built.
#(define spencer-print-book toplevel-book-handler)
toplevel-book-handler = #(lambda (book)
  (let ((only (getenv "SPENCER_BOOK"))
        (sfx (ly:output-def-lookup (ly:book-paper book) 'output-suffix #f)))
    (if (or (not only) (string-null? only) (equal? only (or sfx "-"))) (spencer-print-book book))))
#(set-global-staff-size 20)
sectionMark = #(define-music-function (letter) (string?)
  #{ \mark \markup \box \bold #letter #})
% A is played five times; each pass prints as one system of the players who come
% in on it, in order (the others keep playing: snare from A1, trombone from A2...).
% A loop the same each time: |: bars 1-4 :| three times, then the tail, bars 13-15.
threeTimes = { \textMark "3×" \bar ".|:" }  % forced: LilyPond leaves a start repeat out at a line start
% the pass's bar numbers, as in the written-out form (15 bars a pass: A1 1, A2 16 ...):
% FIRST at its start and, where it loops bars 1-4, the tail's first bar at FIRST + 12
passBars = #(define-music-function (first) (number?)
  #{ \set Score.currentBarNumber = #first s1*4 \set Score.currentBarNumber = #(+ first 12) #})
% Forte anomalies (FORTE=1 in the environment prints them): note heads off the piece's
% two pitch families (F1 3-7; F2 3-1..3-5, the A-B-flat cells) that one pitch change
% brings in, in red, numbered as on the alternatives page (forte-alternatives.pdf).
#(define forte-on (equal? (getenv "FORTE") "1"))
% (bar position-in-wholes-or-#f pitch-class staff-id-or-#f)
#(define forte-red
   (list (list 30 3/4 7 #f) (list 37 2/3 2 #f) (list 41 2/3 2 #f) (list 52 2/3 2 #f)
         (list 74 0 10 "TptA") (list 82 3/4 3 "Low") (list 85 0 9 "Low")
         (list 87 1/2 7 "Low") (list 87 3/4 7 "Low")))
#(define (Forte_red_engraver ctx)
   (make-engraver
     (acknowledgers
       ((note-head-interface eng grob source)
        (let* ((bar (ly:context-property ctx 'currentBarNumber))
               (pos (ly:moment-main (ly:context-property ctx 'measurePosition)))
               (ev (ly:grob-property grob 'cause))
               (p (and (ly:stream-event? ev) (ly:event-property ev 'pitch #f)))
               (id (ly:context-id ctx)))
          (if (and forte-on (ly:pitch? p)
                   (any (lambda (e)
                          (and (= bar (car e))
                               (or (not (cadr e)) (= pos (cadr e)))
                               (= (modulo (ly:pitch-semitones p) 12) (caddr e))
                               (or (not (cadddr e)) (equal? id (cadddr e)))))
                        forte-red))
              (ly:grob-set-property! grob 'color red)))))))
fNum = #(define-music-function (n) (string?)
  #{ <>^\markup \with-color #red \bold \fontsize #-1 \circle #n #})
forteAt = #(define-music-function (offsets n) (list? string?)
  (if forte-on
      (make-sequential-music
        (let loop ((l offsets) (t 0) (acc '()))
          (if (null? l) (reverse acc)
              (let* ((o (car l)) (d (- o t)))
                (loop (cdr l) o
                  (append (list #{ \fNum #n #}) (if (> d 0) (list (make-music 'SkipEvent 'duration (ly:make-duration 0 0 d))) '()) acc))))))
      (make-sequential-music '())))
forteATwo = \forteAt #'(27/4) "1"
forteAThree = \forteAt #'(20/3 32/3) "2"
forteAFour = \forteAt #'(20/3) "2"
forteAFive = \forteAt #'(5) "3"
forteBhi = #(make-sequential-music '())
forteBlo = << \forteAt #'(25/4) "4" \forteAt #'(17/2) "5" \forteAt #'(11) "6" >>
% A1: the snare
spencerPrintAOne = \new DrumStaff \with { instrumentName = "Snare"
    drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
  << \passBars 1 { \sectionMark "A" \threeTimes \cut \spencerDrums \spencer-snare-A \bar "|." } >>
% A2: the trombone
spencerPrintATwo = \new Staff \with { instrumentName = "Trombone" }
  << \passBars 16 \forteATwo { \clef bass \threeTimes \tbnDetailA \cut \spencer-tbn-A \bar "|." } >>
% the flute (Ww 3) left out: it comes in with trumpet 1 at A5, by a word to the players (OPEN 16)
dropFlute = #(define-music-function (m) (ly:music?)
  (music-filter (lambda (x) (not (eqv? 3 (ly:music-property x 'ww-only #f)))) m))
% a unison in the winds (Ww 1 and 2 on f-sharp', bar 37) as one note head
mergeUnisons = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (if (music-is-of-type? x 'event-chord)
          (ly:music-set-property! x 'elements
            (delete-duplicates (ly:music-property x 'elements)
              (lambda (a b) (and (music-is-of-type? a 'note-event) (music-is-of-type? b 'note-event)
                                 (equal? (ly:music-property a 'pitch) (ly:music-property b 'pitch)))))))
      x)
    (ly:music-deep-copy m)))
% the metric modulations at the winds' 3/8 and back: a 2/2 bar (two halves) = a 3/8 bar (three beamed eighths)
twoHalves = \markup \concat { \note {2} #UP \hspace #0.8 \note {2} #UP }
threeEighths = \markup \rhythm { 8[ 8 8] }
modulationToThreeEight = \markup \concat { \twoHalves \hspace #1 \raise #0.5 "=" \hspace #1 \threeEighths }
modulationToCut = \markup \concat { \threeEighths \hspace #1 \raise #0.5 "=" \hspace #1 \twoHalves }
% A3: the winds, the build growing one player each time (time 1 under time 2,
% both under time 3), then the tail: the countermelody in octaves round Ww 2's line
spencerPrintAThree = \new Staff \with { instrumentName = "Winds" \override Beam.stencil = #beam-rest-stub }
  << \forteAThree { \clef treble \set Score.currentBarNumber = #31 \tempo \modulationToThreeEight \tptSix \dropFlute { \winds-time-one \winds-time-two \winds-time-three \mergeUnisons \keepWithTag #'score \windsTail } \bar "|." } >>
% A4 (bar 46): trumpet 2 (the drums drop out), the build's top each time, then Ww 2's tail (the clarinet doubles it)
spencerPrintAFour = \new Staff \with { instrumentName = "Trumpet 2" \override Beam.stencil = #beam-rest-stub }
  << \forteAFour { \clef treble \set Score.currentBarNumber = #46 <>^\markup \italic "drums drop out" \tptSix \tptTwoFour \bar "|." } >>
% A5: trumpet 1 and the tuba (with the bass drum)
spencerPrintAFive = \new GrandStaff <<
  \new Staff = "TptA" \with { instrumentName = "Trumpet 1" }
    << \passBars 61 \forteAFive { \clef treble \tempo \modulationToCut <>^\markup \italic "drums join" \threeTimes \cut \spencer-tpt-one-A \bar "|." } >>
  \new Staff \with { instrumentName = \markup \left-column { "Tuba" "Drums" } }
    { \clef bass \cut \transpose c c' \spencer-tuba-A-line }  % the octaves' upper note only
>>
% B: high and low trade blocks, one system each; the first three end in a 2/4 bar
spencer-form-print-B = {
  \autoLineBreaksOff
  \sectionMark "B"
  \set Score.currentBarNumber = #76  % B's first bar in the form (after A's 75)
  s1*3 s2 \break s1*3 \break
  \set Score.currentBarNumber = #83 s1*4 \break s1*4
}
% B on a grand staff, SATB stems (where the voices part): trumpet 1 up and the winds down above, the
% trombone up and the tuba down below; with Spencer's long notes (the trumpets' and
% winds' fill under the trombone's blocks), as the parts play them. The winds' lower
% voice takes trumpet 2's own notes in B's first bar, where the winds double trumpet 1;
% from bar 73 the winds' chords hold trumpet 2's notes. \partCombine: one stem
% where the two voices share notes and rhythm, rests merged, two voices only where they part.
spencerPrintB = \new PianoStaff <<
  \new Staff = "High" \with { instrumentName = \markup \left-column { "Trumpets" "Winds" } }
    << \spencer-form-print-B \forteBhi { \clef treble \partCombine << \cut \spencer-tpt-one-B-played { s1*8 s2 s4. \partCombineSoloII s8 s2 s1 \partCombineAutomatic } >>  % bars 85-86: trumpet 1's note is in the winds' chord
         \cut \withFill \spencer-tpt-two-B-high-one \spencer-B-fill-one \spencer-tpt-two-B-two \spencer-tpt-two-B-fill-two } >>
  \new Staff = "Low" \with { instrumentName = \markup \left-column { "Trombone" "Tuba" } }
    << \forteBlo { \clef bass \partCombine << \cut \spencer-tbn-B-played { s1*3 s2 \partCombineApart s1 \partCombineAutomatic s1*6 \partCombineApart s1 \partCombineAutomatic } >> \cut \spencer-tuba-B \bar "|." } >>  % as the parts play them: the trombone's held notes under the trumpets' second block, the tuba from bar 79
>>
spencerPrintLayout = \layout {
    \context { \Staff \consists #Forte_red_engraver }
    \context { \Score \override InstrumentName.self-alignment-X = #LEFT  % the pass numbers in a column
      % a bar number at the start of every system, bar 1 included
      \undo \omit BarNumber barNumberVisibility = #all-bar-numbers-visible
      \override BarNumber.break-visibility = ##(#f #f #t)
      startRepeatBarType = #".|:" endRepeatBarType = #":|." doubleRepeatBarType = #":|.|:" }  % plain repeats (Global.ly flares them)
    % doubled notes and rests are split at the bar lines and tied
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    % French score: a staff that rests for a whole system is left out of it
    \context { \Staff \RemoveAllEmptyStaves  % LilyPond's own staff spacing (Global.ly sets 0)
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1) (stretchability . 5)) }
    \context { \DrumStaff \RemoveAllEmptyStaves }
}
% C: Spencer's closing long notes as four held chords on one grand staff, each
% held over two bars in a 2x repeat (trumpets above, trombone and tuba below)
spencerPrintC = \new PianoStaff \with { instrumentName = "All" }
<<
  \new Staff \concert { \clef treble \time 2/2 \sectionMark "C"
    \set Score.currentBarNumber = #91  % C's first bar in the form
    \bar ".|:"
    \repeat volta 2 { <des' es''>1~ q1 }
    \repeat volta 2 { <d' cis''>1~ q1 }  % Forte 3
    \repeat volta 2 { <des' es''>1~ q1 }
    \repeat volta 2 { <es' c''>1~ q1 } }
  \new Staff \concert { \clef bass \time 2/2
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <d, a>1~ q1 }
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <f, f>1~ q1 } }  % Forte 4
>>
