\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts.ly: one part per player, from the same
% music as the short score (Propreantepenultimatum_Spencer-music.ily).
%
% What the short score hides and the parts show is kept in the music with tags:
% \tag #'part (marks a1-a5 / B / C, the winds' written-out a3 with cue notes,
% "with Ww 1", real 6/8 and 3/8 bars) and \tag #'score (the 2/2 score's version
% of the same bars). Each part is \keepWithTag #'part; the scores and the MIDI
% are \keepWithTag #'score. The winds' lines are taken out of the short score's
% chords by \windsPlayer, and who plays which time of a3 is the one table
% winds-entries, so the short score's numbered note heads, the parts and the
% MIDI are all read off it.
%
% Writes Propreantepenultimatum_Spencer_Parts-<part>.pdf for: Ww-1, Ww-2, Ww-3,
% Tpt-1, Tpt-2, Tbn, Tuba, Perc.
\include "Propreantepenultimatum_Spencer-music.ily"
#(set-global-staff-size 20)  % the .ily sets 17 for the short score

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "Rapa Tato" }

\paper {
  % Global.ly's page headers without its "2026" watermark (as in the short score)
  oddHeaderMarkup = \markup {
    \if \should-print-page-number
      \fill-line { \null
        \unless \on-first-page-of-part \concat { \fromproperty #'header:title " – " \fromproperty #'header:instrument }
        \fromproperty #'page:page-number-string } }
  evenHeaderMarkup = \markup {
    \if \should-print-page-number
      \fill-line { \fromproperty #'page:page-number-string
        \unless \on-first-page-of-part \concat { \fromproperty #'header:title " – " \fromproperty #'header:instrument }
        \null } }
}

% ---- shared part layout ------------------------------------------------------
% a pass the player sits out folds to one multi-bar rest: a repeat with no notes
% in it is written out, so its rests join the ones around it
#(define (has-notes? m) (pair? (extract-typed-music m 'note-event)))
foldTacets = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (if (and (music-is-of-type? x 'volta-repeated-music) (not (has-notes? x)))
          (make-sequential-music
            (map (lambda (i) (ly:music-deep-copy (ly:music-property x 'element)))
                 (iota (ly:music-property x 'repeat-count))))
          x))
    m))
% each 3x (or 2x) repeat gets its count at the end
#(define (count-repeats m)
   (music-map
     (lambda (x)
       (if (and (music-is-of-type? x 'volta-repeated-music) (> (ly:music-property x 'repeat-count) 1))
           (make-sequential-music
             (list x (make-music 'TextMarkEvent 'horizontal-direction RIGHT
                       'text (format #f "~a×" (ly:music-property x 'repeat-count)))))
           x))
     m))
% rests side by side become one multi-bar rest (a rehearsal mark or a meter
% change between them keeps them apart)
#(define (flatten-seq m)
   (if (music-is-of-type? m 'sequential-music)
       (append-map flatten-seq (ly:music-property m 'elements))
       (list m)))
#(define (merge-rests m)
   (music-map
     (lambda (x)
       (if (music-is-of-type? x 'sequential-music)
           (let loop ((els (flatten-seq x)) (acc '()))
             (cond ((null? els) (ly:music-set-property! x 'elements (reverse acc)) x)
                   ((and (pair? acc)
                         (music-is-of-type? (car els) 'multi-measure-rest)
                         (music-is-of-type? (car acc) 'multi-measure-rest))
                    (let ((len (ly:moment-add (ly:music-length (car acc)) (ly:music-length (car els)))))
                      (loop (cdr els)
                            (cons (make-music 'MultiMeasureRestMusic
                                    'duration (ly:make-duration 0 0 (ly:moment-main len)))
                                  (cdr acc)))))
                   (else (loop (cdr els) (cons (car els) acc)))))
           x))
     m))
mergeRests = #(define-music-function (m) (ly:music?) (merge-rests m))
part = #(define-music-function (m) (ly:music?)
  #{ \compressMMRests $(merge-rests (count-repeats #{ \foldTacets \keepWithTag #'part $m #})) #})
% several staves in one part share their repeats, so nothing is unfolded
partKeepRepeats = #(define-music-function (m) (ly:music?)
  #{ \compressMMRests $(merge-rests (count-repeats #{ \keepWithTag #'part $m #})) #})
% the marks print once, on the top staff of a part with several
noMarks = #(define-music-function (m) (ly:music?)
  (music-filter (lambda (x) (not (or (music-is-of-type? x 'mark-event)
                                      (music-is-of-type? x 'text-mark-event)))) m))
partLayout = \layout {
  indent = 0
  \context { \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.font-size = #2
    \override MultiMeasureRest.expand-limit = #1
    endRepeatBarType = #":|." startRepeatBarType = #".|:" doubleRepeatBarType = #":|.|:" }
  % long notes are split at the bar lines and tied
  \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
    \remove Rest_engraver \consists Completion_rest_engraver }
}

% ---- winds: A in its own 6/8 (one 6/8 bar = two of the band's 2/2 bars) --------
partWindsA = #(define-music-function (p) (integer?)
  #{ \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
     \partMark "a1" \partTacetSix \partMark "a2" \partTacetSix
     \windsPass #p 3 \windsPass #p 4 \windsPass #p 5 #})
partWindsB = { \tempo 2 = 100 \partMark "B" \B-winds }
partWinds = #(define-music-function (p) (integer?)
  #{ \partWindsA #p \partWindsB \tempo 2 = 100 \partMark "C" \C-winds
     \partWindsA #p \partWindsB \tempo 2 = 100 \partMark "C" \C-winds \bar "|." #})
% trumpet 2: A in 6/8 too (it plays Ww 1's line in a4 and a5)
partTptTwoA = {
  \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
  \partMark "a1" \partTacetSix \partMark "a2" \partTacetSix \partMark "a3" \partTacetSix
  \tptTwoPass 4 \tptTwoPass 5 }
partTptTwo = { \repeat unfold 2 { \partTptTwoA \tempo 2 = 100 \partMark "B" \B-tptTwo \tempo 2 = 100 \partMark "C" \C-tptTwo } \bar "|." }

% ---- Winds: one part for all three players, in the top half of a page -------
% A in 6/8 over a trombone and a snare cue (their 2/2 bars as 4:3 in 6/8); B in
% 2/2 over a trombone cue; C the two treble lines. Who plays which pass comes
% from spencer-a-plays, who plays which time of the entry pass from winds-entries.
% the chord notes of several players (low = 1), as \windsPlayer does for one
windsPlayers = #(define-music-function (players m) (list? ly:music?)
  (music-map
    (lambda (x)
      (if (music-is-of-type? x 'event-chord)
          (let* ((els (ly:music-property x 'elements))
                 (notes (sort (filter (lambda (e) (music-is-of-type? e 'note-event)) els)
                              (lambda (a b) (ly:pitch<? (ly:music-property a 'pitch)
                                                        (ly:music-property b 'pitch)))))
                 (rest (filter (lambda (e) (not (music-is-of-type? e 'note-event))) els))
                 (idx (sort (delete-duplicates (map (lambda (p) (winds-note-index p (length notes))) players)) <)))
            (if (null? notes) x
                (begin (ly:music-set-property! x 'elements (append (map (lambda (i) (list-ref notes i)) idx) rest)) x)))
          x))
    (ly:music-deep-copy #{ \chordRepeats $m #})))
% the players in at time k of the entry pass
#(define (winds-in-at k) (map car (filter (lambda (r) (memv k (cdr r))) winds-entries)))
#(define winds-later-passes (cdr (a-passes 'winds)))
passMark = #(define-music-function (txt) (string?) #{ \textMark \markup \bold #txt #})
% one 2/2 cue in 6/8: Spencer's half bar (two of the band's 2/2 bars) is a dotted quarter
cueSix = #(define-music-function (m) (ly:music?) #{ \tuplet 4/3 4. { $m } #})
partWwA = {
  \time 6/8 \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
  \mark \markup \box \bold "A"
  \passMark #(number->string (car (a-passes 'winds)))
  #(make-sequential-music (map (lambda (k) #{ \windsPlayers #(winds-in-at k) \winds-body #}) '(1 2 3)))
  \keepWithTag #'part \windsTail \bar "||"
  \time 6/8
  \passMark #(string-join (map number->string winds-later-passes) " ")
  \repeat volta #(length winds-later-passes) { \repeat volta 3 { \winds-body } \keepWithTag #'part \windsTail }
}
cueTbnA = {
  \cueSix \unfoldRepeats \spencer-tbn-A
  \repeat volta #(length winds-later-passes) { \cueSix \spencer-tbn-A }
}
cueSnareA = \spencerDrums {
  \cueSix \unfoldRepeats \spencer-snare-A
  \repeat volta #(length winds-later-passes) { \cueSix \spencer-snare-A }
}
cueStaff = \with { \magnifyStaff #2/3 \omit TupletBracket \omit TupletNumber }
wwLayout = \layout {
  indent = 0 short-indent = 5\mm
  \context { \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    endRepeatBarType = #":|." startRepeatBarType = #".|:" doubleRepeatBarType = #":|.|:" }
  \context { \Staff \override InstrumentName.font-size = #-2 }
  % long notes are split at the bar lines and tied
  \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
    \remove Rest_engraver \consists Completion_rest_engraver }
}
partPaper = \paper { #(set-paper-size "letter") ragged-bottom = ##t ragged-last-bottom = ##t }
\book { \paper { \partPaper } \bookOutputSuffix "Ww" \header { instrument = "Winds" }
  \score { <<
      \new Staff { \clef treble \key d \minor \partWwA }
      \new Staff \with { \cueStaff shortInstrumentName = "Tbn" instrumentName = "Tbn" }
        { \clef bass \key d \minor \time 6/8 \cueTbnA }
      \new DrumStaff \with { \cueStaff shortInstrumentName = "S.D." instrumentName = "S.D."
          drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
        { \time 6/8 \cueSnareA }
    >> \layout { \wwLayout } }
  \score { <<
      \new Staff { \clef treble \key d \minor \tempo 2 = 100 \mark \markup \box \bold "B" \B-winds \bar "||" }
      \new Staff \with { \cueStaff instrumentName = "Tbn" shortInstrumentName = "Tbn" }
        { \clef bass \key d \minor \cut \spencer-tbn-B }
    >> \layout { \wwLayout } }
  \score { \new Staff { \clef treble \key d \minor \mark \markup \box \bold "C"
        << \cut \spencer-tpt-one-C \\ \cut \spencer-tpt-two-C >> \bar "|." }
    \layout { \wwLayout } }
}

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
valveLayout = \layout { \partLayout }

% ---- Trumpets: one part for both, valve numbers, in the top half of a page --
% A: Trumpet 2 in 6/8 (Ww 1's line) over Trumpet 1 in 2/2, one 6/8 bar over two
% 2/2 bars, then trombone and snare cues; B: both, over a trombone cue; C: both.
% The passes each plays come from spencer-a-plays.
#(define tpt-a-passes (a-passes 'tptTwo))  % the passes the A block covers
passNums = #(define-music-function (key) (symbol?)
  #{ <>^\markup \bold #(string-join (map number->string (a-passes key)) " ") #})
% a row of valve numbers centred on its own notes: height still follows pitch,
% but each row stays round its own bar lines
valveRow = #(define-music-function (m) (ly:music?)
  (let* ((ps (map (lambda (e) (ly:pitch-semitones (ly:music-property e 'pitch)))
                  (extract-typed-music m 'note-event)))
         (c (if (null? ps) 12 (round (/ (apply + ps) (length ps))))))
    #{ \override NoteHead.Y-offset = #(lambda (g) (* 1/2 (- (tpt-semis g) c))) $m #}))
tptValveStaff = \with { \valveStaff
  \override VerticalAxisGroup.default-staff-staff-spacing = #'((basic-distance . 12) (padding . 5)) }
% the 6/8 staff's half-way bar lines hidden (one 6/8 bar = two 2/2 bars)
tptSixBars = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f s1 } s1 }  % folded: the 3x body (two 6/8 bars), then the tail (6/8 + 3/8)
partTptA = \score { <<
    \new Staff \with { \tptValveStaff instrumentName = "Tpt 2"
        \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 14) (padding . 5)) }
      << \tptSixBars
         \valveRow \transpose bes c' { \time 2/2 \mark \markup \box \bold "A" \passNums #'tptTwo
           \tptSix { \repeat volta #(length tpt-a-passes)
             { \repeat volta 3 { \windsPlayer 1 \winds-body } \keepWithTag #'score \windsPlayer 1 \windsTail } } } >>
    \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" }
      \valveRow \transpose bes c' { \passNums #'tptOne \repeat volta #(length tpt-a-passes) { \cut \spencer-tpt-one-A } }
    \new Staff \with { \cueStaff instrumentName = "Tbn" }
      { \clef bass \key d \minor \repeat volta #(length tpt-a-passes) { \cut \spencer-tbn-A } }
    \new DrumStaff \with { \cueStaff instrumentName = "S.D."
        drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
      { \repeat volta #(length tpt-a-passes) { \cut \spencerDrums \spencer-snare-A } }
  >> \layout { \wwLayout \context { \Score \override TextMark.font-size = #-1 } } }
\book { \paper { \partPaper } \bookOutputSuffix "Tpt" \header { instrument = "Trumpets (B♭)" }
  \partTptA
  \score { <<
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 2" }
        \valveRow \transpose bes c' { \tempo 2 = 100 \mark \markup \box \bold "B" \B-tptTwo \bar "||" }
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" }
        \valveRow \transpose bes c' { \cut \spencer-tpt-one-B }
      \new Staff \with { \cueStaff instrumentName = "Tbn" }
        { \clef bass \key d \minor \cut \spencer-tbn-B }
    >> \layout { \wwLayout } }
  \score { <<
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 2" }
        \valveRow \transpose bes c' { \mark \markup \box \bold "C" \C-tptTwo \bar "|." }
      \new Staff \with { \tptValveStaff instrumentName = "Tpt 1" }
        \valveRow \transpose bes c' { \cut \spencer-tpt-one-C }
    >> \layout { \wwLayout } }
}

% ---- the books -------------------------------------------------------------------
\book { \bookOutputSuffix "Tbn" \header { instrument = "Trombone" }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \part \form-tbn \bar "|." } \layout { \partLayout } } }
\book { \bookOutputSuffix "Tuba" \header { instrument = "Tuba" }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \part \form-tuba \bar "|." } \layout { \partLayout } } }
\book { \bookOutputSuffix "Perc" \header { instrument = "Percussion" }
  \score { \new StaffGroup <<
      \new DrumStaff \with { instrumentName = "Cym" drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
        { \tempo 2 = 100 \partKeepRepeats \form-cym }
      \new DrumStaff \with { instrumentName = "S.D." drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
        { \noMarks \partKeepRepeats \form-snare }
      \new DrumStaff \with { instrumentName = "B.D." drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
        { \noMarks \partKeepRepeats \form-kick \bar "|." }
    >>
    \layout { \partLayout indent = 12\mm } } }
