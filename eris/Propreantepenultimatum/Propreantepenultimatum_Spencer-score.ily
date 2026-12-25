\version "2.24.0"
% Propreantepenultimatum_Spencer-score.ily: the short score's print layout (grey letters,
% outlines, names, indents). Included by Propreantepenultimatum_Spencer.ly after the music.
% ---- the printed score -------------------------------------------------------
% A1-A5 share their music, so the page prints them once, with a cue box for who
% plays each time, then B. (The MIDI score
% below plays the passes written out, each with its own players.)
% Repeat count after muertos/Style.ily's numRepeats, but at the repeat's start.
numRepeats = #(define-scheme-function (arg) (markup?)
  #{ \textMark \markup { #arg } #})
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
#(define (name-width m)  ; in staff spaces
   (interval-length
     (ly:stencil-extent
       (interpret-markup $defaultpaper
         (list (ly:output-def-lookup $defaultpaper 'text-font-defaults)) m) X)))
% the names' column starts after the 5's brace (the biggest): gaps of braceGapIn
% (number to brace) and braceGapOut (brace to names), in staff spaces
braceGapIn = #1.8
braceGapOut = #2.2
braceFiveSize = #46
braceFourSize = #22
#(define (brace-room) (name-width (markup #:left-brace braceFiveSize)))
% the pass numbers: bold, larger than the names
#(define-markup-command (passNumber layout props n) (markup?)
  (interpret-markup layout props #{ \markup \fontsize #3 \bold #n #}))
% a pass number, then a curved brace round the names it brings in: the 5's
% brace squashed to SIZE points tall, so it keeps the 5's width and line weight
#(define-markup-command (passBrace layout props n size names) (markup? number? markup?)
  (interpret-markup layout props
    #{ \markup \concat { \vcenter \passNumber #n \hspace #braceGapIn
         \vcenter \scale #(cons 1 (/ size braceFiveSize)) \left-brace #braceFiveSize
         \hspace #braceGapOut \vcenter #names } #}))
% the width a brace and its gaps take: the other names start after it, so all
% the names make one column
#(define-markup-command (passName layout props n text) (markup? markup?)
  (interpret-markup layout props
    #{ \markup \concat { \vcenter \passNumber #n \hspace #(+ braceGapIn braceGapOut (brace-room)) \vcenter #text } #}))
nameSnA = \markup \passName #(entry 'snare) "Snare"
nameTbnA = \markup \passName #(entry 'tbn) "Trombone"
% a line with no number of its own: under the 5's brace, so it starts after it
#(define-markup-command (passNameOff layout props text) (markup?)
  (interpret-markup layout props #{ \markup #text #}))
% the winds' entry and trumpet 2's are two steps: a gap between them
nameWwA = \markup \left-column {
  \passName #(entry 'winds) "Winds"
  \vspace #0.4
  \passBrace #(entry 'tptTwo) #braceFourSize \left-column { "Trumpet 2" "sans Snare" } }
% the 5 and its brace, on the GrandStaff: left of trumpet 1's and the tuba's names,
% the brace spanning them
nameBraceA = \markup \concat { \vcenter \passNumber #(entry 'tptOne) \hspace #braceGapIn \vcenter \left-brace #braceFiveSize }
% the staff names start right of the 5's brace
#(define (brace-five-room) (+ braceGapOut (name-width nameBraceA)))
nameTptA = \markup \concat { \hspace #(brace-five-room) "Trumpet 1" }
nameTbaA = \markup \concat { \hspace #(brace-five-room) \left-column { "Tuba" "Drums" } }
nameHighB = \markup \center-column { "Trumpet" "Winds" }
#(define (names-indent-mm . entries)  ; entries: (markup . room for brace/gap, in staff spaces)
   (* (apply max (map (lambda (e) (+ (name-width (car e)) (cdr e))) entries))
      (/ (* 17 1/4 25.4) 72.27)))
% A's first system has the big opening repeat sign between its names and staves
indentA = #(names-indent-mm (cons nameWwA 1.2) (cons nameTptA 2.6))  % the widest name; room for the brace and a gap
% A's first system: an inch more, the names moved right with the staves (the watermark stays at the margin)
indentAExtra = #25.4
repeatOpenRoom = #9  % staff spaces left of the staves for the opening repeat sign: the names stop short of it
indentAFirst = #(+ indentA indentAExtra)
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
% A is played five times (a1-a5): big repeat signs in the watermark grey, the
% count ("5×") over the opening one (repeat counts go at a repeat's start)
bigRepeat = \markup \with-color \watermarkGrey \concat {
  \general-align #Y #CENTER \override #'(baseline-skip . 3.2) \column { \draw-circle #0.8 #0 ##t \draw-circle #0.8 #0 ##t }
  \hspace #1.2 \general-align #Y #CENTER \filled-box #'(0 . 0.7) #'(0 . 14) #0
  \hspace #1 \general-align #Y #CENTER \filled-box #'(0 . 2.2) #'(0 . 14) #0 }
bigRepeatOpen = \markup \with-color \watermarkGrey \center-column {
  \fontsize #7 \bold #(format #f "~a×" spencer-a-count) \vspace #0.4 \concat {
  \general-align #Y #CENTER \filled-box #'(0 . 2.2) #'(0 . 14) #0
  \hspace #1 \general-align #Y #CENTER \filled-box #'(0 . 0.7) #'(0 . 14) #0
  \hspace #1.2 \general-align #Y #CENTER \override #'(baseline-skip . 3.2) \column { \draw-circle #0.8 #0 ##t \draw-circle #0.8 #0 ##t } } }
repeatSignY = #-20  % the middle of A's second system, in staff spaces below its top staff
% the first LEN of music M (a whole note = 1): sequences cut at LEN, a note
% across it shortened (short score: A's copy of the phrase's first bars)
#(define (take-music m len)
   (let ((L (ly:music-length m)))
     (cond
       ((not (ly:moment<? len L)) (ly:music-deep-copy m))
       ((music-is-of-type? m 'sequential-music)
        (let loop ((els (ly:music-property m 'elements)) (acc '()) (left len))
          (if (or (null? els) (not (ly:moment<? ZERO-MOMENT left)))
              (make-sequential-music (reverse acc))
              (let* ((e (car els)) (el (ly:music-length e)))
                (if (ly:moment<? left el)
                    (loop '() (cons (take-music e left) acc) ZERO-MOMENT)
                    (loop (cdr els) (cons (ly:music-deep-copy e) acc) (ly:moment-sub left el)))))))
       ((music-is-of-type? m 'simultaneous-music)
        (make-simultaneous-music (map (lambda (e) (take-music e len)) (ly:music-property m 'elements))))
       ((ly:music? (ly:music-property m 'element #f))
        (let ((c (ly:music-deep-copy m)))
          (ly:music-set-property! c 'element (take-music (ly:music-property m 'element) len)) c))
       (else  ; a note, rest or chord: shorten it
        (let ((c (ly:music-deep-copy m))
              (f (ly:moment-div len L)))
          (for-each (lambda (x)
                      (let ((d (ly:music-property x 'duration #f)))
                        (if (ly:duration? d)
                            (ly:music-set-property! x 'duration
                              (ly:make-duration (ly:duration-log d) (ly:duration-dot-count d)
                                (* (ly:duration-scale d) (ly:moment-main f)))))))
                    (cons c (extract-typed-music c '(note-event rest-event skip-event))))
          c)))))
takeMusic = #(define-music-function (len m) (ly:moment? ly:music?) (take-music m len))
% an A line (tail first) and, after its 3x, its phrase's first three bars again
% (source units: half a printed bar, so 3/2)
aThenBack = #(define-music-function (m) (ly:music?)
  #{ $m \takeMusic #(ly:make-moment 3/2) $(a-tail-of m) #})
#(define (a-tail-of m) (make-sequential-music (map ly:music-deep-copy (drop-right (ly:music-property m 'elements) 1))))
spencer-form-print-A = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  % no metronome mark (the MIDI's tempo is in spencer-form)
  % no number on bar 1
  \once \omit Score.BarNumber
  % the opening sign sits left of the staves, in the first system's extra indent
  % (no size, so it takes no room)
  \tweak break-align-symbols #'(left-edge) \tweak outside-staff-priority ##f \tweak layer #-5
  \tweak Y-offset #repeatSignY \textMark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
    \translate #'(-2.5 . 0) \general-align #X #RIGHT \general-align #Y #CENTER \bigRepeatOpen
  % two lines, tail first: the 4-bar phrase (bars 1-4), then the 3x repeat
  % (5-13) and, as the way back into the phrase, its first three bars again.
  % Brackets: bars 1-3 the first time only ("1."), the copy every time but the
  % last ("1.–4."): so each pass reads phrase, 3x, and the last ends on the 3x
  \set Score.repeatCommands = #'((volta "1."))
  s1*3 \set Score.repeatCommands = #'((volta #f))
  s1 \break
  % the 3x repeat's count at its start, over a start-repeat bar line (forced:
  % LilyPond leaves it out at a line's start); -||: the double bar ends system 1
  \bar ".|:-||" \numRepeats "3×"
  s1*3
  \set Score.repeatCommands = #'(end-repeat (volta "1.–4."))  % the 3x's end too: repeatCommands replaces it
  s1*3 \set Score.repeatCommands = #'((volta #f)) \bar "||"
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
  \set Score.currentBarNumber = #66  % B's first bar in the form (after A's 65)
  % B: high and low trade blocks, one system each; the first three end in a 2/4 bar (Spencer's half bars); the last ends on A bar 4's tuba figure
  s1*3 s2 \break s1*3
}
spencer-form-print-B-two = { \autoLineBreaksOff \set Score.currentBarNumber = #73 s1*4 \break s1*4 \formMarkEnd #'B #18 }
% Printed order is the order of entry: snare (a1), trombone (a2), winds (a3)
% with trumpet 2 (a4), trumpet 1 and tuba with bass drum (a5).
% A and B print as two scores, so A's short second line can be ragged.
% no bracket at the system start: only trumpets 1 and tubas are braced
spencerPrintA = \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
  \new DrumStaff = "Snare" \with { instrumentName = \nameSnA
      drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
    { \sectionWatermark "A" #indentAFirst \cut \spencerDrums \aThenBack \spencer-snare-A }
  \new Staff = "Trombone" \with { instrumentName = \nameTbnA }
    << \spencer-form-print-A { \clef bass \tbnDetailA \cut \aThenBack \spencer-tbn-A } >>
  % winds and trumpet 2 on one staff, one voice
  \new Staff = "Winds" \with { instrumentName = \nameWwA
                               \override Beam.stencil = #beam-rest-stub }
    { \clef treble \tptSix { \spencer-winds-tpt-print \takeMusic #(ly:make-moment 9/8) \keepWithTag #'score \windsTail } }
  \new GrandStaff \with { instrumentName = \nameBraceA } <<
    \new Staff = "Trumpet 1" \with { instrumentName = \nameTptA \override VerticalAxisGroup.staff-staff-spacing = #bracedPairSpacing }
      { \clef treble \cut \aThenBack \spencer-tpt-one-A }
    \new Staff = "Tuba" \with { instrumentName = \nameTbaA
                                }
      { \clef bass \cut \transpose c c' \aThenBack \spencer-tuba-A-line }  % the octaves' upper note only
  >>
>>
% B: trumpets and winds on one staff (their two lines combined), over trombone and tuba
spencerPrintBStaves = #(define-music-function (form tptOne tptTwo tbn tuba) (ly:music? ly:music? ly:music? ly:music? ly:music?)
  #{ \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar } <<
    \new Staff = "High" \with { instrumentName = \nameHighB }
      << $form { \clef treble \cut \partCombine $tptOne $tptTwo } >>
    \new GrandStaff <<  % trombones and tubas braced
      % they first show on B's second system, which takes the short name
      \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" \override VerticalAxisGroup.staff-staff-spacing = #bracedPairSpacing }
        { \clef bass \cut $tbn }
      \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
        { \clef bass \cut $tuba }
    >>
  >> #})
% the High staff's lower voice: trumpet 2's own notes, and in bar 87 (2/4) the
% winds' d'' with its bes' (the winds there play neither trumpet's note)
spencer-tpt-two-B-print-two = \concert {
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13
  c''8. bes'16 r8 bes'8 | <bes' d''>8 q q q |  % 14
  R1 |  % 15
  R1 |  % 16
}
spencerPrintB = \spencerPrintBStaves \spencer-form-print-B-one
  \spencer-tpt-one-B-one \spencer-tpt-two-B-high-one \spencer-tbn-B-one \spencer-tuba-B-print-one
% the continuation starts mid-B: no meter, and the double bar at the end
spencerPrintBTwo = \spencerPrintBStaves { \once \omit Staff.TimeSignature \spencer-form-print-B-two }
  \spencer-tpt-one-B-two \spencer-tpt-two-B-print-two { \once \omit Staff.TimeSignature \spencer-tbn-B-two }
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
  \new Staff \concert { \clef treble \time 2/2 \sectionWatermark "C" #indentC
    \set Score.currentBarNumber = #81  % C's first bar in the form
    \repeat volta 2 { <cis' es''>1~ q1 }
    \repeat volta 2 { <d' cis''>1~ q1 }  % Forte 3
    \repeat volta 2 { <cis' es''>1~ q1 }
    \repeat volta 2 { <es' c''>1~ q1 } \formMarkEnd #'C #18 }
  \new Staff \concert { \clef bass \time 2/2
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <d, a>1~ q1 }
    \repeat volta 2 { <es, bes>1~ q1 }
    \repeat volta 2 { <f, f>1~ q1 } }  % Forte 4
>>
