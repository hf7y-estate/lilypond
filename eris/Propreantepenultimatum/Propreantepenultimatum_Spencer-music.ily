\version "2.24.0"
% Propreantepenultimatum_Spencer-music.ily: the music and print layouts of the Spencer version,
% shared by Propreantepenultimatum_Spencer.ly (short score, MIDI, full score) and
% Propreantepenultimatum_Spencer_Parts.ly (the parts). Defines; prints nothing.
% FORM: A1 snare | A2 + trombone | A3 + winds (one staff, Spencer's trumpet
% melody in 6/8) | A4 trombone, winds and trumpet 2 (snare out) | A5 tutti:
% + trumpet 1, tuba, kick, cymbal, snare | B = Spencer's bars 9-16 | C = his
% bars 17-24. Each A is
% Spencer's bars 1-8; the snare and trombone lines there are rewritten, and the
% kick follows the tuba and trumpets.
%
% Spencer Hitchcock's Propreantepenultimatum as he played it in (MusicXML from
% Logic, propreantepenultimatum.xml), cleaned up for reading. The music below is
% in his note values and 4/4 bars; the score doubles every duration and sets
% cut time, so each of his bars is two 2/2 bars. Concert pitch.
% Drums were exported as pitches (General MIDI note numbers); spencerDrums maps
% them: snare E -> snare, D -> acoustic snare; kick/tom F -> bass drum,
% G -> high floor tom; cymbal C-sharp -> crash, B-flat -> open hi-hat,
% F-sharp -> closed hi-hat.
\include "../Global.ly"

% trumpet 1 A (A5 only; score): d2 r2 | es2 r2 | c4 r4 r4 d4 | d4 es8 d d4 es8 d |,
% four times
spencer-tpt-one-A = {
  \repeat volta 3 { d''4 r4 ees''4 r4 | c''8 r8 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 | }
  d''8 r8 r4 ees''2( | c''4) r8 d''8 |  % score 13-15: d4 r4 r2 | es1( | c2) r4 d4, the trombone's rhythm
}

spencer-tpt-one-B-one = {  % B's systems 1-2 (source bars 9-12)
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 83 and 91 in the trombone's bar-87 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  \time 3/2 b'8. a'16 r8 aes'8 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 83-84: a 3/2 bar with the bar before)
  R1 |  % 11 (low block)
  \time 3/2 R2. \time 2/2 |  % 12 (low block) (score 87-88: a 3/2 bar with the bar before)
}
spencer-tpt-one-B-two = {  % B's systems 3-4 (source bars 13-16)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  \time 3/2 c''8. d''16 r8 ees''8 f''8 f''8 \time 2/2 |  % 14 (score 91-92: a 3/2 bar with the bar before)
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}
spencer-tpt-one-B = { \spencer-tpt-one-B-one \spencer-tpt-one-B-two }


spencer-tpt-two-B-one = {  % B's systems 1-2 (source bars 9-12)
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 83 and 91 in the trombone's bar-87 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  \time 3/2 b'8. a'16 r8 aes'8 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 83-84: a 3/2 bar with the bar before)
  R1 |  % 11 (low block)
  \time 3/2 R2. \time 2/2 |  % 12 (low block) (score 87-88: a 3/2 bar with the bar before)
}
spencer-tpt-two-B-two = {  % B's systems 3-4 (source bars 13-16)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  \time 3/2 c''8. d''16 r8 ees''8 d''8 d''8 \time 2/2 |  % 14 (score 91-92: a 3/2 bar with the bar before)
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}
spencer-tpt-two-B = { \spencer-tpt-two-B-one \spencer-tpt-two-B-two }

