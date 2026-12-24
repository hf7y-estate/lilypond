\version "2.24.0"
% Propreantepenultimatum_Spencer-score.ily: the short score's print layout (grey letters,
% outlines, names, indents). Included by Propreantepenultimatum_Spencer.ly after the music.
% ---- the printed score -------------------------------------------------------
% A1-A5 share their music, so the page prints them once, with a cue box for who
% plays each time (the trombone shows its A2-A4 line; the A5 figure is for the
% parts), then B. (The MIDI score
% below plays the passes written out, each with its own players.)
% Repeat count after muertos/Style.ily's numRepeats.
numRepeats = #(define-scheme-function (arg) (markup?)
  #{ \textEndMark \markup { #arg } #})
sixBarsPrint = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f
                                      \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
% The rehearsal box sits in the indent, as part of the top staff's name.
% Section letters as watermarks: big grey letters drawn under the staff
% lines and notes, at the upper left of the section in the margin, taking no space. It must
% not reach above its own first staff: an earlier system would be covered.
% INDENT is the score's indent in mm: the mark is placed from the staff's left
% edge, so subtracting the indent lines the letters up on the page.
% Build one book only (for `spencer.sh book`, which runs one LilyPond per book in
% parallel): SPENCER_BOOK=<its \bookOutputSuffix>, e.g. Ww-1 or full, or "-" for
% the file's own book (the short score). Unset, every book is built.
#(define spencer-print-book toplevel-book-handler)
toplevel-book-handler = #(lambda (book)
  (let ((only (getenv "SPENCER_BOOK"))
        (sfx (ly:output-def-lookup (ly:book-paper book) 'output-suffix #f)))
    (if (or (not only) (string-null? only) (equal? only (or sfx "-"))) (spencer-print-book book))))
#(set-global-staff-size 17)  % the short score's size (the parts file sets its own after the include): fonts for measuring the names
% the two braced staves (A: trumpets 1 + tubas, B: trombones + tubas) sit closer
% than the other staves, and systems further apart than either
bracedPairSpacing = #'((basic-distance . 7.5) (minimum-distance . 6.5) (padding . 1))
% Ragged left: each score is indented just enough for its names (and brace).
% The names are measured here, so the indents follow any change to them.
% A's names carry the pass each comes in on (spencer-a-plays), in bold; pass 5's
% number stands by the brace round trumpet 1 and the tuba
#(define (entry key) (number->string (car (a-passes key))))
#(define-markup-command (passName layout props n text) (markup? markup?)
  (interpret-markup layout props #{ \markup \concat { \bold #n \hspace #1 #text } #}))
nameSnA = \markup \passName #(entry 'snare) "Snare"
nameTbnA = \markup \passName #(entry 'tbn) "Trombone"
% a line with no number of its own, under the number column
#(define-markup-command (passNameOff layout props text) (markup?)
  (interpret-markup layout props #{ \markup \concat { \transparent \bold "5" \hspace #1 #text } #}))
nameWwA = \markup \left-column {
  \passName #(entry 'winds) "Winds"
  \passName #(entry 'tptTwo) "Trumpet 2"
  \passNameOff "sans Snare" }
nameTptA = \markup \passNameOff "Trumpet 1"
nameTbaA = \markup \left-column { \passNameOff "Tuba" \passNameOff "Drums" }
% names left-aligned (the A score's layout), so the numbers make a column; the
% brace's 5 sits in it
nameBraceA = \markup \bold #(entry 'tptOne)
nameHighB = \markup \center-column { "Trumpet" "Winds" }
#(define (name-width m)  ; in staff spaces
   (interval-length
     (ly:stencil-extent
       (interpret-markup $defaultpaper
         (list (ly:output-def-lookup $defaultpaper 'text-font-defaults)) m) X)))
#(define (names-indent-mm . entries)  ; entries: (markup . room for brace/gap, in staff spaces)
   (* (apply max (map (lambda (e) (+ (name-width (car e)) (cdr e))) entries))
      (/ (* 17 1/4 25.4) 72.27)))
% A's first system has the big opening repeat sign between its names and staves
repeatOpenRoom = #8  % staff spaces after A's time signatures: the opening sign and a gap either side
indentA = #(names-indent-mm (cons nameWwA 1.2) (cons nameTptA 2.6))  % the widest name; room for the brace and a gap
indentB = #(names-indent-mm (cons nameHighB 2))
shortIndentB = #(names-indent-mm (cons "Tbn" 2.6) (cons "Tba" 2.6))
indentC = #(names-indent-mm (cons "All" 2.6))
watermarkStaffSpaceMm = #(/ (* 17 1/4 25.4) 72.27)  % one staff space at staff size 17
% RAISE lifts the letter (staff spaces), for A over its "Snares start" line
sectionWatermarkRaised = #(define-music-function (letter indent raise) (string? number? number?)
  #{ \once \override Score.RehearsalMark.layer = #-5
     \once \override Score.RehearsalMark.outside-staff-priority = ##f
     \once \override Score.RehearsalMark.break-align-symbols = #'(left-edge)
     \once \override Score.RehearsalMark.self-alignment-X = #LEFT
     \mark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
       \translate #(cons (- -16 (/ (- indent 12) watermarkStaffSpaceMm)) (+ -30 raise))
       \with-color #(x11-color 'grey85)
       \fontsize #18 \bold #letter #})
sectionWatermark = #(define-music-function (letter indent) (string? number?)
  #{ \sectionWatermarkRaised #letter #indent #0 #})
watermarkGrey = #(x11-color 'grey85)
% small grey letters in the watermark style: where the form goes next
smallMarkText = #(define-scheme-function (lines) (markup-list?)
  #{ \markup \with-color \watermarkGrey \bold \fontsize #8
       \override #'(baseline-skip . 4.2) \right-column #lines #})
% drawn at the lower right of a system, ending at its final bar line
smallMarkEnd = #(define-music-function (down lines) (number? markup-list?)
  #{ \once \override Score.TextMark.layer = #-5
     \once \override Score.TextMark.outside-staff-priority = ##f
     \textEndMark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
       \translate #(cons 6 (- down)) \general-align #X #RIGHT \general-align #Y #DOWN \smallMarkText #lines #})
% the form mark for the end of printed section SEC: where the form goes after
% each time SEC is played ("to A", "then end"), or none when it always reads on
#(define (form-mark-lines sec)
   (let* ((exits (let loop ((f spencerForm) (acc '()))
                   (cond ((null? f) (reverse acc))
                         ((eq? (car f) sec)
                          (loop (cdr f) (cons (if (null? (cdr f)) 'end (cadr f)) acc)))
                         (else (loop (cdr f) acc)))))
          (m (memq sec spencerPrintOrder))
          (next (if (and m (pair? (cdr m))) (cadr m) 'end))
          (name (lambda (e) (if (eq? e 'end) "end" (symbol->string e))))
          ;; the same exit twice in a row is said once
          (exits (let loop ((l exits) (acc '()))
                   (cond ((null? l) (reverse acc))
                         ((and (pair? acc) (eq? (car acc) (car l))) (loop (cdr l) acc))
                         (else (loop (cdr l) (cons (car l) acc)))))))
     (if (or (not showFormMarks) (null? exits) (every (lambda (e) (eq? e next)) exits))
         '()
         (cons (string-append "to " (name (car exits)))
               (map (lambda (e) (string-append "then " (name e))) (cdr exits))))))
% at the end of a section's last system (DOWN: staff spaces below its top staff)
formMarkEnd = #(define-music-function (sec down) (symbol? number?)
  (let ((lines (form-mark-lines sec)))
    (if (null? lines) (make-music 'SequentialMusic)
        #{ \smallMarkEnd #down #lines #})))
% A's mark, hanging below the 5× sign
formMarkA = #(let ((lines (form-mark-lines 'A)))
  (if (null? lines) (markup #:null)
      #{ \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(28 . -31)
           \general-align #X #RIGHT \general-align #Y #UP \smallMarkText #lines #}))
% A's staves are in the order they come in, top to bottom (trumpet 1 and tuba,
% both in at a5, share a brace). The names carry the pass numbers (nameSnA...).
% after A's second system: A is played five times (a1-a5), a big repeat sign
% with "5×" over it, in the watermark grey
bigRepeat = \markup \with-color \watermarkGrey \center-column { \fontsize #7 \bold #(format #f "~a×" spencer-a-count) \vspace #0.4 \concat {
  \general-align #Y #CENTER \override #'(baseline-skip . 3.2) \column { \draw-circle #0.8 #0 ##t \draw-circle #0.8 #0 ##t }
  \hspace #1.2 \general-align #Y #CENTER \filled-box #'(0 . 0.7) #'(0 . 14) #0
  \hspace #1 \general-align #Y #CENTER \filled-box #'(0 . 2.2) #'(0 . 14) #0 } }
% the same sign, opening, at the start of A (beside the A watermark)
bigRepeatOpen = \markup \with-color \watermarkGrey \concat {
  \general-align #Y #CENTER \filled-box #'(0 . 2.2) #'(0 . 14) #0
  \hspace #1 \general-align #Y #CENTER \filled-box #'(0 . 0.7) #'(0 . 14) #0
  \hspace #1.2 \general-align #Y #CENTER \override #'(baseline-skip . 3.2) \column { \draw-circle #0.8 #0 ##t \draw-circle #0.8 #0 ##t } }
spacingSecondLine = #1.9  % tuned by eye against the first line
repeatSignY = #-20  % the middle of A's second system, in staff spaces below its top staff
spencer-form-print-A = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \tempo 2 = 100
  % the opening sign sits after the time signatures, in room made for it there
  \once \override Score.TimeSignature.space-alist.first-note = #`(extra-space . ,repeatOpenRoom)
  \once \override Score.TextMark.break-align-symbols = #'(time-signature)
  \once \override Score.TextMark.break-align-anchor-alignment = #RIGHT
  \once \override Score.TextMark.outside-staff-priority = ##f
  \once \override Score.TextMark.layer = #-5
  % no size, so it takes no room: its left edge just after the time signatures
  \tweak Y-offset #repeatSignY \textMark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
    \translate #'(3 . 0) \general-align #X #LEFT \bigRepeatOpen
  s1*4 \numRepeats "3×" \break
  % bar numbers as in the written-out form: the first line is bars 1-4 three times
  \set Score.currentBarNumber = #13
  % the short line spaced out to about the width of the first line's bars
  \newSpacingSection \override Score.SpacingSpanner.spacing-increment = #spacingSecondLine
  s1*3 \bar "||"
  \tweak self-alignment-X #LEFT \tweak X-offset #6
  \tweak outside-staff-priority ##f \tweak Y-offset #repeatSignY
  \textEndMark \markup \line { \general-align #Y #CENTER \bigRepeat \hspace #5 \general-align #Y #CENTER \formMarkA }
}
% B prints as two scores: systems 1-2 with long names, systems 3-4 without
% names or indent (like A's second system)
spencer-form-print-B-one = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \sectionWatermark "B" #indentB
  \set Score.currentBarNumber = #76  % B's first bar in the form (after A's 75)
  % B: high and low trade blocks, one system each; the first three end in a 3/2 bar (Spencer's half bars joined to the bar before); the last ends on A bar 4's tuba figure
  s1*3 s2 \break s1*3 s2
}
spencer-form-print-B-two = { \autoLineBreaksOff \set Score.currentBarNumber = #82 s1*3 s2 \break s1*4 \formMarkEnd #'B #18 }
% A beam that starts on a rest (the winds' r8[ x x]) gets a short stem
% hanging from it over the rest, pointing down at it without touching
#(define (beam-rest-stub grob)
   ;; a beamed rest has a stem of its own with no note heads: draw it short
   (let* ((st (ly:beam::print grob))
          (stems (ly:grob-array->list (ly:grob-object grob 'stems)))
          (bare (filter (lambda (s) (let ((h (ly:grob-object s 'note-heads)))
                                     (or (null? h) (null? (ly:grob-array->list h))))) stems)))
     (if (null? bare) st
         (let* ((sys (ly:grob-system grob))
                (bx (ly:grob-relative-coordinate grob sys X))
                (sx (lambda (s) (- (ly:grob-relative-coordinate s sys X) bx)))
                (pos (ly:grob-property grob 'positions))
                (x0 (sx (car stems))) (x1 (sx (last stems)))
                (slope (if (> x1 x0) (/ (- (cdr pos) (car pos)) (- x1 x0)) 0))
                (th 0.13))
           (fold (lambda (s acc)
                   (let* ((x (+ (sx s) (/ th 2)))
                          (y (+ (car pos) (* slope (- x x0)))))
                     (ly:stencil-add acc
                       (make-filled-box-stencil (cons (- x th) x) (cons (- y 1.95) y)))))
                 st bare)))))
% Printed order is the order of entry: snare (a1), trombone (a2), winds (a3)
% with trumpet 2 (a4), trumpet 1 and tuba with bass drum (a5).
% The 6/8 winds' half-way bar lines are hidden, and the staff above it stops its
% bar lines there, so none crosses the winds staff.
% A and B print as two scores, so A's short second line can be ragged.
midBarsTop = { \repeat unfold 3 { s1 \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
% no bracket at the system start: only trumpets 1 and tubas are braced
spencerPrintA = \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
  \new DrumStaff = "Snare" \with { instrumentName = \nameSnA
      drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
    { \sectionWatermark "A" #indentA \cut \spencerDrums \spencer-snare-A }
  \new Staff = "Trombone" \with { instrumentName = \nameTbnA }
    << \spencer-form-print-A \midBarsTop { \clef bass \key d \minor \cut \spencer-tbn-A } >>
  % winds and trumpet 2 on one staff, one voice
  \new Staff = "Winds" \with { instrumentName = \nameWwA
                               \override Beam.stencil = #beam-rest-stub }
    << \sixBarsPrint { \clef treble \key d \minor \tptSix \spencer-winds-tpt-print } >>
  \new GrandStaff \with { instrumentName = \nameBraceA } <<
    \new Staff = "Trumpet 1" \with { instrumentName = \nameTptA \override VerticalAxisGroup.staff-staff-spacing = #bracedPairSpacing }
      { \clef treble \key d \minor \cut \spencer-tpt-one-A }
    \new Staff = "Tuba" \with { instrumentName = \nameTbaA
                                }
      { \clef bass \key d \minor \cut \spencer-tuba-A }
  >>
>>
% B: trumpets and winds on one staff (their two lines combined), over trombone and tuba
spencerPrintBStaves = #(define-music-function (form tptOne tptTwo tbn tuba) (ly:music? ly:music? ly:music? ly:music? ly:music?)
  #{ \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
    \new Staff = "High" \with { instrumentName = \nameHighB }
      << $form { \clef treble \key d \minor \cut \partCombine $tptOne $tptTwo } >>
    \new GrandStaff <<  % trombones and tubas braced
      % they first show on B's second system, which takes the short name
      \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" \override VerticalAxisGroup.staff-staff-spacing = #bracedPairSpacing }
        { \clef bass \key d \minor \cut $tbn }
      \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
        { \clef bass \key d \minor \cut $tuba }
    >>
  >> #})
spencerPrintB = \spencerPrintBStaves \spencer-form-print-B-one
  \spencer-tpt-one-B-one \spencer-tpt-two-B-one \spencer-tbn-B-one \spencer-tuba-B-print-one
% the continuation starts mid-B: no meter, and the double bar at the end
spencerPrintBTwo = \spencerPrintBStaves { \once \omit Staff.TimeSignature \spencer-form-print-B-two }
  \spencer-tpt-one-B-two \spencer-tpt-two-B-two { \once \omit Staff.TimeSignature \spencer-tbn-B-two }
  { \once \omit Staff.TimeSignature \spencer-tuba-B-print-two \bar "|." }

% white outlines only in the first bar of each system, where the grey letters
% are: the grob's bar (its column's rhythmic-location) against the system's first
#(define (grob-column grob)
   (ly:item-get-column (if (ly:spanner? grob) (ly:spanner-bound grob LEFT) grob)))
#(define (column-bar col)
   (let ((loc (and (ly:grob? col) (ly:grob-property col 'rhythmic-location #f))))
     (and (pair? loc) (car loc))))
#(define (first-bar-whiteout grob)
   (let* ((sys (ly:grob-system grob))
          (cols (if (ly:grob? sys) (ly:grob-array->list (ly:grob-object sys 'columns)) '()))
          (bars (filter-map column-bar cols))
          (col (grob-column grob))
          (mine (column-bar col)))
     ;; the clef, key and time at the line start sit in its first column
     (if (or (and (pair? cols) (eq? col (car cols)))
             (and mine (pair? bars) (= mine (apply min bars))))
         3 #f)))
% set after line breaking, on each system's own copy (a callback on whiteout
% itself can be read, and cached, before the line breaks are known). Clefs,
% keys and time signatures keep a plain outline: their stencils are fixed before
% the breaks, and the ones at a line start are in its first bar anyway.
#(define (first-bar-outline name)
   (let ((orig (assoc-get 'after-line-breaking (assoc-get name all-grob-descriptions) #f)))
     (lambda (g)
       (if (procedure? orig) (orig g))
       (ly:grob-set-property! g 'whiteout (first-bar-whiteout g)))))
spencerPrintLayout = \layout { indent = 0 short-indent = 0
    % a white outline around braces, clefs, notes and names, so they read over
    % the grey letters. They sit on layer -1: above the letters (-5), below the
    % staff lines (0), so the outline never cuts a staff line.
    \context { \Score
      \override InstrumentName.whiteout = #3 \override InstrumentName.whiteout-style = #'outline \override InstrumentName.layer = #-1
      \override SystemStartBrace.whiteout = #3 \override SystemStartBrace.whiteout-style = #'outline \override SystemStartBrace.layer = #-1
      \override SystemStartBracket.whiteout = #3 \override SystemStartBracket.whiteout-style = #'outline \override SystemStartBracket.layer = #-1
      \override SystemStartBar.whiteout = #3 \override SystemStartBar.whiteout-style = #'outline \override SystemStartBar.layer = #-1
      \override Clef.whiteout = #3 \override Clef.whiteout-style = #'outline \override Clef.layer = #-1
      \override KeySignature.whiteout = #3 \override KeySignature.whiteout-style = #'outline \override KeySignature.layer = #-1
      \override TimeSignature.whiteout = #3 \override TimeSignature.whiteout-style = #'outline \override TimeSignature.layer = #-1
      \override Accidental.after-line-breaking = #(first-bar-outline 'Accidental) \override Accidental.whiteout-style = #'outline \override Accidental.layer = #-1
      \override Rest.after-line-breaking = #(first-bar-outline 'Rest) \override Rest.whiteout-style = #'outline \override Rest.layer = #-1
      \override MultiMeasureRest.after-line-breaking = #(first-bar-outline 'MultiMeasureRest) \override MultiMeasureRest.whiteout-style = #'outline \override MultiMeasureRest.layer = #-1
      \override NoteHead.after-line-breaking = #(first-bar-outline 'NoteHead) \override NoteHead.whiteout-style = #'outline \override NoteHead.layer = #-1
      \override Dots.after-line-breaking = #(first-bar-outline 'Dots) \override Dots.whiteout-style = #'outline \override Dots.layer = #-1
      \override Beam.after-line-breaking = #(first-bar-outline 'Beam) \override Beam.whiteout-style = #'outline \override Beam.layer = #-1
      \override Flag.after-line-breaking = #(first-bar-outline 'Flag) \override Flag.whiteout-style = #'outline \override Flag.layer = #-1
      \override Tie.after-line-breaking = #(first-bar-outline 'Tie) \override Tie.whiteout-style = #'outline \override Tie.layer = #-1
      \override Slur.after-line-breaking = #(first-bar-outline 'Slur) \override Slur.whiteout-style = #'outline \override Slur.layer = #-1 }
    % a bar number at the start of every system, bar 1 included
    \context { \Score \undo \omit BarNumber barNumberVisibility = #all-bar-numbers-visible
      \override BarNumber.break-visibility = ##(#f #f #t) }
    \context { \Score startRepeatBarType = #".|:" endRepeatBarType = #":|." doubleRepeatBarType = #":|.|:" }  % plain repeats, no flared brackets (Global.ly sets [|: :|] :|][|:)
    % doubled notes and rests are split at the bar lines and tied
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    % French score: a staff that rests for a whole system is left out of it
    \context { \Staff \RemoveAllEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
    \context { \DrumStaff \RemoveAllEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 7) (minimum-distance . 6) (padding . 1.5)) }
}
% C on the page: Spencer's closing long notes as four held chords on one grand
% staff, one system, justified: each chord held over two bars in a 2x repeat
% (trumpets above, trombone and tuba below); named All
spencerPrintC = \new PianoStaff \with { instrumentName = "All" }
<<
  \new Staff { \clef treble \key d \minor \time 2/2 \sectionWatermark "C" #indentC
    \set Score.currentBarNumber = #89  % C's first bar in the form
    \repeat volta 2 { <cis' es''>1~ q1 }
    \repeat volta 2 { <d' d''>1~ q1 }
    \repeat volta 2 { <cis' es''>1~ q1 }
    \repeat volta 2 { <es' c''>1~ q1 } \formMarkEnd #'C #18 }
  \new Staff { \clef bass \key d \minor \time 2/2
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <d, a>1~ q1 }
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <f, g>1~ q1 } }
>>
