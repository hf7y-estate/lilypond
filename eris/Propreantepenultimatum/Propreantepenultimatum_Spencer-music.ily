\version "2.24.0"
% Propreantepenultimatum_Spencer-music.ily: the music of the Spencer version, and the MIDI score,
% shared by Propreantepenultimatum_Spencer.ly (short score, MIDI, full score) and
% Propreantepenultimatum_Spencer_Parts.ily (the parts). Defines; prints nothing.
% FORM: A1 snare | A2 + trombone | A3 + winds (one staff, Spencer's trumpet
% melody, now in 3/8) | A4 trombone, winds and trumpet 2 (snare out) | A5 tutti:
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
% cautionary accidentals (Zach, Dec 24): an accidental from the bar before is
% cancelled, as are other octaves' (there is no key signature); printed without
% parentheses (Zach, 2026-12-25).
% Set here, before any \layout is defined, so every score, part and cue has it.
\layout { \context { \Score \accidentalStyle modern-cautionary
                      \override AccidentalCautionary.parenthesized = ##f } }

% ---- concert key: Spencer's D moved down a fourth to A minor --------------------
% Every pitched line below is written in Spencer's D (the comments name his
% pitches) and wrapped in \concert, which sounds it in A (Zach, Dec 24: A
% minor; it was B-flat before). The respelling (C-flat -> B, B-double-flat ->
% A, E-sharp -> F; the LilyPond manual's naturalize, as z/natural-transpose.ily)
% runs on every score's music after each page's own transposition
% (toplevel-music-functions), so each page is spelled from its own pitches.
% Drums are not moved (their pitches are drum codes: spencerDrums).
#(define (naturalize-pitch p)
   (let ((o (ly:pitch-octave p)) (a (* 4 (ly:pitch-alteration p))) (n (ly:pitch-notename p)))
     (cond ((and (> a 1) (or (= n 6) (= n 2))) (set! a (- a 2)) (set! n (+ n 1)))
           ((and (< a -1) (or (= n 0) (= n 3))) (set! a (+ a 2)) (set! n (- n 1))))
     (cond ((> a 2) (set! a (- a 4)) (set! n (+ n 1)))
           ((< a -2) (set! a (+ a 4)) (set! n (- n 1))))
     (if (< n 0) (begin (set! o (- o 1)) (set! n (+ n 7))))
     (if (> n 6) (begin (set! o (+ o 1)) (set! n (- n 7))))
     (ly:make-pitch o n (/ a 4))))
#(define (naturalize m)
   (let ((es (ly:music-property m 'elements)) (e (ly:music-property m 'element)) (p (ly:music-property m 'pitch)))
     (if (pair? es) (ly:music-set-property! m 'elements (map naturalize es)))
     (if (ly:music? e) (ly:music-set-property! m 'element (naturalize e)))
     (if (ly:pitch? p) (ly:music-set-property! m 'pitch (naturalize-pitch p)))
     m))
concertFrom = #(ly:make-pitch -1 1 0)   % d
concertTo = #(ly:make-pitch -2 5 0)  % a below (a,): a fourth down
concert = #(define-music-function (m) (ly:music?)
  (ly:music-transpose (ly:music-deep-copy m) (ly:pitch-diff concertTo concertFrom)))
#(set! toplevel-music-functions (append toplevel-music-functions (list naturalize)))

% trumpet 1 A (A5 only; score): d2 r2 | es2 r2 | c4 r4 r4 d4 | d4 es8 d d4 es8 d |,
% three times, then the tail
% \spNew: a note of Spencer's Dec 25 (new or changed against the chart before it),
% coloured while showSpencerNew is ##t (Zach, 2026-12-25: "use colors to show")
showSpencerNew = ##f
spencerBlue = #(rgb-color 0.05 0.35 0.85)
spNew = #(define-music-function (m) (ly:music?)
  (if showSpencerNew
      (for-each (lambda (e) (ly:music-set-property! e 'tweaks
                  (cons (cons 'color spencerBlue) (ly:music-property e 'tweaks))))
                (extract-typed-music m 'note-event)))
  m)
spencer-tpt-one-A = \concert {
  \repeat volta 3 { d''4 r4 ees''4 r4 | cis''4 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 | }  % bar 3 in the tuba's rhythm, c2 r4 d4 (Zach, 2026-12-26; was cis4 r r d); bar 4 back in the loop (Zach, 2026-12-26)
  d''8 r8 r4 dis''2( | e''4) r8 d''8 |  % tail bars 13-15; bar 15 as the tuba's, e2 r4 d4 (Zach, 2026-12-26; was e2 r2)  % score 10-13: d4 r4 r2 | dis1( | e2) r2 | then bar 4
}

% B (Dec 24): bar 12's 2/4 half (score 73) is dropped; bar 14 is Spencer's whole
% bar again (score 76, was a 2/2 and a 2/4). \phraseEnd marks where a part may
% break its line (seam-breaks, the parts file).
phraseEnd = \tag #'phrase-end <>
spencer-tpt-one-B-one = \concert {  % B's systems 1-2 (source bars 9-12)
  % bars 76-79: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 78 and 86 in the trombone's bar-82 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8. a'16 r8 aes'8 | \time 2/4 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (a 2/2 and a 2/4 bar)
  R1 |  % 11 (low block)
  R2 |  % 12 (low block; its 2/4 bar dropped, Dec 24)
}
spencer-tpt-one-B-two = \concert {  % B's systems 3-4 (source bars 13-16)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  c''8. d''16 r8 ees''8 | \spNew d''8 \spNew d'' \spNew d'' \spNew d'' \phraseEnd |  % 14 (Dec 24: Spencer's whole bar, no longer cut to a 2/4); bar 76 concert A4 (was C5: Spencer, Dec 25, S9; the C is the winds')
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}


spencer-tpt-two-B-one = \concert {  % B's systems 1-2 (source bars 9-12)
  % bars 76-79: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 78 and 86 in the trombone's bar-82 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8. a'16 r8 aes'8 | \time 2/4 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (a 2/2 and a 2/4 bar)
  R1 |  % 11 (low block)
  R2 |  % 12 (low block; its 2/4 bar dropped, Dec 24)
}
spencer-tpt-two-B-two = \concert {  % B's systems 3-4 (source bars 13-16)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  c''8. <bes' c'' d''>16 r8 <bes' cis'' ees''>8 | <bes' d'' f''>8 q q q \phraseEnd |  % 14 (Dec 24: Spencer's whole bar, no longer cut to a 2/4); bar 75 Zach, Dec 24: concert g'4. <f' g' a'>8 r4 <f' gis' bes'>4 (was g'4. a'8 r4 bes'4)  % bar 76: the short score's chord (concert F A C, Ww 1-3; was A for all three, the trumpets' F and C beside it), Dec 24
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}

% B's low blocks: Spencer's trumpets hold notes under the trombone (his bars
% 11-12, 15-16), fitted to the truncated bars (bar 12 is 3/4 here).
% The trumpets and the winds play them; the short score's B still prints the
% high blocks only (spencer-tpt-*-B-one/-two).
% the first low block in the winds' rhythm (score: d1~ d2 r2 | d1( | fis4) r4), at Zach's word
spencer-B-fill-one = \concert { d'2~ d'4 r4 | d'2 \phraseEnd | }  % (its 2/4 bar, fis, dropped Dec 24)
spencer-tpt-one-B-fill-one = \spencer-B-fill-one
spencer-tpt-one-B-fill-two = \concert { ees''2~ ees''2~ | ees''4 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 | }
spencer-tpt-two-B-fill-one = \spencer-B-fill-one
spencer-tpt-two-B-fill-two = \concert { fis'2~ fis'2~ | fis'4 r8 g'8 g'8 g'16 g' g'8 g'16 g'16 | }  % trumpet 1's rhythm
% a B line with its low-block rests replaced by fill (high: B-one or B-two, whose last two bars are the rests)
#(define (drop-last-two m)  ; the B halves' first two bars (bar 1, then bar 2 as a 2/2 and a 2/4 bar)
   (let* ((els (ly:music-property m 'elements))
          (keep (let loop ((e els) (acc '()) (n 0))
                  ;; keep events up to and including the third bar check
                  (cond ((null? e) (reverse acc))
                        ((music-is-of-type? (car e) 'bar-check)
                         (if (= n 2) (reverse (cons (car e) acc)) (loop (cdr e) (cons (car e) acc) (+ n 1))))
                        (else (loop (cdr e) (cons (car e) acc) n))))))
     (make-sequential-music (map ly:music-deep-copy keep))))
withFill = #(define-music-function (one fone two ftwo) (ly:music? ly:music? ly:music? ly:music?)
  (make-sequential-music (list (drop-last-two one) (ly:music-deep-copy fone)
                               (drop-last-two two) (ly:music-deep-copy ftwo))))
spencer-tpt-one-B-played = \withFill \spencer-tpt-one-B-one \spencer-tpt-one-B-fill-one
                                    \spencer-tpt-one-B-two \spencer-tpt-one-B-fill-two
% trumpet 2 plays trumpet 1's high blocks, with its own notes in two bars (written
% B-flat: 81 d2 d2, 91 d4. c8 r4 c4 | c4 c4), and its own fill
spencer-tpt-two-B-high-one = \concert {
  c''4 c''4 d''4 r8 c''8 |  % 9 (bar 76: c2 c2)
  b'8. a'16 r8 aes'8 | \time 2/4 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10
  R1 |  % 11
  R2 |  % 12
}
spencer-tpt-two-B-high-two = \concert {
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13
  c''8. bes'16 r8 bes'8 | bes'8 bes' bes' bes' \phraseEnd |  % 14 (c4. bes8 r4 bes4 | bes4 bes4 bes4 bes4)
  R1 |  % 15
  R1 |  % 16
}
spencer-tpt-two-B-played = \withFill \spencer-tpt-two-B-high-one \spencer-tpt-two-B-fill-one
                                    \spencer-tpt-two-B-high-two \spencer-tpt-two-B-fill-two
% the winds: their high blocks, then both trumpets' fill as chords. Their bar 87 (2/4) is d'' d'',
% neither trumpet's note (f'' and bes'): a third voice, kept at Zach's word
spencer-winds-B-played = \withFill \spencer-tpt-two-B-one
  \spencer-B-fill-one
  \spencer-tpt-two-B-two
  \concert { <fis' ees''>2~ q2~ | q4 r8 <g' d''>8 q8 <g' ees''>16 <g' d''> q8 <g' ees''>16 <g' d''>16 | }

% trombone A (score): d2 r2 | e2 r2 | f2.( fis4) | R1 | three times, then
% g4 r4 r2 | a1( | b2) r4 cis | cis4 cis8 cis cis4 cis8 cis8 | (the snare's rhythm)
% ---- details: marks every part prints, the short score only when its
% shortDetails switch (Propreantepenultimatum_Spencer.ly) is ##t. Wrap one in
% \detail (LilyPond's \tag #'detail); \shortScore drops them. The long score
% and MIDI keep only #'score music, so they never print a detail.
detail = #(define-music-function (m) (ly:music?) #{ \tag #'detail $m #})
shortScore = #(define-music-function (m) (ly:music?)
  (if (eq? #t (ly:parser-lookup 'shortDetails)) m #{ \removeWithTag #'detail $m #}))
% trombone A5 an octave up, for the short score (the trombone part writes A5
% out an octave up instead); written only, the MIDI plays the written octave

tbnDetailA = \detail <>^\markup \concat { \hspace #2 \italic "A5: 8va" }  % clear of the 4x
% the trombone's A (Zach, 2026-12-25, after Spencer's S7: "For A5 try a2 r2 | a2 r2 |
% ais2.( b4)", then every pass): the body concert A A | A-sharp-B, the tail
% Spencer's; the part and MIDI play A5 an octave up, the short score one line
spencer-tbn-A = \concert {
  \repeat volta 3 { \spNew d4 r4 \spNew d4 r4 | \spNew dis4. \spNew e8 r4 ees8 r8 | }  % bar 4: concert r2 bes,4 r4 (Zach, 2026-12-26)  % every pass takes A5's body (Zach, 2026-12-25: option 3; was d e | f fis); the part and MIDI play A5's body 8va, the short score one line
  g8 r8 r4 a2( | b4) r8 \spNew c'8 |  % tail bars 13-15 (bar 4, concert r2 bes,4 r4, was bar 13: Zach, 2026-12-26; was a, concert E3). bar 15 (Zach, 2026-12-25, Forte: "replace f4) g gis2 with fis2 r4 g4", concert F-sharp2 r G; was F-sharp G G-sharp2): Spencer's passing C (S6, Zach, 2026-12-25: concert F-sharp G G-sharp, was F-sharp r G-sharp); bar 13's last note a (concert E3, mid-staff; Zach, Dec 24: was E2, G2, Forte 1's A2, Spencer's C-sharp3)
}
% A5: the body an octave up, the tail at A2-4's octave (Zach, 2026-12-25: the
% 8va tail topped at concert G-sharp4, past the grade 2-3 ceiling). His slur A-sharp-B
% is here only: an octave down B2 is in 7th position, A-sharp2 in 1st
spencer-tbn-A-five = #(let* ((els (ly:music-property spencer-tbn-A 'elements))
                             (body (ly:music-transpose (ly:music-deep-copy (car els)) (ly:make-pitch 1 0 0)))
                             (notes (extract-typed-music body 'note-event)))
  (for-each (lambda (n dir) (ly:music-set-property! n 'articulations
                              (list (make-music 'SlurEvent 'span-direction dir))))
            (list (third notes) (fourth notes)) (list START STOP))
  (make-sequential-music
    (cons body
          (map ly:music-deep-copy (cdr els)))))
spencer-tbn-B-one = \concert {  % B's systems 1-2 (source bars 9-12)
  R1 |  % 9 (high block)
  R2 | \time 2/4 R4 \time 2/2 |  % 10 (high block; a 2/2 and a 2/4 bar)
  d8 d d d | ees4 ees8 ees8 |  % 11 (first bar: four quarters, the bass drum's rhythm)
  f8. g16 r8 aes8 \phraseEnd |  % 12 (f4. g8 r4 aes4; its 2/4 bar, b2, dropped Dec 24)
}
spencer-tbn-B-two-low = \concert {  % source bars 15-16
  c'8 c' c' c' | bes4 a8 g8 |  % 15 (first bar: four quarters, as bar 11)
  f8. ees16 r8 cis8 | d8 ees16 d d'8 ees'16 d'16 |  % 16 (Zach, Dec 24, concert: c4. bes8 r4 gis4 (bar 79: was aes4) | a4 bes8 a a'4 bes8 a; was f4. es8 r4 f4 | c4 d8 c c4 d8 c in D)
}
spencer-tbn-B-two = {  % B's systems 3-4 (source bars 13-16)
  R1 |  % 13 (high block)
  R2 | R2 |  % 14 (high block)
  \spencer-tbn-B-two-low
}
spencer-tbn-B = { \spencer-tbn-B-one \spencer-tbn-B-two }
% Spencer's trombone in his bars 13-14 (d2 f2 | g2 gis4 a4), fitted to the cut
% bar 14 (3/4 here) as the trumpets' fill is: played in the parts and the MIDI;
% the short score's B still prints the rests (spencer-tbn-B-two)
spencer-tbn-B-fill = \concert { d2 | f2 | g2 | gis4 a4 \phraseEnd | }  % (Dec 24: his whole bar 14)
spencer-tbn-B-played = { \spencer-tbn-B-one \spencer-tbn-B-fill \spencer-tbn-B-two-low }

% tuba A (score): es8 d4. r2 | es8 d4. r4. d8 | c2 r4 c4 | c4 des8 c c4 des8 c |
% (no slurs, no tie); the tail (A's last three bars) the same bars 1-3.
% Zach, Dec 24, in concert A: bes8 a4. r2 | bes8 a4. r4. a8 | g2 r4 g4 | g4 aes8 g g4 aes8 g |
% (was des2 in bar 3 and d8 in bar 4)
% the tubas split into octaves in A: each long note (a quarter or more, 4/4
% values) with its octave above (two players); the fast notes the upper octave
% only (Zach, 2026-12-25: the low octave at speed, "fast spots 8va")
octaves = #(define-music-function (m) (ly:music?)
  (music-map (lambda (x)
    (if (music-is-of-type? x 'note-event)
        (let ((hi (ly:music-deep-copy x)))
          (ly:music-set-property! hi 'pitch (ly:pitch-transpose (ly:music-property x 'pitch) (ly:make-pitch 1 0 0)))
          (if (ly:moment<? (ly:duration-length (ly:music-property x 'duration)) (ly:make-moment 1/4))
              hi
              (make-event-chord (list x hi))))
        x)) m))
spencer-tuba-A-line = \concert {  % one line (the octaves' lower note); spencer-tuba-A doubles it
  \repeat volta 3 { ees,16 d,8. r4 ees,16 d,8. r8. d,16 | c,4 r8 d,8 c,8 des,16 c, d,8 \spNew ees,16 \spNew d,16 | }  % bar 4 back in the loop (Zach, 2026-12-26)  % bar 3's last note concert G -> A (Forte, Zach 2026-12-25)
  ees,16 d,8. r4 ees,16 d,8. r8. d,16 | \spNew cis,4 r8 c,8 |  % Forte (Zach, 2026-12-25): bar 12's F -> G, bar 13 beat 3's B-flat -> A
  % Spencer Dec 25 (S8, Zach 2026-12-25 "Take his pitches"; durations the chart's): tail bar 12 concert G-sharp1 ... F1
  % (was G G), bar 13's second half B-flat B-flat A (was G A-flat G); rep bar 3's G was already his
}
spencer-tuba-A = \octaves \spencer-tuba-A-line

spencer-tuba-B = \concert {
  R1 |  % 9 (B's first four bars: tuba tacet)
  R2 | \time 2/4 R4 \time 2/2 |  % 10 (a 2/2 and a 2/4 bar)
  d,4 r8 ees,8 | d,4 cis,4 |  % 11
  d,8. ees,16 r8 f,8 \phraseEnd |  % 12 (Spencer has g, for f,; its 2/4 bar dropped Dec 24)
  d,4 r8 ees,8 | d,4 cis,4 |  % 13
  d,8. ees,16 r8 f,8 | ees,4 d,4 \phraseEnd |  % 14 (Dec 24: Spencer's whole bar)
  d,4 r8 ees,8 | d,4 cis,4 |  % 15
  d,8. ees,16 r8 f,8 | c8 d16 c c8 d16 c16 |  % 16 (c4 d8 c c4 d8 c, as A bar 4); an octave up (Zach, 2026-12-25: fast spots 8va)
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
  R2 | \time 2/4 R4 \time 2/2 |  % 10 (a 2/2 and a 2/4 bar)
  R1 |  % 11
  R2 |  % 12
  R1 |  % 13
  R2 | R2 |  % 14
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
  R2 | \time 2/4 R4 \time 2/2 |  % 10 (a 2/2 and a 2/4 bar)
  r4 e,4 r4 e,8 e,8 |  % 11
  r8. e,16 r8 e,8 \phraseEnd |  % 12
  r4 e,4 r4 e,8 e,8 |  % 13
  r8. e,16 r8 e,8 | r8 e,16 d,16 e,8 e,8 \phraseEnd |  % 14 (Spencer's whole bar)
  r4 e,4 r4 e,8 e,8 |  % 15
  r8. e,16 r8 e,8 e,8 e,16 e, e,8 e,16 e,16 |  % 16 (bar 91: sn4 sn8 sn sn4 sn8 sn8)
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
  R2 | \time 2/4 R4 \time 2/2 |  % a 2/2 and a 2/4 bar
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 \phraseEnd |  % 12
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 | f,4 f,4 \phraseEnd |  % 14 (with the tuba)
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 |  % bar 91: 4 8 8 4 8 8
}

% ---- the long score's drums (Zach, 2026-12-25: "this lives in the long score";
% the parts keep the lines above). Spencer's own ideas from
% propreantepenultimatum.xml, in his values (his 4/4 bar = one whole here):
% A5: his A snare (backbeat; bar 2's sixteenth pickups) and kick (bars 1-2),
% and his bar 8 into B in the last two bars (snare fill with a sixteenth
% triplet, kick cadence, crash on beat 4 over the open hi-hat).
long-snare-A-five = {
  \repeat volta 3 { r4 e,4 r4 e,4 | r8. e,16 r8. e,16 r4 e,4 | }  % bar 4: his backbeat (Zach, 2026-12-26: bar 4 back in the loop)
  r4 e,4 r4 e,4 | e,4 \tuplet 3/2 { e,16 e, e, } r8 |  % bar 15: his bar 8's second half, the fill into B
}
long-kick-A-five = {
  \repeat volta 3 { f,4 r4 f,4 r8. f,16 | f,8. f,16 r16 f,8 f,16 f,4 r8. f,16 | }  % bar 4 (Zach, 2026-12-26: bar 4 back in the loop)
  f,4 r4 f,4 r8. f,16 | f,4 r4 |  % bar 15: his bar 8's second half, the cadence
}
long-cym-A-five = {
  \repeat volta 3 { bes8 r8 r4 r2 | r4 r8 fis8 bes8 r8 fis8 r8 | }  % bar 4 (Zach, 2026-12-26: bar 4 back in the loop)
  bes8 r8 r4 r2 | bes8 r8 cis4 |  % bar 15: his bar 8's second half, the crash on beat 4
}
% B: his kick/floor-tom groove (g = floor tom) in place of the tuba's rhythm,
% fitted to B's bars; his ghost snare (d) in each short bar
long-kick-B = {
  R1 |  % B's first four bars: drums tacet
  R2 | \time 2/4 R4 \time 2/2 |
  g,8 g, <f, g,> g, g,16 f, g,8 <f, g,> g, |  % 11 (his bar 9)
  g,8 g,16 <f, g,> r8 g,8 |  % 12 (his bar 10, first half)
  g,8 g, <f, g,> g, g,16 f, g,8 <f, g,> g, |  % 13
  g,8 g,16 <f, g,> r8 g,8 | <f, g,>4 <f, g,>8 g,8 |  % 14 (his bar 10)
  g,8 g, <f, g,> g, g,16 f, g,8 <f, g,> g, |  % 15
  g,8 g,16 <f, g,> r8 g,8 <f, g,>4 <f, g,>4 |  % 16 (his bar 16)
}
long-snare-B = {
  R1 |
  R2 | \time 2/4 R4 \time 2/2 |
  r4 e,4 r4 e,8 e,8 |  % 11
  r8 e,16 d,16 e,8 e,8 |  % 12 (his bar 10's second half, with the ghost)
  r4 e,4 r4 e,8 e,8 |  % 13
  r8. e,16 r8 e,8 | r8 e,16 d,16 e,8 e,8 |  % 14
  r4 e,4 r4 e,8 e,8 |  % 15
  r8. e,16 r8 e,8 r8 e,16 d,16 e,4 |  % 16 (his bar 16: ends on a quarter)
}
% C: his floor-tom eighths, bass drum on 1 and 3 (his bars 17-24)
long-kick-C = { \repeat unfold 8 { <f, g,>8 g, g, g, <f, g,> g, g, g, | } }

% ---- C: Spencer's bars 17-24 (long notes) -------------------------------------
spencer-tpt-one-C = \concert { ees''1 ~ | ees''1 | cis''1 ~ | cis''1 | ees''1 ~ | ees''1 | c''1 ~ | c''1 | }
spencer-tpt-two-C = \concert { des'1 ~ | des'1 | d'1 ~ | d'1 | des'1 ~ | des'1 | ees'1 ~ | ees'1 | }
spencer-tbn-C = \concert { bes1 ~ | bes1 | a1 ~ | a1 | bes1 ~ | bes1 | f1 ~ | f1 | }  % chord 4 f (concert C3; was g, D3): Forte 4, Dec 24
spencer-tuba-C = \concert { ees,1 ~ | ees,1 | d,1 ~ | d,1 | ees,1 ~ | ees,1 | f,1 ~ | f,1 | }
spencer-cym-C = { R1 | r2 r4 r8 bes,8 | R1 | r2 r4 bes,8 bes,8 | R1 | r2 r4 r8 bes,8 | R1 | r2 bes,4 bes,4 | }
spencer-snare-C = { \repeat unfold 4 { r4 e,4 r4 e,4 | r4 e,4 r4 e,8 e,8 | } }
% kick C (score): bd4 bd bd bd | bd2 r2 | bd4 bd bd bd | bd4 bd bd2 |, four times
spencer-kick-C = { \repeat unfold 4 { f,8 f, f, f, f,4 r4 | f,8 f, f, f, f,8 f, f,4 | } }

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

% FORM OF AN A (Zach, 2026-12-26, back to the form before Dec 24): 3x bars 1-4, then
% a 3-bar tail, bars 13-15. 15 bars a pass. (Dec 24-26 bar 4 was out of the
% repeat, as bar 13 after a 4-bar phrase.)
% A3: the winds' lines are in 3/8, one 3/8 bar to a 2/2 bar (was 6/8 over two).
% The lines themselves: winds-body and windsTail, below.
% ---- who plays which pass of A ------------------------------------------------
% The one table for A's passes: the short score's names, the MIDI, the scores and the parts
% are all read off it. (key, its name or #f, the passes it plays)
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

% A beam that starts on a rest (the winds' r8[ x x]) gets a short stem
% from the beam toward the rest, stopping short of it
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
                (th 0.13) (gap 0.9))
           (fold (lambda (s acc)
                   (let* ((x (+ (sx s) (/ th 2)))
                          (y (+ (car pos) (* slope (- x x0))))
                          (col (ly:grob-parent s X))
                          (rest (and (ly:grob? col) (ly:grob-object col 'rest)))
                          ;; the rest's place from its pitch (treble clef; none: the middle
                          ;; line), not its extent, which waits on this beam
                          (rp (and (ly:grob? rest) (ly:event-property (event-cause rest) 'pitch #f)))
                          (rpos (if rp (- (+ (ly:pitch-notename rp) (* 7 (ly:pitch-octave rp))) 6) 0))
                          (ext (and (ly:grob? rest)
                                    (coord-translate (ly:stencil-extent (ly:grob-property rest 'stencil) Y)
                                                     (/ rpos 2))))
                          (span (cond ((not ext) (cons (- y 1.95) y))
                                      ((> y (cdr ext)) (cons (+ (cdr ext) gap) y))  ; beam above the rest
                                      ((< y (car ext)) (cons y (- (car ext) gap)))  ; beam below it
                                      (else #f))))
                     (if (and span (< (car span) (cdr span)))
                         (ly:stencil-add acc (make-filled-box-stencil (cons (- x th) x) span))
                         acc)))
                 st bare)))))
% the rest that starts such a beam sits on the staff line nearest the beam's
% first note (treble clef), so the stem to it stays short
#(define (line-nearest p)  ; pitch -> the pitch of the treble staff line nearest it
   (let* ((steps (+ (ly:pitch-notename p) (* 7 (ly:pitch-octave p))))  ; c' = 0
          (sp (- steps 6))                                             ; b' (middle line) = 0
          (line (max -4 (min 4 (* 2 (round (/ sp 2))))))
          (st (+ line 6)))
     (ly:make-pitch (floor (/ st 7)) (modulo st 7) 0)))
restsNearNotes = #(define-music-function (m) (ly:music?)
  (let loop ((els (extract-typed-music m '(rest-event note-event))))
    (if (and (pair? els) (pair? (cdr els)))
        (begin
          (if (and (music-is-of-type? (car els) 'rest-event)
                   (music-is-of-type? (cadr els) 'note-event))
              (ly:music-set-property! (car els) 'pitch
                (line-nearest (ly:music-property (cadr els) 'pitch))))
          (loop (cdr els)))))
  m)
% ---- the winds: one source for the short score, the parts and the MIDI ------
% The short score prints the winds as chords. \windsPlayer takes one player's
% line out of them, so the parts and the MIDI cannot drift from the page:
% numbered low to high: Ww 1 plays the bottom note, Ww 3 the top, Ww 2 the
% middle (where a chord has two notes Ww 2 shares the bottom with Ww 1; a single
% note is everyone's). Trumpet 2's A line is Ww 1's: it joins Ww 1 in a4.
% The body is the 3x repeat (three 3/8 bars); the tail is the 4-bar phrase.
% Zach, Dec 24, in concert A (not \concert: written as sounding). Ww 1 alone:
%   r8 a a r8 a a | r8 des bes16 a r4.  (the D-flat above the A)
% Ww 1 + Ww 2: r8 <a d>8 <a c> r8 <a f'>8 <a e'> | r8 <des fis'>8 <bes d>16 <a c> r4.
% Ww 3 (flute) doubles Ww 2 an octave up. So one body of three-note chords, and
% winds-entries brings the players in as before. Was, in D:
%   r8 <d' f' d''> q r <d' a' d''> <d' bes' d''> | r8 <d' bes' d''> <es' g' es''>16 <d' f' d''> r4. |
% \wwOnly n note: a chord's note only player n plays (the others rest there)
#(set-object-property! 'ww-only 'music-type? integer?)
#(set-object-property! 'ww-only 'music-doc "The only wind player who plays this note.")
wwOnly = #(define-music-function (n m) (integer? ly:music?)
  (for-each (lambda (e) (ly:music-set-property! e 'ww-only n)) (extract-typed-music m 'note-event)) m)
% a chord's notes for players PS: each player's own \wwOnly notes, else its
% note of the chord's other notes (winds-note-index); none: they rest there
#(define (ww-notes-for ps notes)
   (let* ((only? (lambda (e) (integer? (ly:music-property e 'ww-only #f))))
          (free (remove only? notes)))
     (delete-duplicates
       (append-map (lambda (p)
                     (let ((own (filter (lambda (e) (and (only? e) (= p (ly:music-property e 'ww-only)))) notes)))
                       (cond ((pair? own) own)
                             ((null? free) '())
                             (else (list (list-ref free (winds-note-index p (length free))))))))
                   ps)
       eq?)))
wa = #(define-music-function (m) (ly:music?) #{ \wwOnly 1 $m #})
wb = #(define-music-function (m) (ly:music?) #{ \wwOnly 2 $m #})
wc = #(define-music-function (m) (ly:music?) #{ \wwOnly 3 $m #})
#(define (ww-rest-for chord rest-els)
   (let ((d (ly:music-property (car (filter (lambda (e) (music-is-of-type? e 'note-event))
                                            (ly:music-property chord 'elements))) 'duration)))
     (make-music 'RestEvent 'duration d 'articulations rest-els)))
% Zach, Dec 24 (later): Ww 2 r8 c c | r8 e f | r8 fis d16 c; Ww 3 (flute)
% r8 g g | r8 gis a | r8 a b16 cis (an octave down, g').
% (\wwOnly, above: a note one player plays alone; unused since bar 2 is r8 e f.)
winds-body = {  % (the old 4th 3/8 bar, r4., is out: bar 13 is the tail's)
  r8[ <a c' g'> <a c' g'>] | r8[ <a e' gis'> <a f' gis'>] |  % Ww 3's a' -> gis': Forte 5, Dec 24
  r8[ <des' g' a'> <bes d' b'>16 <a c' cis''>] | r4. |  % Ww 2 fis' -> g' (Forte, Zach 2026-12-25); bar 4 a rest (Zach, 2026-12-26)
}
% Spencer's Dec 25 build (SPENCER-DEC25.md S1), the three times of the 3x
% spelled out (concert; his D = A): time 1 the pedal A (his D4) with his
% B-flat neighbour (his D Eb D); time 2 the pedal under the melody (Ww 2, as
% winds-body); time 3 the pedal in octaves (Ww 1 a, Ww 2 a', the flute a'').
% The parts, the MIDI and the short scores read these (the one-page score prints time 3,
% everyone in, under its 3x); trumpet 2's A5 keeps winds-body's low line.
% (his downbeat D after each rep is left out: Zach, 2026-12-25)
winds-time-one = {
  r8[ <\wa a> <\wa a>] | r8[ <\wa a> <\wa a>] | r8[ <\wa \spNew a> <\wa bes>16 <\wa a>] | r4. |  % bar 4 a rest (Zach, 2026-12-26: bar 4 back in the loop)
}
winds-time-two = {
  r8[ <\wa a \wb c'> <\wa a \wb c'>] | r8[ <\wa a \wb e'> <\wa a \wb f'>] |
  r8[ <\wa \spNew a \wb g'> <\wa bes \wb d'>16 <\wa a \wb c'>] | r4. |  % Ww 2 fis' -> g' (Forte, Zach 2026-12-25)
}
winds-time-three = {  % Ww 1 takes Ww 2's time-2 line under the octave pedal (Zach, 2026-12-26; was the pedal a, a bes16 a)
  r8[ <\wa c' \wb \spNew a' \wc \spNew a''> <\wa c' \wb \spNew a' \wc \spNew a''>] | r8[ <\wa e' \wb \spNew a' \wc \spNew a''> <\wa f' \wb \spNew a' \wc \spNew a''>] |
  r8[ <\wa g' \wb \spNew a' \wc \spNew a''> <\wa d' \wb \spNew bes' \wc \spNew bes''>16 <\wa c' \wb \spNew a' \wc \spNew a''>] | r4. |
}
#(define (winds-time k) (list-ref (list winds-time-one winds-time-two winds-time-three) (- k 1)))
% bars 10-13 (Zach, Dec 24; concert, as winds-body): his line r8 d e | r8 e fis |
% r8 fis a16 gis~ | gis4. in octaves, Ww 1 low (d'), the flute high (d''); Ww 2
% Spencer's descending line, his trumpet 1 in bars 7-8 (es d c | d c bes |
% c es e | f, quarter-note triplets, so one eighth each here), moved to A:
% bes a g | a g f | g bes b | c; since Dec 24 (FORTE.md, then Zach) bes a g | a g fis | g a b16 c~ | c4. Each note is its player's (\wa \wb \wc).
windsTail = {  % Ww 2's downbeats bes' a' g' (bars 10-12) are rests (Zach, 2026-12-26): the clarinet and trumpet 2 follow
  r8[ <\wa d' \wb a' \wc d''> <\wa e' \wb g' \wc e''>] |
  r8[ <\wa e' \wb g' \wc e''> <\wa fis' \wb fis' \wc fis''>] |  % Ww 2 fis' (Zach, Dec 24; Forte 6 had a', Spencer f')
  r8[ <\wa \spNew f' \wb a' \wc \spNew bes''> <\wa \spNew a' \wb b' \wc \spNew c'''>] |  % bar 15: r8 a' b', its last sixteenth dropped (Zach, 2026-12-26; was a' b'16 c''16)  % Ww 1 and the flute: Spencer's chords F+B-flat, A+C (S2, his last bar a third up; Zach, 2026-12-25)  % bar 12: Ww 2 bes' -> a' on beat 2 (Forte 2), then b'16 c''~ (Zach, Dec 24)
}  % (bar 4 back in the loop, Zach 2026-12-26: the tail's held bar 13 is out; it ends on bar 15's last chord)
% In every pass the winds play (a3-a5), the times of the 3x repeat each player
% plays: low to high, Ww 1 alone, then + Ww 2, then + Ww 3. (The short score numbers the note heads of the first chord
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
                (let ((ns (ww-notes-for (list player) notes)))
                  (if (null? ns) (ww-rest-for x rest)
                      (begin (ly:music-set-property! x 'elements (append ns rest)) x)))))
          x))
    (ly:music-deep-copy #{ \chordRepeats $m #})))
% rehearsal marks for the parts only (the scores have their own, in spencer-form)
partMark = #(define-music-function (txt) (string?) #{ \tag #'part \mark \markup \box \bold #txt #})
% one A pass for one player, in 3/8 units (score and MIDI), its three times
% written out: the times a player does not play are rests (winds-entries).
windsPass = #(define-music-function (player pass) (integer? integer?)
  (let ((tail (windsPlayer player windsTail)))
    (make-sequential-music
          (append
            (map (lambda (k)
                   (if (memv k (assoc-get player winds-entries))
                       (windsPlayer player (winds-time k))
                       #{ r4. r4. r4. r4. #}))
                 '(1 2 3))
            (list tail)))))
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
spencer-tuba-B-print-one = \concert {  % B's systems 1-2
  R1 | R2 | \time 2/4 R4 \time 2/2 |
  d,4 r8 ees,8 d,4 cis,4 |
  d,8. ees,16 r8 f,8 |  % (f,: see spencer-tuba-B)
}
spencer-tuba-B-print-two = \concert {  % B's systems 3-4
  R1 | R2 | R2 |
  d,4 r8 ees,8 d,4 cis,4 |
  d,8. ees,16 r8 f,8 c8 d16 c c8 d16 c16 |  % 8va as spencer-tuba-B; bar 91: c4 d8 c c4 d8 c, as A bar 4
}
% winds and trumpet 2 on one staff, as chords (one-page short score), stems up: in A4's time 3 trumpet 2 doubles the middle note (its A5 line, from winds-body, is not on this page)
spencer-winds-tpt-print = { \stemUp \repeat volta 3 { \numberFirstChord \winds-time-three } \keepWithTag #'score \windsTail }
tptSix = #(define-music-function (m) (ly:music?)
  #{ \set Staff.timeSignatureFraction = 3/8 \scaleDurations 8/3 $m \unset Staff.timeSignatureFraction #})  % unset: the score's meter (2/2, 1/2) shows again
% (6/8 had half-way bar lines to hide; 3/8 has none: these only keep the time)
sixBarsPass = { s1*15 }
sixBarsFor = #(define-music-function (key) (symbol?)
  (make-sequential-music (map (lambda (n) (if (a-plays? key n) (ly:music-deep-copy sixBarsPass) #{ s1*15 #}))
                              (iota spencer-a-count 1))))
sixBarsOneA = \sixBarsFor #'winds
sixBarsTptOneA = \sixBarsFor #'tptTwo
% one section's worth per section of spencerForm (A: its 3/8 passes; B 14½ bars; C 16)
sixBarsForm = #(define-music-function (a) (ly:music?)
  (make-sequential-music (map (lambda (sec) (case sec ((A) (ly:music-deep-copy a)) ((B) #{ s1*14 s2 #}) ((C) #{ s1*16 #})))
                              spencerForm)))
tacetA = { \repeat volta 3 { R1*2 } R1 R2 }  % an A, folded: 3x bars 1-4, then 13-15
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
spencer-form-B = { \mark \markup \box \bold "B" s1*3 s2 \break s1*3 \break s1*4 \break s1*4 \break }
spencer-form-C = { \mark \markup \box \bold "C" \repeat unfold 4 { s1*4 \break } }
% spencerForm is the order the sections are played in. Change it here and the
% MIDI, the full score, the parts and the short score's form marks follow.
spencerForm = #'(A B C)
sixBars = \sixBarsForm \sixBarsOneA  % (after spencerForm: sixBarsForm reads it)
sixBarsTpt = \sixBarsForm \sixBarsTptOneA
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
% where not
aPasses = #(define-music-function (key m) (symbol? ly:music?)
  (make-sequential-music (append-map (lambda (n)
      (list #{ \partMark #(format #f "a~a" n) #}
            (ly:music-deep-copy (cond ((not (a-plays? key n)) tacetA)
                                      (else m)))))
    (iota spencer-a-count 1))))
% the winds and trumpet 2: tacet passes in 2/2, the passes they play in 3/8 (tptSix)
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
% winds: a1 and a2 tacet, a3-a5 from windsPass; in the 2/2 score each 3/8 bar spans one bar (tptSix)
throughWinds = #(define-music-function (p) (integer?)
  #{ \sixPasses #'winds #(lambda (n) (if (= p 2) #{ \clarinetPass #n #} #{ \windsPass #p #n #})) #})
B-winds = { \cut \spencer-winds-B-played }  % the chords (Winds part)
bWinds = #(define-music-function (p) (integer?) #{ \windsPlayer #p \B-winds #})  % one player (MIDI)
% C: the trumpets' held notes as chords (trumpet 2 below, trumpet 1 above), as the wind parts print it
C-winds = \cut \concert { <des' ees''>1~ | q1 | <d' cis''>1~ | q1 | <des' ees''>1~ | q1 | <ees' c''>1~ | q1 | }
% the octave a player takes B in, in its part, the MIDI and the long score (the
% Winds page and the short score keep the written octave): the flute an octave up.
% For \transpose c: c' is an octave up, c no change.
#(define (ww-octave-B p) (if (= p 3) (ly:make-pitch 0 0 0) (ly:make-pitch -1 0 0)))
formWinds = #(define-music-function (p) (integer?)
  #{ \formOf \throughWinds #p \transpose c #(ww-octave-B p) \bWinds #p \windsPlayer #p \C-winds #})
% trumpet 2 in A: Ww 1's line, a4 and a5
% trumpet 2 plays a4 in Ww 1's octave; a5 its body an octave higher and its
% own tail (the flute's, an octave down)
tptTwoTailFive = \windsPlayer 2 \windsTail  % Ww 2's descending tail (Zach, 2026-12-25 ruling); the clarinet plays it too
tptTwoFive = { \repeat volta 3 { \transpose c c' \windsPlayer 1 \winds-body } \tptTwoTailFive }
% trumpet 2's A4 (Spencer, Dec 25: S4; Zach, 2026-12-25: "trumpet 2 'takes the
% builds top' is a good design"; the tail "take spencer pitched from trumpet 2
% last 3 measures"): the three times written out, the build's top -- time 1 the
% pedal (Ww 1's line), time 2 Ww 2's melody, time 3 Ww 2's octave pedal (the
% flute's a'' an octave down) -- then the flute's tail an octave down; trumpet 1 rests in A4
tptTwoTailFour = \windsPlayer 2 \windsTail  % Ww 2's descending tail, as A5's (Zach, 2026-12-25; was the flute's an octave down)
tptTwoFour = {
  \windsPlayer 1 \winds-time-one \windsPlayer 2 \winds-time-two \windsPlayer 2 \winds-time-three
  \tptTwoTailFour
}
% the clarinet (Ww 2, Zach 2026-12-25) plays exactly what trumpet 2 plays: A3 and
% A4 tptTwoFour, A5 tptTwoFive (the lead, its last 4 bars, is tptTwoTailFour)
clarinetPass = #(define-music-function (pass) (integer?)
  (if (= pass spencer-a-count) #{ \tptTwoFive #} #{ \tptTwoFour #}))
tptTwoPass = #(define-music-function (pass) (integer?)
  (cond ((= pass spencer-a-count) #{ \tptTwoFive #})
        ((= pass 4) #{ \tptTwoFour #})
        (else #{ \windsPass 1 #pass #})))
through-tptTwo = \sixPasses #'tptTwo #(lambda (n) #{ \tptTwoPass #n #})
B-tptTwo = { \cut \spencer-tpt-two-B-played }
C-tptTwo = { \cut \spencer-tpt-two-C }
form-tptTwo = \formOf \through-tptTwo \B-tptTwo \C-tptTwo
through-tptOne = \cut \aPasses #'tptOne \spencer-tpt-one-A
form-tptOne = \formOf \through-tptOne \cut \spencer-tpt-one-B-played \cut \spencer-tpt-one-C
% the drums: A5 and B (kick, snare), C (kick) from the long-* lines above
aPassesFive = #(define-music-function (key m five) (symbol? ly:music? ly:music?)
  (make-sequential-music (append-map (lambda (n)
      (list #{ \partMark #(format #f "a~a" n) #}
            (ly:music-deep-copy (cond ((not (a-plays? key n)) tacetA)
                                      ((= n spencer-a-count) five)
                                      (else m)))))
    (iota spencer-a-count 1))))
through-tbn = \cut \aPassesFive #'tbn \spencer-tbn-A \spencer-tbn-A-five  % A5: body 8va, tail at A2-4's octave, as the part
form-tbn = \formOf \through-tbn \cut \spencer-tbn-B-played \cut \spencer-tbn-C
through-tuba = \cut \aPasses #'tuba \spencer-tuba-A
form-tuba = \formOf \through-tuba \cut \spencer-tuba-B \cut \spencer-tuba-C
through-cym = \cut \spencerDrums \aPassesFive #'cym \spencer-cym-A \long-cym-A-five
form-cym = \formOf \through-cym \cut \spencerDrums \spencer-cym-B \cut \spencerDrums \spencer-cym-C
through-snare = \cut \spencerDrums \aPassesFive #'snare \spencer-snare-A \long-snare-A-five
form-snare = \formOf \through-snare \cut \spencerDrums \long-snare-B \cut \spencerDrums \spencer-snare-C
through-kick = \cut \spencerDrums \aPassesFive #'kick \spencer-kick-A \long-kick-A-five
form-kick = \formOf \through-kick \cut \spencerDrums \long-kick-B \cut \spencerDrums \long-kick-C

spencerScore = <<
  \new StaffGroup <<
    \new Staff = "Ww 1" \with { instrumentName = "Winds 1" shortInstrumentName = "Ww 1" midiInstrument = "alto sax" }
      << \sixBars { \clef treble \keepWithTag #'score \formWinds 1 } >>
    \new Staff = "Ww 2" \with { instrumentName = "Winds 2" shortInstrumentName = "Ww 2" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \keepWithTag #'score \formWinds 2 } >>
    \new Staff = "Ww 3" \with { instrumentName = "Winds 3" shortInstrumentName = "Ww 3" midiInstrument = "flute" }
      << \sixBars { \clef treble \keepWithTag #'score \formWinds 3 } >>
    \new Staff = "Trumpet 2" \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      << \sixBarsTpt { \clef treble \keepWithTag #'score \form-tptTwo } >>
    \new Staff = "Trumpet 1" \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" midiInstrument = "trumpet" }
      { \clef treble \form-tptOne \bar "|." }
    \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" midiInstrument = "trombone" }
      { \clef bass \form-tbn }
    \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      { \clef bass \form-tuba }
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