% B's low blocks: Spencer's trumpets hold notes under the trombone (his bars
% 11-12, 15-16), fitted to the truncated bars (bar 12 is 3/4 here: d2 fis4).
% The trumpets and the winds play them; the short score's B still prints the
% high blocks only (spencer-tpt-*-B-one/-two).
spencer-tpt-one-B-fill-one = { d'1~ | \time 3/2 d'2 fis'4 \time 2/2 | }
spencer-tpt-one-B-fill-two = { ees''1~ | ees''2 d''2 | }
spencer-tpt-two-B-fill-one = { d'1~ | \time 3/2 d'2 fis'4 \time 2/2 | }
spencer-tpt-two-B-fill-two = { fis'1~ | fis'2 g'2 | }
% a B line with its low-block rests replaced by fill (high: B-one or B-two, whose last two bars are the rests)
#(define (drop-last-two m)  ; the B halves' first two bars (bar 1, then the 3/2 bar with its meter changes)
   (let* ((els (ly:music-property m 'elements))
          (keep (let loop ((e els) (acc '()) (n 0))
                  ;; keep events up to and including the second bar check
                  (cond ((null? e) (reverse acc))
                        ((music-is-of-type? (car e) 'bar-check)
                         (if (= n 1) (reverse (cons (car e) acc)) (loop (cdr e) (cons (car e) acc) (+ n 1))))
                        (else (loop (cdr e) (cons (car e) acc) n))))))
     (make-sequential-music (map ly:music-deep-copy keep))))
withFill = #(define-music-function (one fone two ftwo) (ly:music? ly:music? ly:music? ly:music?)
  (make-sequential-music (list (drop-last-two one) (ly:music-deep-copy fone)
                               (drop-last-two two) (ly:music-deep-copy ftwo))))
spencer-tpt-one-B-played = \withFill \spencer-tpt-one-B-one \spencer-tpt-one-B-fill-one
                                    \spencer-tpt-one-B-two \spencer-tpt-one-B-fill-two
% trumpet 2 plays trumpet 1's high blocks and its own fill
spencer-tpt-two-B-played = \withFill \spencer-tpt-one-B-one \spencer-tpt-two-B-fill-one
                                    \spencer-tpt-one-B-two \spencer-tpt-two-B-fill-two
% the winds: their high blocks, then both trumpets' fill as chords
spencer-winds-B-played = \withFill \spencer-tpt-two-B-one
  { d'1~ | \time 3/2 d'2 fis'4 \time 2/2 | }
  \spencer-tpt-two-B-two
  { <fis' ees''>1~ | q2 <g' d''>2 | }

% trombone A (score): d2 r2 | e2 r2 | f2.( fis4) | R1 | three times, then
% g4 r4 r2 | a1( | b2) r4 cis | cis4 cis8 cis cis4 cis8 cis8 | (the snare's rhythm)
spencer-tbn-A = {
  \repeat volta 3 { d4 r4 e4 r4 | f4.( fis8) r2 | }
  g8 r8 r4 a2( | b4) r8 cis'8 |
}
% trombone A5 (score): d'8 d' r4 d2 | r2 es2 | r4. f8 r4 fis4 | R1 |, three times,
% then the A tail
spencer-tbn-A-five = {
  \repeat volta 3 { d'16 d' r8 d4 r4 ees4 | r8. f16 r8 fis8 r2 | }
  g8 r8 r4 a2( | b4) r8 cis'8 |
}

spencer-tbn-B-one = {  % B's systems 1-2 (source bars 9-12)
  R1 |  % 9 (high block)
  \time 3/2 R2. \time 2/2 |  % 10 (high block; score 83-84: a 3/2 bar with the bar before)
  d8 d d d ees4 ees8 ees8 |  % 11 (first bar: four quarters, the bass drum's rhythm)
  \time 3/2 f8. g16 r8 gis8 b4 \time 2/2 |  % 12 (score 87: f4. g8 r4 gis4; 88: a 3/2 bar with the bar before)
}
spencer-tbn-B-two = {  % B's systems 3-4 (source bars 13-16)
  R1 |  % 13 (high block)
  \time 3/2 R2. \time 2/2 |  % 14 (high block; score 91-92: a 3/2 bar with the bar before)
  c'8 c' c' c' bes4 a8 g8 |  % 15 (first bar: four quarters, as bar 11)
  f8. ees16 r8 f8 c8 d16 c c8 d16 c16 |  % 16 (score 96: c4 d8 c c4 d8 c, the tuba's A bar 4)
}
spencer-tbn-B = { \spencer-tbn-B-one \spencer-tbn-B-two }

% tuba A (score): es8 d4. r2 | es8 d4. r4. d8 | des2 r4 c4 | c4 d8 c c4 d8 c |
% (no slurs, no tie)
spencer-tuba-A = {
  \repeat volta 3 { ees,16 d,8. r4 ees,16 d,8. r8. d,16 | des,4 r8 c,8 c,8 d,16 c, c,8 d,16 c,16 | }
  ees,16 d,8. r4 ees,16 d,8. r8. d,16 | des,4 r8 c,8 |
}

spencer-tuba-B = {
  R1 |  % 9 (B's first four bars: tuba tacet)
  \time 3/2 R2. \time 2/2 |  % 10 (a 3/2 bar with the bar before)
  d,4 r8 ees,8 d,4 cis,4 |  % 11
  \time 3/2 d,8. ees,16 r8 g,8 ees,4 \time 2/2 |  % 12 (score 87-88: a 3/2 bar with the bar before)
  d,4 r8 ees,8 d,4 cis,4 |  % 13
  \time 3/2 d,8. ees,16 r8 f,8 ees,4 \time 2/2 |  % 14 (score 91-92: a 3/2 bar with the bar before)
  d,4 r8 ees,8 d,4 cis,4 |  % 15
  d,8. ees,16 r8 f,8 c,8 d,16 c, c,8 d,16 c,16 |  % 16 (score 96: c4 d8 c c4 d8 c, as A bar 4)
}

% cymbal A (A5 only; score): open hi-hat on beat 1 of each phrase, closed on
% beat 4 of its third bar, then open on 1 and closed on 3 of its fourth bar
% (bes = open, fis = closed)
spencer-cym-A = {
  \repeat volta 3 { bes8 r8 r4 r2 | r4 r8 fis8 bes8 r8 fis8 r8 | }
  bes8 r8 r4 r2 | r4 r8 fis8 |
}

spencer-cym-B = {
  R1 |  % 9
  \time 3/2 R2. \time 2/2 |  % 10 (score 83-84: a 3/2 bar with the bar before)
  R1 |  % 11
  \time 3/2 R2. \time 2/2 |  % 12 (score 87-88: a 3/2 bar with the bar before)
  R1 |  % 13
  \time 3/2 R2. \time 2/2 |  % 14 (score 91-92: a 3/2 bar with the bar before)
  R1 |  % 15
  R1 |  % 16
}

% snare A (score): sn8 sn r4 sn2 | r2 sn2 | r4. sn8 r4 sn4 | r4 \tuplet 3/2 { sn8 sn sn } r2 |
% three times, then sn8 sn r4 sn2 | r2 sn2 | r4. sn8 r4 sn4 | sn4 sn8 sn sn4 sn8 sn8 |
spencer-snare-A = {
  \repeat volta 3 { e,16 e, r8 e,4 r4 e,4 | r8. e,16 r8 e,8 e,8 e,16 e, e,8 e,16 e,16 | }
  e,16 e, r8 e,4 r4 e,4 | r8. e,16 r8 e,8 |
}

spencer-snare-B = {
  R1 |  % 9 (B's first four bars: drums tacet)
  \time 3/2 R2. \time 2/2 |  % 10 (a 3/2 bar with the bar before)
  r4 e,4 r4 e,8 e,8 |  % 11
  \time 3/2 r8. e,16 r8 e,8 r8 e,16 d,16 \time 2/2 |  % 12 (score 87-88: a 3/2 bar with the bar before)
  r4 e,4 r4 e,8 e,8 |  % 13
  \time 3/2 r8. e,16 r8 e,8 r8 e,16 d,16 \time 2/2 |  % 14 (score 91-92: a 3/2 bar with the bar before)
  r4 e,4 r4 e,8 e,8 |  % 15
  r8. e,16 r8 e,8 e,8 e,16 e, e,8 e,16 e,16 |  % 16 (score 96: sn4 sn8 sn sn4 sn8 sn8)
}

% kick A (A5 only): every third score bar bd4. bd8 r4 bd4, every fourth
% the tuba's 4 8 8 4 8 8; the tail's first two score bars (full score 73-74)
% are the tuba's bd8 bd4. r2 | bd8 bd4. r4. bd8
spencer-kick-A = {
  \repeat volta 3 { f,16 f,16 r8 r4 f,16 f,16 r8 r8. f,16 | f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 | }
  f,16 f,8. r4 f,16 f,8. r8. f,16 | f,8. f,16 r8 f,8 |
}

% kick B (score), with the tuba: bd4 bd bd bd | bd2 bd2 | bd4. bd8 r4 bd4 | bd2 bd2 |,
% through the whole B section (replaces Spencer's kick/tom there)
spencer-kick-B = {
  R1 |  % B's first four bars: drums tacet
  \time 3/2 R2. \time 2/2 |  % a 3/2 bar with the bar before
  f,8 f, f, f, f,4 f,4 |
  \time 3/2 f,8. f,16 r8 f,8 f,4 \time 2/2 |  % score 87-88: a 3/2 bar with the bar before
  f,8 f, f, f, f,4 f,4 |
  \time 3/2 f,8. f,16 r8 f,8 f,4 \time 2/2 |  % score 91-92: a 3/2 bar with the bar before
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 |  % score 96: 4 8 8 4 8 8
}

% ---- C: Spencer's bars 17-24 (long notes) -------------------------------------
spencer-tpt-one-C = { ees''1 ~ | ees''1 | d''1 ~ | d''1 | ees''1 ~ | ees''1 | c''1 ~ | c''1 | }
spencer-tpt-two-C = { cis'1 ~ | cis'1 | d'1 ~ | d'1 | cis'1 ~ | cis'1 | ees'1 ~ | ees'1 | }
spencer-tbn-C = { bes1 ~ | bes1 | a1 ~ | a1 | bes1 ~ | bes1 | g1 ~ | g1 | }
spencer-tuba-C = { ees,1 ~ | ees,1 | d,1 ~ | d,1 | ees,1 ~ | ees,1 | f,1 ~ | f,1 | }
spencer-cym-C = { R1 | r2 r4 r8 bes,8 | R1 | r2 r4 bes,8 bes,8 | R1 | r2 r4 r8 bes,8 | R1 | r2 bes,4 bes,4 | }
spencer-snare-C = { \repeat unfold 4 { r4 e,4 r4 e,4 | r4 e,4 r4 e,8 e,8 | } }
% kick C (score): bd4 bd bd bd | bd2 r2 | bd4 bd bd bd | bd4 bd bd2 |, four times
spencer-kick-C = { \repeat unfold 4 { f,8 f, f, f, f,4 r4 | f,8 f, f, f, f,8 f, f,4 | } }
tacetC = { R1*8 }

#(define spencer-drum-map
   '(((2 . 0) . snare) ((1 . 0) . acousticsnare)
     ((3 . 0) . bassdrum) ((4 . 0) . highfloortom)
     ((0 . 1/2) . crashcymbal) ((6 . -1/2) . openhihat) ((3 . 1/2) . closedhihat)))
spencerDrums = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (let ((p (ly:music-property x 'pitch)))
        (if (and (music-is-of-type? x 'note-event) (ly:pitch? p))
            (let ((d (assoc-ref spencer-drum-map
                       (cons (ly:pitch-notename p) (ly:pitch-alteration p)))))
              (if d
                  (make-music 'NoteEvent 'drum-type d
                    'duration (ly:music-property x 'duration)
                    'articulations (ly:music-property x 'articulations))
                  (begin (ly:warning "spencerDrums: unmapped pitch ~a" p) x)))
            x)))
    m))
cut = #(define-music-function (m) (ly:music?)
  #{ \time 2/2 \shiftDurations #-1 #0 $m #})

% A3: the winds' 6/8 lines. One 6/8 bar lasts two
% 2/2 bars; its half-way bar line is hidden in the winds staff and does not reach down.
% Spencer's trumpet melody in 6/8 eighths: each quarter-note triplet becomes a
% beamed group of three; his c8. d16~ d8 es16 d16 bars keep the last note, as a
% sixteenth pair on the group's third eighth; the last bar (score 47-48,
% 63-64, 79-80) ties it over: c8 es e16 f~ f4.
% ---- who plays which pass of A ------------------------------------------------
% The one table for A's passes: the cue list, the MIDI, the scores and the parts
% are all read off it. (key, name in the cue list or #f, the passes it plays)
#(define spencer-a-count 5)
#(define spencer-a-plays
   '((snare "Snare" (1 2 3 5))
     (tbn "Trombone" (2 3 4 5))
     (winds "Winds" (3 4 5))
     (tptTwo "Trumpet 2" (4 5))
     (tptOne "Trumpet 1" (5))
     (tuba "Tuba" (5))
     (kick "Bass Drum" (5))
     (cym #f (5))))
#(define (a-passes key) (caddr (assq key spencer-a-plays)))
#(define (a-plays? key n) (and (memv n (a-passes key)) #t))
% the cue list's lines for pass n: who comes in (+), then who drops out (-)
#(define (a-cue-lines n)
   (let ((named (filter cadr spencer-a-plays)))
     (if (= n 1)
         (map cadr (filter (lambda (r) (memv 1 (caddr r))) named))
         (append
           (map (lambda (r) (string-append "+ " (cadr r)))
                (filter (lambda (r) (and (memv n (caddr r)) (not (memv (- n 1) (caddr r))))) named))
           (map (lambda (r) (string-append "− " (cadr r)))
                (filter (lambda (r) (and (memv (- n 1) (caddr r)) (not (memv n (caddr r))))) named))))))

% ---- the winds: one source for the short score, the parts and the MIDI ------
% The short score prints the winds as chords. \windsPlayer takes one player's
% line out of them, so the parts and the MIDI cannot drift from the page:
% numbered low to high: Ww 1 plays the bottom note, Ww 3 the top, Ww 2 the
% middle (where a chord has two notes Ww 2 shares the bottom with Ww 1; a single
% note is everyone's). Trumpet 2's A line is Ww 1's: it joins Ww 1 in a4.
% The body is the 3x repeat (two 6/8 bars); the tail ends the pass on a 3/8 bar.
winds-body = {
  r8[ <d' f' d''> q] r[ <d' a' d''> <d' bes' d''>] |
  r8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>] r4. |
}
% the tail's 3/8 bar: in the 2/2 score (tag score) a 3/8 sign over one 2/2 bar,
% in a part (tag part) a real 3/8 bar
windsTail = {
  r8[ <f' d''> <g' c''>] r[ <g' c''> bes'] |
  \tag #'score \set Staff.timeSignatureFraction = 3/8 \tag #'part \time 3/8
  r8[ <g' es''> <bes' e''>] |
}
% In a3, where the winds join, the times of the 3x repeat each player plays:
% low to high, Ww 1 alone, then + Ww 2, then + Ww 3. In a4 and a5 all three
% play every time. (The short score numbers the note heads of the first chord
% 1-3, low to high: \numberFirstChord.)
% (player, the times it plays)
#(define winds-entries '((1 1 2 3) (2 2 3) (3 3)))

#(define (winds-note-index player n)  ; a chord's notes, sorted low to high
   (cond ((= player 1) 0) ((= player 3) (- n 1)) ((>= n 3) 1) (else 0)))
windsPlayer = #(define-music-function (player m) (integer? ly:music?)
  (music-map
    (lambda (x)
      (if (music-is-of-type? x 'event-chord)
          (let* ((els (ly:music-property x 'elements))
                 (notes (sort (filter (lambda (e) (music-is-of-type? e 'note-event)) els)
                              (lambda (a b) (ly:pitch<? (ly:music-property a 'pitch)
                                                        (ly:music-property b 'pitch)))))
                 (rest (filter (lambda (e) (not (music-is-of-type? e 'note-event))) els)))
            (if (null? notes) x
                (begin
                  (ly:music-set-property! x 'elements
                    (cons (list-ref notes (winds-note-index player (length notes))) rest))
                  x)))
          x))
    (ly:music-deep-copy #{ \chordRepeats $m #})))
% rehearsal marks for the parts only (the scores have their own, in spencer-form)
partMark = #(define-music-function (txt) (string?) #{ \tag #'part \mark \markup \box \bold #txt #})
% one A pass for one player, in 6/8 units. a3 is written out: the times a player
% does not play are rests (tag score) or, in the part, rests under Ww 1's line
% as cue notes; each time is numbered (1x 2x 3x). a4, a5: the 3x repeat.
windsPass = #(define-music-function (player pass) (integer? integer?)
  (let ((body (windsPlayer player winds-body))
        (tail (windsPlayer player windsTail))
        (cue (windsPlayer 1 winds-body))
        (label (format #f "a~a" pass)))
    (if (= pass (car (a-passes 'winds)))
        (make-sequential-music
          (append
            (list #{ \tag #'part { \time 6/8 \partMark #label } #})
            (map (lambda (k)
                   (let ((tm (format #f "~a×" k)))
                     (if (memv k (assoc-get player winds-entries))
                         #{ $(ly:music-deep-copy body) #}
                         #{ \tag #'score { r2. r2. }
                            \tag #'part << \new CueVoice { \stemUp $(ly:music-deep-copy cue) }
                                           { R2.*2 } >> #})))
                 '(1 2 3))
            (list tail)))
        #{ \tag #'part { \time 6/8 \partMark #label } \repeat volta 3 $body $tail #})))
% an A pass the winds or trumpet 2 sit out, in a 6/8 part
partTacetSix = { \time 6/8 R2.*7 \time 3/8 R4. }
% the winds' first chord on the page: each note head is its player's number in
% a circle, low = 1 (the same numbering as \windsPlayer)
#(define (circled-head n)
   (lambda (grob)
     ;; a black oval the size of a note head, the number in white
     (let ((digit (ly:stencil-aligned-to
                    (ly:stencil-aligned-to
                      (grob-interpret-markup grob (markup #:fontsize -5.5 #:bold (number->string n))) X CENTER) Y CENTER)))
       (ly:stencil-translate-axis
         (ly:stencil-add (make-ellipse-stencil 0.72 0.45 0 #t) (stencil-with-color digit white)) 0.72 X))))
numberFirstChord = #(define-music-function (m) (ly:music?)
  (let ((done #f))
    (music-map
      (lambda (x)
        (if (and (not done) (music-is-of-type? x 'event-chord))
            (let ((notes (sort (filter (lambda (e) (music-is-of-type? e 'note-event))
                                       (ly:music-property x 'elements))
                               (lambda (a b) (ly:pitch<? (ly:music-property a 'pitch)
                                                         (ly:music-property b 'pitch))))))
              (if (>= (length notes) 3)
                  (begin
                    (set! done #t)
                    (for-each (lambda (nt k)
                                (ly:music-set-property! nt 'tweaks
                                  (cons (cons 'stencil (circled-head k)) (ly:music-property nt 'tweaks))))
                              notes (iota (length notes) 1))))
              x)
            x))
      (ly:music-deep-copy #{ \chordRepeats $m #}))))
% tuba B on the page: printed with the trombone (85-88, 93-96); it plays throughout
spencer-tuba-B-print-one = {  % B's systems 1-2
  R1 | \time 3/2 R2. \time 2/2 |
  d,4 r8 ees,8 d,4 cis,4 |
  \time 3/2 d,8. ees,16 r8 g,8 ees,4 \time 2/2 |  % score 87-88: a 3/2 bar with the bar before
}
spencer-tuba-B-print-two = {  % B's systems 3-4
  R1 | \time 3/2 R2. \time 2/2 |
  d,4 r8 ees,8 d,4 cis,4 |
  d,8. ees,16 r8 f,8 c,8 d,16 c, c,8 d,16 c,16 |  % score 96: c4 d8 c c4 d8 c, as A bar 4
}
spencer-tuba-B-print = { \spencer-tuba-B-print-one \spencer-tuba-B-print-two }
% winds and trumpet 2 on one staff, as chords (short score), stems up: trumpet 2 doubles the bottom note
spencer-winds-tpt-print = { \stemUp \repeat volta 3 { \numberFirstChord \winds-body } \keepWithTag #'score \windsTail }
tptSix = #(define-music-function (m) (ly:music?)
  #{ \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 $m \unset Staff.timeSignatureFraction #})  % unset: the score's meter (2/2, 1/2) shows again
% the half-way bar lines of each 6/8 pass hidden, in the passes the table has key play
sixBarsPass = { \repeat unfold 7 { s1 \once \override Staff.BarLine.stencil = ##f \once \override Staff.BarLine.allow-span-bar = ##f s1 } s1 }
sixBarsFor = #(define-music-function (key) (symbol?)
  (make-sequential-music (map (lambda (n) (if (a-plays? key n) (ly:music-deep-copy sixBarsPass) #{ s1*15 #}))
                              (iota spencer-a-count 1))))
sixBarsOneA = \sixBarsFor #'winds
sixBarsTptOneA = \sixBarsFor #'tptTwo
sixBars = { \repeat unfold 2 { \sixBarsOneA s1*14 s2 s1*16 } }
sixBarsTpt = { \repeat unfold 2 { \sixBarsTptOneA s1*14 s2 s1*16 } }
tacetA = { \repeat volta 3 { R1*2 } R1 R2 }  % an A, folded: 3x bars 1-4, then 13-15
tacetB = { \repeat unfold 3 { R1 \time 3/2 R2. \time 2/2 } R1*2 }  % B: three times 2/2 + 3/2, then two 2/2
spencer-words = \lyricmode {
  \override LyricText.extra-spacing-width = #'(-0.5 . 0.5)
  "(matum)"1 \skip 4. pro8 -- pre8 -- an16 -- te16 -- pen8 -- ul16 -- ti16
}
spencer-form-A = {
  \mark \markup \box \bold "A1" s1*4 \break s1*4 \break s1*4 \break s1*3 \break
  \mark \markup \box \bold "A2" s1*4 \break s1*4 \break s1*4 \break s1*3 \break
  \mark \markup \box \bold "A3" s1*4 \break s1*4 \break s1*4 \break s1*3 \break
  \mark \markup \box \bold "A4" s1*4 \break s1*4 \break s1*4 \break s1*3 \break
  \mark \markup \box \bold "A5" s1*4 \break s1*4 \break s1*4 \break s1*3 \break
}
spencer-form-B = { \mark \markup \box \bold "B" s1*3 s2 \break s1*3 s2 \break s1*3 s2 \break s1*4 \break }
spencer-form-C = { \mark \markup \box \bold "C" \repeat unfold 4 { s1*4 \break } }
% spencerForm is the order the sections are played in. Change it here and the
% MIDI, the full score, the parts and the short score's form marks follow.
spencerForm = #'(A B C A B C)
% The short score prints each section once, in this order.
spencerPrintOrder = #'(A B C)
% Form marks: small grey words at the end of a printed section, saying where
% the form goes next ("to A", "then end"). Shown only where the form does not
% simply read on to the next printed section. ##t to show them.
showFormMarks = ##f
spencer-form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff \tempo 2 = 100
  #(make-sequential-music (map (lambda (sec)
       (ly:music-deep-copy (case sec ((A) spencer-form-A) ((B) spencer-form-B) ((C) spencer-form-C))))
     spencerForm))
}

% FORM (the MIDI, the scores and the parts): each A its five passes.
% \passes puts the part-only marks a1-a5 before the five passes of an A.
% \aPasses key m: one pass of A per pass, m where the table has key playing, tacetA
% where not; \aPassesFive also takes the music for the last pass
aPassesFive = #(define-music-function (key m five) (symbol? ly:music? ly:music?)
  (make-sequential-music (append-map (lambda (n)
      (list #{ \partMark #(format #f "a~a" n) #}
            (ly:music-deep-copy (cond ((not (a-plays? key n)) tacetA)
                                      ((= n spencer-a-count) five)
                                      (else m)))))
    (iota spencer-a-count 1))))
aPasses = #(define-music-function (key m) (symbol? ly:music?) #{ \aPassesFive $key $m $m #})
% the winds and trumpet 2: tacet passes in 2/2, the passes they play in 6/8 (tptSix)
sixPasses = #(define-music-function (key pass) (symbol? procedure?)
  (make-sequential-music (map (lambda (n)
      (if (a-plays? key n)
          #{ \tptSix $(pass n) #}
          (if (and (> n 1) (not (a-plays? key (- n 1))))  ; still 2/2: no new meter
              #{ \shiftDurations #-1 #0 { \partMark #(format #f "a~a" n) \tacetA } #}
              #{ \cut { \partMark #(format #f "a~a" n) \tacetA } #})))
    (iota spencer-a-count 1))))
formOf = #(define-music-function (a b c) (ly:music? ly:music? ly:music?)
  (make-sequential-music (map (lambda (sec) (case sec
      ((A) (ly:music-deep-copy a))
      ((B) #{ \partMark "B" $b #})
      ((C) #{ \partMark "C" $c #})))
    spencerForm)))
% winds: a1 and a2 tacet, a3-a5 from windsPass; in the 2/2 score each 6/8 bar spans two bars (tptSix)
throughWinds = #(define-music-function (p) (integer?)
  #{ \sixPasses #'winds #(lambda (n) #{ \windsPass #p #n #}) #})
B-winds = { \cut \spencer-winds-B-played }  % the chords (Winds part)
bWinds = #(define-music-function (p) (integer?) #{ \windsPlayer #p \B-winds #})  % one player (MIDI)
C-winds = { \cut \tacetC }
formWinds = #(define-music-function (p) (integer?) #{ \formOf \throughWinds #p \bWinds #p \C-winds #})
% trumpet 2 in A: Ww 1's line, a4 and a5
tptTwoPass = #(define-music-function (pass) (integer?)
  #{ <>-\tag #'part ^\markup \italic "with Ww 1" \windsPass 1 #pass #})
through-tptTwo = \sixPasses #'tptTwo #(lambda (n) #{ \tptTwoPass #n #})
B-tptTwo = { \cut \spencer-tpt-two-B-played }
C-tptTwo = { \cut \spencer-tpt-two-C }
form-tptTwo = \formOf \through-tptTwo \B-tptTwo \C-tptTwo
through-tptOne = \cut \aPasses #'tptOne \spencer-tpt-one-A
form-tptOne = \formOf \through-tptOne \cut \spencer-tpt-one-B-played \cut \spencer-tpt-one-C
through-tbn = \cut \aPassesFive #'tbn \spencer-tbn-A \spencer-tbn-A-five
form-tbn = \formOf \through-tbn \cut \spencer-tbn-B \cut \spencer-tbn-C
through-tuba = \cut \aPasses #'tuba \spencer-tuba-A
form-tuba = \formOf \through-tuba \cut \spencer-tuba-B \cut \spencer-tuba-C
through-cym = \cut \spencerDrums \aPasses #'cym \spencer-cym-A
form-cym = \formOf \through-cym \cut \spencerDrums \spencer-cym-B \cut \spencerDrums \spencer-cym-C
through-snare = \cut \spencerDrums \aPasses #'snare \spencer-snare-A
form-snare = \formOf \through-snare \cut \spencerDrums \spencer-snare-B \cut \spencerDrums \spencer-snare-C
through-kick = \cut \spencerDrums \aPasses #'kick \spencer-kick-A
form-kick = \formOf \through-kick \cut \spencerDrums \spencer-kick-B \cut \spencerDrums \spencer-kick-C

spencerScore = <<
  \new StaffGroup <<
    \new Staff = "Ww 1" \with { instrumentName = "Winds 1" shortInstrumentName = "Ww 1" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \key d \minor \keepWithTag #'score \formWinds 1 } >>
    \new Staff = "Ww 2" \with { instrumentName = "Winds 2" shortInstrumentName = "Ww 2" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \key d \minor \keepWithTag #'score \formWinds 2 } >>
    \new Staff = "Ww 3" \with { instrumentName = "Winds 3" shortInstrumentName = "Ww 3" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \key d \minor \keepWithTag #'score \formWinds 3 } >>
    \new Staff = "Trumpet 2" \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      << \sixBarsTpt { \clef treble \key d \minor \keepWithTag #'score \form-tptTwo } >>
    \new Staff = "Trumpet 1" \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" midiInstrument = "trumpet" }
      { \clef treble \key d \minor \form-tptOne \bar "|." }
    \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" midiInstrument = "trombone" }
      { \clef bass \key d \minor \form-tbn }
    \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      { \clef bass \key d \minor \form-tuba }
  >>
  \new StaffGroup <<
    \new DrumStaff = "Cymbal" \with { instrumentName = "Cymbal" shortInstrumentName = "Cym" }
      { \form-cym }
    \new DrumStaff = "Snare" \with { instrumentName = "Snare" shortInstrumentName = "S.D." }
      << \spencer-form \form-snare >>
    \new Lyrics { \shiftDurations #-1 #0 \spencer-words }
    \new DrumStaff = "Kick" \with { instrumentName = "Bass Drum / Tom" shortInstrumentName = "B.D." }
      { \form-kick }
  >>
>>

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
    (if (or (not only) (equal? only (or sfx "-"))) (spencer-print-book book))))
#(set-global-staff-size 17)  % the short score's size (the parts file sets its own after the include): fonts for measuring the names
% the two braced staves (A: trumpets 1 + tubas, B: trombones + tubas) sit closer
% than the other staves, and systems further apart than either
bracedPairSpacing = #'((basic-distance . 7.5) (minimum-distance . 6.5) (padding . 1))
% Ragged left: each score is indented just enough for its names (and brace).
% The names are measured here, so the indents follow any change to them.
nameSnA = "Snare"
nameTbnA = "Trombone"
nameWwA = \markup \center-column { "Winds" "Trumpet 2" }
nameTptA = "Trumpet 1"
nameTbaA = \markup \center-column { "Tuba" "Bass Drum" }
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
repeatOpenRoom = #8  % staff spaces: the sign and the gaps either side of it
indentA = #(names-indent-mm (cons nameSnA (+ 1.2 repeatOpenRoom)) (cons nameTbnA (+ 1.2 repeatOpenRoom)) (cons nameWwA (+ 1.2 repeatOpenRoom))
                            (cons nameTptA (+ 2.6 repeatOpenRoom)) (cons nameTbaA (+ 2.6 repeatOpenRoom)))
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
% A's mark, drawn with the cue list, hanging from just below it
formMarkA = #(let ((lines (form-mark-lines 'A)))
  (if (null? lines) (markup #:null)
      #{ \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(28 . -31)
           \general-align #X #RIGHT \general-align #Y #UP \smallMarkText #lines #}))
% A's staves are in the order they come in, top to bottom (trumpet 1 and tuba,
% both in at a5, share a brace). The snare is the top line of both systems;
% the cue list beside A's last system gives a1-a5.
% one row of the cue list: the pass in a fixed-width column, then its lines
#(define-markup-command (cueRow layout props num desc) (markup? markup?)
  (interpret-markup layout props
    #{ \markup \line { \vcenter \pad-to-box #'(0 . 3) #'(0 . 0) \bold #num \vcenter #desc } #}))  % the pass centred on its lines
% rows stacked with an even gap between them, whatever their number of lines
#(define-markup-command (paddedColumn layout props pad args) (number? markup-list?)
  (stack-stencils Y DOWN pad (interpret-markup-list layout props args)))
cueList = #(markup #:small #:override '(baseline-skip . 2.3)
  (make-paddedColumn-markup 3.4
    (map (lambda (n) (make-cueRow-markup (number->string n) (make-column-markup (a-cue-lines n))))
         (iota spencer-a-count 1))))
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
  \once \override Score.TextMark.break-align-symbols = #'(left-edge)
  \once \override Score.TextMark.outside-staff-priority = ##f
  \once \override Score.TextMark.layer = #-5
  % no size, so it takes no room: its right edge 1.6 staff spaces before the staves
  \tweak X-offset #0 \tweak Y-offset #repeatSignY \textMark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
    \translate #'(-1.6 . 0) \general-align #X #RIGHT \bigRepeatOpen
  s1*4 \numRepeats "3×" \break
  % bar numbers as in the written-out form: the first line is bars 1-4 three times
  \set Score.currentBarNumber = #13
  % the short line spaced out to about the width of the first line's bars
  \newSpacingSection \override Score.SpacingSpanner.spacing-increment = #spacingSecondLine
  s1*3 \bar "||"
  \tweak self-alignment-X #LEFT \tweak X-offset #6
  \tweak outside-staff-priority ##f \tweak Y-offset #repeatSignY
  \textEndMark \markup \line { \general-align #Y #CENTER \bigRepeat \hspace #5 \general-align #Y #CENTER \overlay { \formMarkA \cueList } }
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
  \new GrandStaff <<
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
