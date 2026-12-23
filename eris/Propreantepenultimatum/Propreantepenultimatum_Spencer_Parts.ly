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

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "Rapa Tato"
          subtitle = \markup \fontsize #-6 "Form: A B C A B C" }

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
  #{ \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } \normal-text \small "(a 6/8 bar = two 2/2 bars)" }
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
valveKey = \markup \small \column {
  \line { \bold "Valves only:" each number is the valve combination (0 = open), written B♭ trumpet. }
  \line { Higher on the page = higher note. }
}

% ---- the books -------------------------------------------------------------------
\book { \bookOutputSuffix "Ww-1" \header { instrument = "Winds 1" }
  \score { \new Staff { \clef treble \key d \minor \part \partWinds 1 } \layout { \partLayout } } }
\book { \bookOutputSuffix "Ww-2" \header { instrument = "Winds 2" }
  \score { \new Staff { \clef treble \key d \minor \part \partWinds 2 } \layout { \partLayout } } }
\book { \bookOutputSuffix "Ww-3" \header { instrument = "Winds 3" }
  \score { \new Staff { \clef treble \key d \minor \part \partWinds 3 } \layout { \partLayout } } }
\book { \bookOutputSuffix "Tpt-1" \header { instrument = "Trumpets 1 (B♭)" }
  \markup \valveKey
  \score { \new Staff \with \valveStaff { \part \transpose bes c' { \tempo 2 = 100 \form-tptOne \bar "|." } }
    \layout { \valveLayout } } }
\book { \bookOutputSuffix "Tpt-2" \header { instrument = "Trumpets 2 (B♭)" }
  \markup \valveKey
  \score { \new Staff \with \valveStaff { \part \transpose bes c' \partTptTwo }
    \layout { \valveLayout } } }
\book { \bookOutputSuffix "Tbn" \header { instrument = "Trombones" }
  \score { \new Staff { \clef bass \key d \minor \tempo 2 = 100 \part \form-tbn \bar "|." } \layout { \partLayout } } }
\book { \bookOutputSuffix "Tuba" \header { instrument = "Tubas" }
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
