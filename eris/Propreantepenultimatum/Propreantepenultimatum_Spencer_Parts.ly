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

% ---- Winds: one part for all three players --------------------------------
% A in 6/8 on three staves (Ww 3 top, Ww 1 bottom: the chord's notes), its entry
% pass written out from winds-entries, then the later passes as a repeat. B and C
% as chords on one staff, C folded into the short score's repeats.
#(define winds-later-passes (cdr (a-passes 'winds)))
% each 3x (or 2x) repeat with its count at the end
counted = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (if (and (music-is-of-type? x 'volta-repeated-music) (> (ly:music-property x 'repeat-count) 1))
          (make-sequential-music
            (list x (make-music 'TextMarkEvent 'horizontal-direction LEFT
                      'text (format #f "~a×" (ly:music-property x 'repeat-count)))))
          x))
    m))
% a text span from the first note of m to its last
spanAll = #(define-music-function (m) (ly:music?)
  (let* ((ns (extract-typed-music m 'note-event))
         (add (lambda (n dir) (ly:music-set-property! n 'articulations
                 (cons (make-music 'TextSpanEvent 'span-direction dir) (ly:music-property n 'articulations))))))
    (if (pair? ns) (begin (add (car ns) START) (add (last ns) STOP)))
    m))
% Ww 3's repeat counts are added by \counted round it
wwStaffA = #(define-music-function (p) (integer?)
  (let ((body (windsPlayer p winds-body))
        (tail (windsPlayer p #{ \keepWithTag #'part \windsTail #})))
    #{ \time 6/8
       $(make-sequential-music
          (map (lambda (k) (if (memv k (assoc-get p winds-entries)) (ly:music-deep-copy body) #{ R2.*2 #}))
               '(1 2 3)))
       $(ly:music-deep-copy tail) \bar "||" \time 6/8
       \repeat volta #(length winds-later-passes) { \repeat volta 3 $body $tail } #}))
% C as the short score prints it: each held note (two of Spencer's bars) under a 2x repeat
#(define (c-starts m)  ; the pitch of every other note: each note and its tied-over copy
   (let loop ((ns (extract-typed-music m 'note-event)) (acc '()))
     (if (or (null? ns) (null? (cdr ns))) (reverse acc)
         (loop (cddr ns) (cons (ly:music-property (car ns) 'pitch) acc)))))
cFold = #(define-music-function (lines) (list?)
  (make-sequential-music
    (apply map (lambda ps
                 (let ((ch (lambda () (make-event-chord (map (lambda (pt) (make-music 'NoteEvent 'pitch pt
                                                                  'duration (ly:make-duration 0))) ps)))))
                   #{ \repeat volta 2 { $(ch) ~ $(ch) } #}))
           (map c-starts lines))))
partLayoutTied = \layout {
  indent = 0
  \context { \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.font-size = #2
    endRepeatBarType = #":|." startRepeatBarType = #".|:" doubleRepeatBarType = #":|.|:" }
  \context { \Staff \override InstrumentName.font-size = #-1 }
  \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
    \remove Rest_engraver \consists Completion_rest_engraver }
}
partPaper = \paper { #(set-paper-size "letter") ragged-bottom = ##t ragged-last-bottom = ##t }
\book { \paper { \partPaper } \bookOutputSuffix "Ww" \header { instrument = "Winds" }
  \score { <<
      \new Staff \with { instrumentName = "Ww 3" }
        { \clef treble \key d \minor \tempo \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
          \mark \markup \box \bold "A" \counted \wwStaffA 3 }
      \new Staff \with { instrumentName = "Ww 2" } { \clef treble \key d \minor \wwStaffA 2 }
      \new Staff \with { instrumentName = "Ww 1" } { \clef treble \key d \minor \wwStaffA 1 }
    >> \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \key d \minor \tempo 2 = 100 \mark \markup \box \bold "B" \B-winds \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef treble \key d \minor \time 2/2 \mark \markup \box \bold "C"
      \cFold #(list spencer-tpt-two-C spencer-tpt-one-C) \bar "|." }
    \layout { \partLayoutTied } }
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
\book { \paper { \partPaper } \bookOutputSuffix "Tpt" \header { instrument = "Trumpets (B♭)" }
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
