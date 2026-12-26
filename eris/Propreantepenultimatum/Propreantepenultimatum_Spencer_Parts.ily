\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts.ily: what every part shares: paper, layout,
% page headers, and the helpers (repeat counts, the bracket over the times a line
% plays, C in the short score's repeats). Each part is its own
% Propreantepenultimatum_Spencer_Parts-<part>.ly, which includes this.
\include "Propreantepenultimatum_Spencer-music.ily"
\include "../../repeat-bars.ily"  % a "||" or "|." where a repeat ends prints ":|."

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

% each 3x (or 2x) repeat with its count at its start, and a start-repeat bar
% line there even at a line's start, where LilyPond would leave it out: the
% count needs its sign
counted = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (if (and (music-is-of-type? x 'volta-repeated-music) (> (ly:music-property x 'repeat-count) 1))
          (make-sequential-music
            (list (make-music 'BarEvent 'bar-type ".|:")
                  (make-music 'TextMarkEvent
                    'text (format #f "~a×" (ly:music-property x 'repeat-count)))
                  x))
          x))
    m))
% a text span from the first note of m to its last
spanAll = #(define-music-function (m) (ly:music?)
  (let* ((ns (extract-typed-music m 'note-event))
         (add (lambda (n dir) (ly:music-set-property! n 'articulations
                 (cons (make-music 'TextSpanEvent 'span-direction dir) (ly:music-property n 'articulations))))))
    (if (pair? ns) (begin (add (car ns) START) (add (last ns) STOP)))
    m))
% C as the short score prints it: each held note (two of Spencer's bars) under a 2x repeat
#(define (c-starts m)  ; the pitch of every other note: each note and its tied-over copy
   (let loop ((ns (extract-typed-music m 'note-event)) (acc '()))
     (if (or (null? ns) (null? (cdr ns))) (reverse acc)
         (loop (cddr ns) (cons (ly:music-property (car ns) 'pitch) acc)))))
cFold = #(define-music-function (lines) (list?)
  (make-sequential-music
   (cons #{ \bar ".|:" #}  ; forced: LilyPond leaves a start repeat out at a score's start
    (apply map (lambda ps
                 (let ((ch (lambda () (make-event-chord (map (lambda (pt) (make-music 'NoteEvent 'pitch pt
                                                                  'duration (ly:make-duration 0))) ps)))))
                   #{ \repeat volta 2 { $(ch) ~ $(ch) } #}))
           (map c-starts lines)))))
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
% ---- A, B, C each printed once ------------------------------------------------
% A's passes as repeats (spencer-a-plays): the outer repeat is the passes the
% part plays; where a line plays only some of them, a bracket over it names
% those times, as on trumpet 1.
% an A line: its 3x repeat, and the tail after it
#(define (a-body m) (ly:music-deep-copy (car (ly:music-property m 'elements))))
#(define (a-tail m) (make-sequential-music (map ly:music-deep-copy (cdr (ly:music-property m 'elements)))))
% "1, 2, 3." : the times of SOME within the passes ALL
#(define (times-label all some)
   (string-append
     (string-join (map (lambda (n) (number->string (+ 1 (list-index (lambda (x) (= x n)) all)))) some) ", ")
     "."))
dbl = #(define-music-function (m) (ly:music?) #{ \shiftDurations #-1 #0 $m #})
% tempo marks. Two switches, set after the include to override:
%   showBPM: the metronome marks (dotted quarter = 50 in 6/8, half = 100 in 2/2)
%   showModulation: where a part goes from 6/8 to 2/2, the relation of the beats
%   (a dotted quarter lasts two half notes), shown in place of the BPM there
showBPM = ##f
showModulation = ##t
#(define (switch name) (ly:parser-lookup name))
bpmSix = \markup { \concat { \general-align #Y #DOWN \note {4.} #UP " = 50" } }
% \bpm: a tempo mark shown only with showBPM
bpm = #(define-music-function (m) (ly:music?)
  (if (switch 'showBPM) m (make-music 'SequentialMusic)))
% modulation marks on one line, the old value on the left, the new on the right
halfPlusHalf = \markup \concat { \note {2} #UP \hspace #0.6 \raise #0.5 "+" \hspace #0.6 \note {2} #UP }
modulationSixToCut = \markup \concat { \note {4.} #UP \hspace #0.8 "=" \hspace #0.8 \halfPlusHalf }
modulationCutToSix = \markup \concat { \halfPlusHalf \hspace #0.8 "=" \hspace #0.8 \note {4.} #UP }
% the 2/2 -> 6/8 change: the modulation with showModulation, else the BPM
cutToSix = #(define-music-function () ()
  (cond ((switch 'showModulation) #{ \tempo \modulationCutToSix #})
        ((switch 'showBPM) #{ \tempo \bpmSix #})
        (else (make-music 'SequentialMusic))))
% the 6/8 -> 2/2 change: the modulation with showModulation, else the BPM
sixToCut = #(define-music-function () ()
  (cond ((switch 'showModulation) #{ \tempo \modulationSixToCut #})
        ((switch 'showBPM) #{ \tempo 2 = 100 #})
        (else (make-music 'SequentialMusic))))
#(define (source-bars m)  ; a line's bars, split at its bar checks
   (let loop ((els (flatten-seq (ly:music-deep-copy m))) (bar '()) (acc '()))
     (cond ((null? els) (reverse (if (null? bar) acc (cons (make-sequential-music (reverse bar)) acc))))
           ((music-is-of-type? (car els) 'bar-check)
            (loop (cdr els) '() (cons (make-sequential-music (reverse bar)) acc)))
           (else (loop (cdr els) (cons (car els) bar) acc)))))
#(define (flatten-seq m)
   (cond ((music-is-of-type? m 'sequential-music)
          (append-map flatten-seq (ly:music-property m 'elements)))
         ((music-is-of-type? m 'repeated-music)  ; written out (snare and kick C are unfolds)
          (append-map flatten-seq (map (lambda (i) (ly:music-deep-copy (ly:music-property m 'element)))
                                       (iota (ly:music-property m 'repeat-count)))))
         (else (list m))))
% line breaks at phrase seams: BARS (from source-bars) as one line of music
% that may break only after a bar holding a 2/4 time (where Spencer's phrases
% end), not at the bar line inside a source bar either; LilyPond picks which seams to use
% (Zach, Dec 24; first on the trombone's B)
#(define (has-two-four? m)
   (let ((found #f))
     (for-some-music
       (lambda (x)
         (if (and (music-is-of-type? x 'time-signature-music)
                  (equal? (cons (ly:music-property x 'numerator) (ly:music-property x 'denominator)) '(2 . 4)))
             (begin (set! found #t) #t) #f))
       m)
     found))
#(define (phrase-end? m)  ; holds a \phraseEnd (-music.ily)
   (let ((found #f))
     (for-some-music (lambda (x) (if (memq 'phrase-end (ly:music-property x 'tags)) (begin (set! found #t) #t) #f)) m)
     found))
#(define (seam-breaks bars)
   (make-sequential-music
     (cons #{ \autoLineBreaksOff #}
       (append-map (lambda (b) (if (or (has-two-four? b) (phrase-end? b)) (list b #{ \allowBreak #}) (list b))) bars))))
% a repeat written out as plain music (each time its own copy), so one bracket can span it all
writtenOut = #(define-music-function (m) (ly:music?) (make-sequential-music (flatten-seq m)))
% B's first bars (Spencer's 9-10: a 2/2 bar, then a 2/2 and a 2/4: the trumpets' high block): the low
passBracket = #(define-music-function (label m) (string? ly:music?)
  #{ \override TextSpanner.direction = #UP
     \override TextSpanner.style = #'line
     \override TextSpanner.bound-details.left.text = \markup \bold #label
     \override TextSpanner.bound-details.left.attach-dir = #LEFT
     \override TextSpanner.bound-details.left-broken.text = ##f
     \override TextSpanner.bound-details.left.stencil-offset = #'(0 . -2)
     \override TextSpanner.bound-details.right.text = \markup \draw-line #'(0 . -2)
     \override TextSpanner.bound-details.right.attach-dir = #RIGHT
     \override TextSpanner.outside-staff-priority = #100
     \spanAll $(ly:music-deep-copy m) #})
markA = \mark \markup \box \bold "A"
markC = \mark \markup \box \bold "C"

