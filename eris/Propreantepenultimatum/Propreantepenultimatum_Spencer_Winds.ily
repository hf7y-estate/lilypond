\version "2.24.0"
% Propreantepenultimatum_Spencer_Winds.ily: what the four winds pages share --
% the Winds page (concert, chords on one staff) and the Flute, Clarinet in B-flat
% and Alto Sax in E-flat parts (one player each, written pitch).
% Included after Propreantepenultimatum_Spencer_Parts.ily.

% ---- the cues before the winds: A1 snare, A2 trombone (with the winds' solo) ----
wwStaffA = #(define-music-function (p) (integer?)
  (let ((tail (windsPlayer p #{ \keepWithTag #'part \windsTail #})))
    #{ \time 3/8
       \repeat volta #(length (a-passes 'winds)) {
       $(make-sequential-music
          (map (lambda (k)
                 (let ((m (if (memv k (assoc-get p winds-entries)) (windsPlayer p (winds-time k)) #{ R4.*3 #})))
                   (if (= k 2) #{ $m \break #} m)))  ; two systems: times 1-2, then 3 and the tail
               '(1 2 3)))
       $tail } #}))
% in 2/2, a rest a whole note long fills its bar: print it as a bar rest (R1)
wholeRestsAsBarRests = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (let ((d (ly:music-property x 'duration #f)))
        (if (and (music-is-of-type? x 'rest-event) d (= (ly:duration-log d) 0) (= (ly:duration-dot-count d) 0))
            (make-music 'MultiMeasureRestMusic 'duration d)
            x)))
    m))
% a cue staff's name: "Cue" over who it cues, in parentheses
#(define-markup-command (cueName layout props who) (markup?)
  (interpret-markup layout props #{ \markup \center-column { "Cue" \concat { "(" #who ")" } } #}))
% the cue scores: repeat counts at cue size
% named staves: LilyPond's default indent for the names (partLayoutTied has none)
namedLayout = \layout { \partLayoutTied indent = 15\mm }
cueLayout = \layout { \namedLayout ragged-right = ##f
  \context { \Score \override TextMark.font-size = #-3 } }
% the three winds as instruments, low to high (Ww 1 the chords' bottom note):
% Ww 1 E-flat alto sax, Ww 2 B-flat clarinet, Ww 3 flute; each staff written
% in its own key, its rests then put near its notes
#(define ww-instruments
   `((1 "Alto Sax in E♭" ,(ly:make-pitch -1 2 -1/2))    ; written a major sixth up
     (2 "Clarinet in B♭" ,(ly:make-pitch -1 6 -1/2))    ; written a major second up
     (3 "Flute" ,(ly:make-pitch 0 0 0))))
% ww-octave-B (the flute's B an octave up) is in the music file
% middle-school ranges, WRITTEN, as semitones from middle C (C4 = 0), read off
% Alfred's grade guidelines (images.alfred.com/submissions/band-guidelines.pdf):
% comfortable = grade 2-2.5 (Belwin Young Band, 1st part), extended = grade 3-3.5
% (player comfortable-low comfortable-high extended-low extended-high)
#(define ww-ranges
   '((1 4 24 2 24)      ; alto sax: E4..C6, then D4..C6
     (2 -5 21 -5 24)    ; clarinet: G3..A5 (2nd part: to Bb4), then G3..C6
     (3 5 27 5 31)      ; flute: F4..Eb6, then F4..G6
     (tpt1 -2 19 -3 21) ; B-flat trumpet 1st part: Bb3..G5, then A3..A5
     (tpt2 -2 14 -3 19) ; 2nd part: Bb3..D5, then A3..G5
     ))
% a note's colour by how far outside the comfortable range it is: black
% inside, orange at the edge of the extended range, red past it
#(define (range-colour st r)
   (let* ((lo (list-ref r 1)) (hi (list-ref r 2)) (elo (list-ref r 3)) (ehi (list-ref r 4))
          (out (cond ((< st lo) (/ (- lo st) (max 1 (- lo elo))))
                     ((> st hi) (/ (- st hi) (max 1 (- ehi hi))))
                     (else 0))))
     (if (<= out 0) #f
         (let ((t (min 1 (exact->inexact out))))   ; 0..1 inside the extended range, 1 past it
           (if (> out 1) (rgb-color 0.9 0 0) (rgb-color 0.95 (* 0.6 (- 1 t)) 0))))))
colourRange = #(define-music-function (p m) (scheme? ly:music?)
  (let ((r (assoc p ww-ranges)))
    (for-each (lambda (n)
                (let ((c (range-colour (ly:pitch-semitones (ly:music-property n 'pitch)) r)))
                  (if c (ly:music-set-property! n 'tweaks
                          (append `((color . ,c) ((Accidental . color) . ,c))
                                  (ly:music-property n 'tweaks))))))
              (extract-typed-music m 'note-event))
    m))
wwStaff = #(define-music-function (p m) (integer? ly:music?)
  (let ((inst (assv p ww-instruments)))
    #{ \new Staff \with { instrumentName = #(cadr inst) \override Beam.stencil = #beam-rest-stub }
         \colourRange #p \restsNearNotes \transpose #(caddr inst) c' { \clef treble #m } #}))
% C for one player: the short score's folded C, that player's note of each chord
wwC = #(define-music-function (p) (integer?)
  #{ \windsPlayer #p \cFold #(list spencer-tpt-two-C spencer-tpt-one-C) #})
wwLayout = \layout { \partLayoutTied indent = 22\mm
  \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
  \context { \Score \override SpacingSpanner.spacing-increment = #2 } }

% A1 and A2 at cue size; a whole rest there (r1) is a bar rest (R1)
% A: who plays before the winds, one pass each (a1 snare, a2 trombone), in 2/2 as written
cueSnare = \score { \new DrumStaff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Snare" drumStyleTable = #percussion-style
                                   \override StaffSymbol.line-count = #1 }
      { \bpm \tempo 2 = 100 \mark \markup \box \bold "A1"
        \counted \cut \spencerDrums \spencer-snare-A \bar "||" }
    \layout { \cueLayout } }
% the trombone solo (Zach, Dec 24): the trombone's own A bars 10-13 (its A
% loop's last four bars), played by one trombone under A1's last four bars
tbnSolo = \dbl $(a-tail spencer-tbn-A)
% A1 as cueSnare, with the trombone solo under its last four bars at full
% size, as \cueTromboneSolo does for the winds (the trombone part)
cueSnareSolo = \score { \new StaffGroup \with { \omit SystemStartBracket } <<
      \new DrumStaff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Snare" drumStyleTable = #percussion-style
          \override StaffSymbol.line-count = #1
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (padding . 2.5)) }
        << { \bpm \tempo 2 = 100 \mark \markup \box \bold "A1" \counted \cut \spencerDrums \spencer-snare-A \bar "||" }
           { \override Staff.BarLine.allow-span-bar = ##f s1*3 \revert Staff.BarLine.allow-span-bar s1*4 } >>
      \new Staff
        << { \stopStaff s1*3 \once \override Staff.BarLine.stencil = ##f \startStaff s1*4 }
           { \once \omit Staff.Clef \once \omit Staff.TimeSignature
             \stopStaff s1*3 \startStaff \set Staff.forceClef = ##t
             \clef bass <>^\markup \italic "solo" \tbnSolo } >>
    >> \layout { \cueLayout } }
% A2, with the winds' solo under the trombone's last four bars: the winds'
% own A bars 10-13 (windsTail, their A loop's last four bars), Ww 2's line only
% (the clarinet solo, Zach, Dec 24: wwSolo), on every wind page, at full size, in 3/8 over the
% 2/2 bars as in the short score, in the key of the page (tr: the
% instrument's written pitch for concert c', as in \transpose).
% Bar lines run through both staves where the solo plays (not before it starts).
wwSolo = \windsPlayer 2 \keepWithTag #'part \windsTail  % the clarinet's (Ww 2) line of the tail
cueTromboneSolo = #(define-scheme-function (tr solo) (ly:pitch? ly:music?) #{
  \score { \new StaffGroup \with { \omit SystemStartBracket } <<
      \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Trombone"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (padding . 2.5)) }
        << { \clef bass \mark \markup \box \bold "A2" \counted \wholeRestsAsBarRests \cut \spencer-tbn-A \bar "||" }
           { \override Staff.BarLine.allow-span-bar = ##f s1*3
             \revert Staff.BarLine.allow-span-bar \once \override Staff.BarLine.allow-span-bar = ##f s1*4 } >>
      \new Staff \with { \override Beam.stencil = #beam-rest-stub printKeyCancellation = ##f }
        << { \stopStaff s1*3 \once \override Staff.BarLine.stencil = ##f \startStaff s1*4 }
           { \once \omit Staff.Clef \once \omit Staff.KeySignature \once \omit Staff.TimeSignature
             \stopStaff s1*3 \startStaff \set Staff.forceClef = ##t
             \clef treble <>^\markup \italic "Clarinet solo"
             \restsNearNotes \transpose #tr c' { \tptSix #solo } } >>
    >> \layout { \cueLayout } } #})
% ---- one player, written pitch (the Flute, Clarinet and Alto Sax parts) -----
% one staff for player p: transposed for its instrument, rests near its notes,
% notes coloured by range
wwPlayerStaff = #(define-music-function (p m) (integer? ly:music?)
  (let ((inst (assv p ww-instruments)))
    #{ \new Staff \with { \override Beam.stencil = #beam-rest-stub }
         \colourRange #p \restsNearNotes \transpose #(caddr inst) c' { \clef treble #m } #}))
wwAMark = \markup \box \bold #(let ((ps (a-passes 'winds))) (format #f "A~a–~a" (car ps) (last ps)))

% ---- cues for the trumpet parts ----------------------------------------------
% A2 without the winds' solo
cueTrombone = \score { \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Trombone" }
      { \clef bass \mark \markup \box \bold "A2" \counted \wholeRestsAsBarRests \cut \spencer-tbn-A \bar "||" }
    \layout { \cueLayout } }
% the chords' notes of the players PS (low to high, as \windsPlayer)
windsPlayers = #(define-music-function (ps m) (list? ly:music?)
  (music-map
    (lambda (x)
      (if (music-is-of-type? x 'event-chord)
          (let* ((els (ly:music-property x 'elements))
                 (notes (sort (filter (lambda (e) (music-is-of-type? e 'note-event)) els)
                              (lambda (a b) (ly:pitch<? (ly:music-property a 'pitch) (ly:music-property b 'pitch)))))
                 (rest (filter (lambda (e) (not (music-is-of-type? e 'note-event))) els)))
            (if (null? notes) x
                (let ((ns (ww-notes-for ps notes)))
                  (if (null? ns) (ww-rest-for x rest)
                      (begin (ly:music-set-property! x 'elements (append ns rest)) x)))))
          x))
    (ly:music-deep-copy #{ \chordRepeats $m #})))
% A3-5 as chords on one staff: each of the three times with the players who
% play it (winds-entries), under the repeat for the winds' passes
wwChordsPass = {
    $(make-sequential-music
       (map (lambda (k)
              (let ((ps (filter (lambda (p) (memv k (assoc-get p winds-entries))) '(1 2 3))))
                (if (= k 2) #{ \windsPlayers #ps $(winds-time k) \break #} #{ \windsPlayers #ps $(winds-time k) #})))
            '(1 2 3)))
    \keepWithTag #'part \windsTail }
wwChordsA = { \time 3/8 \repeat volta #(length (a-passes 'winds)) \wwChordsPass }
% A3: the winds' first pass (the times written out, no repeat), at cue size, in
% the key of the page (tr as for \cueTromboneSolo)
cueWinds = #(define-scheme-function (tr) (ly:pitch?) #{
  \score { \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Winds" }
      \restsNearNotes \transpose #tr c' { \clef treble \cutToSix \mark \markup \box \bold "A3"
        \time 3/8 \wwChordsPass \bar "||" }
    \layout { \cueLayout } } #})

% A4: trumpet 2 alone (Ww 1's line), at cue size, in the key of the page (tr
% as for \cueTromboneSolo): the cue for trumpet 1 and the tuba, who come in at A5
cueTptTwoA = #(define-scheme-function (tr) (ly:pitch?) #{
  \score { \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Trumpet 2" }
      \restsNearNotes \transpose #tr c' { \clef treble \mark \markup \box \bold "A4" \time 3/8
        \tptTwoFour \bar "||" }
    \layout { \cueLayout } } #})
% the same with a solo under it (Zach, Dec 25; trumpet 1's and the tuba's
% pages): the A4 cue in 2/2 bars (one 3/8 bar over each, as in the short
% score), and under its last four bars, full size, SOLO: the page's own A bars
% 10-13 (its lead-in to A5), in 2/2, clef and key of the page included
cueTptTwoSolo = #(define-scheme-function (tr solo) (ly:pitch? ly:music?) #{
  \score { \new StaffGroup \with { \omit SystemStartBracket } <<
      \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Trumpet 2"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (padding . 2.5)) }
        << \restsNearNotes \transpose #tr c' { \clef treble \mark \markup \box \bold "A4" \time 2/2
             \tptSix { \tptTwoFour } \bar "||" }
           { \override Staff.BarLine.allow-span-bar = ##f s1*6 \break s1*3  % two systems: times 1-2, then time 3 and the tail
             \revert Staff.BarLine.allow-span-bar \once \override Staff.BarLine.allow-span-bar = ##f s1*4 } >>
      \new Staff \with { printKeyCancellation = ##f }
        << { \stopStaff s1*9 \once \override Staff.BarLine.stencil = ##f \startStaff s1*4 }
           { \once \omit Staff.Clef \once \omit Staff.KeySignature \once \omit Staff.TimeSignature
             \override Staff.Clef.stencil = ##f  % none at the cue's second system, where the staff is still stopped
             \stopStaff s1*9 \startStaff \revert Staff.Clef.stencil \set Staff.forceClef = ##t
             <>^\markup \italic "solo" #solo } >>
    >> \layout { \cueLayout } } #})
% the solos under it: trumpet 1's A tail; the tuba's, the lower player only (Zach, Dec 25)
tptOneSolo = #(define-music-function (tr) (ly:pitch?) #{ \clef treble \transpose #tr c' \cut $(a-tail spencer-tpt-one-A) #})
tubaSolo = { \clef bass \cut \transpose c c' $(a-tail spencer-tuba-A-line) }  % the octaves' upper note (Zach, 2026-12-25)
% the winds' A3 cue with trumpet 2's solo under its last four bars (its A
% bars 10-13: Ww 1's line of the tail, 3/8), full size, in the page's key
cueWindsSolo = #(define-scheme-function (tr) (ly:pitch?) #{
  \score { \new StaffGroup \with { \omit SystemStartBracket } <<
      \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Winds"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (padding . 2.5)) }
        << \restsNearNotes \transpose #tr c' { \clef treble \cutToSix \mark \markup \box \bold "A3"
             \time 3/8 \wwChordsPass \bar "||" }
           { \override Staff.BarLine.allow-span-bar = ##f s4.*9
             \revert Staff.BarLine.allow-span-bar \once \override Staff.BarLine.allow-span-bar = ##f s4.*4 } >>
      \new Staff \with { \override Beam.stencil = #beam-rest-stub printKeyCancellation = ##f }
        << { \stopStaff s4.*9 \once \override Staff.BarLine.stencil = ##f \startStaff s4.*4 }
           { \once \omit Staff.Clef \once \omit Staff.KeySignature \once \omit Staff.TimeSignature
             \override Staff.Clef.stencil = ##f  % none at the cue's second system, where the staff is still stopped
             \time 3/8 \stopStaff s4.*9 \startStaff \revert Staff.Clef.stencil \set Staff.forceClef = ##t
             \clef treble <>^\markup \italic "solo"
             \restsNearNotes \transpose #tr c' { \tptTwoTailFour } } >>  % the solo: its A4 tail (S4)
    >> \layout { \cueLayout } } #})

% ---- cue for the trombone and tuba parts ---------------------------------------
% B's first bars, which they rest (trumpet 1's first three bars), at cue size,
% named as the A1 cue is ("Cue (Trumpet 1)" as the staff name), with the B box
cueTptOneB = \score { \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = \markup \cueName "Trumpet 1" }
      { \clef treble \time 2/2 \mark \markup \box \bold "B"
        \dbl $(let ((bars (source-bars spencer-tpt-one-B-played))) (make-sequential-music (list (car bars) (cadr bars) (caddr bars))))
        \bar "||" }
    \layout { \cueLayout } }
