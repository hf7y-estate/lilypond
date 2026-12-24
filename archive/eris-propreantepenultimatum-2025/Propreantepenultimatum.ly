\version "2.24.0"
% Concert pitch. From Spencer Hitchcock's propreantepenultimatum-C.ly (Eris Composition Collab, Dec 8 2026).
% Spencer writes flats in English (ef, bf). The Eris books read Dutch (es, bes),
% so this file switches to English and back.
\language "english"

% FORM: A B A B A B A B A C. A is played five times, written out each time,
% because the tuba's A-groove pattern ends differently on every pass, counting
% down to the title: 5 propreantepenultimatum, 4 preantepenultimatum,
% 3 antepenultimatum, 2 penultimatum, 1 ultimatum. B loops with A; C comes
% once, after the last A. Sections are variables per instrument below;
% propre-high / propre-mid / propre-bass assemble the form (for the parts).

propre-start = { \key d \minor \time 4/4 \tempo 4 = 100 }

% ---- B-flat trumpet / clarinet ----------------------------------------------
% Section A trumpet, all triplets (written: \tuplet 3/2 { e4 e e } \tuplet 3/2 { f e e } |
% \tuplet 3/2 { d e f } r2 |); phrases 2 and 3 carry the old voicings.
% Each voice in two spellings: 4/4 quarter-note triplets for the parts and
% 6/8 eighths (-six) for the score, where one 6/8 bar lasts one original 4/4
% bar. Change both together.
% Trumpet 1 / 2: the A chords split into top and bottom voices.
propre-high-A-two = {
  \repeat unfold 3 { \tuplet 3/2 { d'4 d' d' } \tuplet 3/2 { ef' d' d' } | \tuplet 3/2 { c'4 d' ef' } r2 | }
  \tuplet 3/2 { d'4 f' g' } \tuplet 3/2 { ef' g' bf' } | \tuplet 3/2 { a'4 g' bf' } b'2 |
}
propre-high-A-two-six = {
  \repeat unfold 3 { d'8[ d' d'] ef'[ d' d'] | c'[ d' ef'] r4. | }
  d'8[ f' g'] ef'[ g' bf'] | a'[ g' bf'] b'4. |
}
propre-high-A-one = {
  \tuplet 3/2 { d'4 d' d' } \tuplet 3/2 { ef' d' d' } | \tuplet 3/2 { c'4 d' ef' } r2 |
  \tuplet 3/2 { f'4 f' f' } \tuplet 3/2 { bf' a' bf' } | \tuplet 3/2 { c''4 bf' g' } r2 |
  \tuplet 3/2 { d''4 d'' d'' } \tuplet 3/2 { ef'' d'' d'' } | \tuplet 3/2 { c''4 d'' ef'' } r2 |
  \tuplet 3/2 { ef''4 d'' c'' } \tuplet 3/2 { d'' c'' bf' } | \tuplet 3/2 { c''4 ef'' e'' } f''2 |
}
propre-high-A-one-six = {
  d'8[ d' d'] ef'[ d' d'] | c'[ d' ef'] r4. |
  f'8[ f' f'] bf'[ a' bf'] | c''[ bf' g'] r4. |
  d''8[ d'' d''] ef''[ d'' d''] | c''[ d'' ef''] r4. |
  ef''8[ d'' c''] d''[ c'' bf'] | c''[ ef'' e''] f''4. |
}
% A3, A4: trumpet 2 (and trombone 1) drop the first note of every triplet;
% in A4 trumpet 1 plays those notes, straight, in the trombone 2 rhythm.
propre-high-A-two-drop = {
  \repeat unfold 3 { \tuplet 3/2 { r4 d' d' } \tuplet 3/2 { r d' d' } | \tuplet 3/2 { r4 d' ef' } r2 | }
  \tuplet 3/2 { r4 f' g' } \tuplet 3/2 { r g' bf' } | \tuplet 3/2 { r4 g' bf' } b'2 |
}
propre-high-A-two-drop-six = {
  \repeat unfold 3 { r8[ d' d'] r[ d' d'] | r[ d' ef'] r4. | }
  r8[ f' g'] r[ g' bf'] | r[ g' bf'] b'4. |
}
propre-high-A-one-fill = {
  % score (B-flat): e4 r4 r2 | f4 r4 r2 | d4 r4 r2 | r2 e2 | -- the last on the tuba's pen- beat
  \repeat unfold 3 { d'8 r8 r4 ef'8 r8 r4 | c'8 r8 r4 r4 d'4 | }
  d'8 r8 r4 ef'8 r8 r4 | a'8 r8 r4 r2 |
}
% A3, trumpet 1: straight, with the low brass; one accented hit per phrase
% (score: R1 | R1 | R1 | r4 e2.-> | in B-flat).
propre-high-A-one-hits = { \repeat unfold 3 { R1 | r2 r8 d''4.-> | } R1*2 }

propre-high-B = {
  % B: trumpet beamed by the quarter note. Bars 9-12 (written, B-flat):
  % \grace{g16} f4 \grace{g16} f4 e4 r4 | d4 c8 bes \tuplet 3/2 {aes g f} | e4 r4 e2~\< | e2. (\f on beat 3) |
  \set Staff.beamExceptions = #'()
  \set Staff.baseMoment = #(ly:make-moment 1/4)
  \set Staff.beatStructure = 1,1,1,1
  \repeat volta 2 {
  \grace { f''16 } ef''4 \grace { f''16 } ef''4 d''4 r4 |  % 9
  \time 3/4 c''4 bf'8 af'8 \tuplet 3/2 { gf'8 f'8 ef'8 } |  % 10
  \time 4/4 d'4 r4 \once \override Hairpin.whiteout = ##t \once \override Hairpin.layer = #3 d'2~\< |  % 11
  \time 3/4 \after 2 \f d'2. |  % 12
  }
  \repeat volta 2 {
  \time 4/4 d'16 ef'8. f'16 gf'8. g'8 af'8 a'8 bf'8 |  % 13
  \time 3/4 c''8 df''8 d''8 ef''8 <d'' f''>8 <d'' f''>8 |  % 14
  \time 4/4 <gf' ef''>1~ |  % 15
  <gf' ef''>2 <g' d''>2 |  % 16
  }
  \unset Staff.beamExceptions
  \unset Staff.baseMoment
  \unset Staff.beatStructure
}

propre-high-C = {
  <df' ef''>1~ |  % 17
  <df' ef''>1 |  % 18
  <d' d''>1~ |  % 19
  <d' d''>1 |  % 20
  <df' ef''>1~ |  % 21
  <df' ef''>1 |  % 22
  <ef' c''>1~ |  % 23
  <ef' c''>1 |  % 24
}

% ---- trombone / baritone ----------------------------------------------------
propre-mid-A = {
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 1
  f16 f r8 r8 gf8~ gf2 |  % 2
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 3
  f16 f r8 r8 af8~ af2 |  % 4
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 5
  f16 f r8 r8 gf8~ gf2 |  % 6
  d2 g2 |  % 7
  bf1 |  % 8
}

% A2 (preantepenultimatum): the held notes start on the score downbeat, as whole notes.
propre-mid-A-four = {
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 1
  f16 f r8 r4 gf2-> |  % 2
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 3
  f16 f r8 r4 af2-> |  % 4
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 5
  f16 f r8 r4 gf2-> |  % 6
  d2 g2 |  % 7
  bf1 |  % 8
}
% A3, A4: trombone 1 with trumpet 2 (an octave down), first note of each
% triplet dropped. Parts in 4/4 triplets; the score's 6/8 copy is -six.
propre-mid-A-trip = {
  \repeat unfold 3 { \tuplet 3/2 { r4 d d } \tuplet 3/2 { r d d } | \tuplet 3/2 { r4 d ef } r2 | }
  \tuplet 3/2 { r4 f g } \tuplet 3/2 { r g bf } | \tuplet 3/2 { r4 g bf } b2 |
}
propre-mid-A-trip-six = {
  \repeat unfold 3 { r8[ d d] r[ d d] | r[ d ef] r4. | }
  r8[ f g] r[ g bf] | r[ g bf] b4. |
}
% A3-A5: the held notes follow the tuba's countdown endings.
% A3 ante- (r8 x4.~, tied over the bar like the tuba), A4 pen- (r4 x4), A5 ulti- (r4. x8).
propre-mid-A-ante = {
  d8 r8 r4 ef16 ef r8 r8. ef16 |  % 1
  f16 f r8 r4 r8 gf4.~ |  % 2
  gf8 r8 r4 ef16 ef r8 r8. ef16 |  % 3
  f16 f r8 r4 r8 af4.~ |  % 4
  af8 r8 r4 ef16 ef r8 r8. ef16 |  % 5
  f16 f r8 r4 r8 gf4. |  % 6
  d2 g2 |  % 7
  bf1 |  % 8
}
propre-mid-A-pen = {
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4 gf4 |
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4 af4 |
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4 gf4 |
  d2 g2 | bf1 |
}
propre-mid-A-ulti = {
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4. gf8 |
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4. af8 |
  d8 r8 r4 ef16 ef r8 r8. ef16 | f16 f r8 r4 r4. gf8 |
  d2 g2 | bf1 |
}
propre-mid-B = {
  \repeat volta 2 {
  \grace s16 a2 af2 |  % 9
  \time 3/4 g2 f4 |  % 10
  \time 4/4 d8. d16 r8 d8 ef4 ef8 ef8 |  % 11
  \time 3/4 f8. g16~ g8 af8 b4 |  % 12
  }
  \repeat volta 2 {
  \time 4/4 d2 f2 |  % 13
  \time 3/4 g2 af4 |  % 14
  \time 4/4 \tuplet 3/2 { c'4 c'4 c'4 } \tuplet 3/2 { bf4 a4 g4 } |  % 15
  f8. ef16~ ef8 f8 d2 |  % 16
  }
}

propre-mid-C = {
  bf1~ |  % 17
  bf1 |  % 18
  a1~ |  % 19
  a1 |  % 20
  bf1~ |  % 21
  bf1 |  % 22
  g1~ |  % 23
  g1 |  % 24
}

% ---- tuba -------------------------------------------------------------------
% A: a two-bar pattern played three times (bars 1-6), then the climb into B
% (bars 7-8). The pattern's second bar is the countdown ending, one per pass
% (score notation, durations doubled: d4 r r2 | d8 d r4 r4. d8 | d8 d r4 ... | ...):
%   5 propreantepenultimatum  ... r4 d4~ | d1
%   4 preantepenultimatum     ... r2 | d1
%   3 antepenultimatum        ... r2 | r4 d2.~ (into the next downbeat d)
%   2 penultimatum            ... r2 | r2 d2
%   1 ultimatum               ... r2 | r2. d4
propre-bass-pattern = { d,8 r8 r4 d,16 d, r8 r8. d,16 | }
propre-bass-A-tail = {
  d,16 d,16 r8 r8. ef,16 ef,4 r8. e,16 |  % 7
  e,4 r4 f,2 |  % 8
}
endFive  = { d,16 d, r8 r8 d,8~ d,2 | }
endFour  = { d,16 d, r8 r4 d,2-> | }
endThree = { d,16 d, r8 r4 r8 d,4.~ | }
endTwo   = { d,16 d, r8 r4 r4 d,4 | }
endOne   = { d,16 d, r8 r4 r4. d,8 | }
% Countdown numbers below the bass drum (the tuba rests in A1) (count over words), one per
% beat in the score (durations doubled):
%   bars 3-5:  5   | 4   3    2   1    |
%              pro | pre ante pen ulti | matum   (bar 5 downbeat)
%   bar 8:           4   3    2   1
%                    pre ante pen ulti
% Timed from the start of the piece in original values (score bar 3 = original
% bar 2, second half); the score doubles them with the music.
% A1: "5 4 3 2 1" once (score bars 3-4; bars 8 and 12 repeat bar 4 unnumbered);
% from A2 (score bar 20) the beats the tuba holds: A2 4 3 2 1, A3 3 2 1,
% A4 2 1, A5 1.
propre-count = \lyricmode {
  \skip 1 \skip 4. "5"8 "4" "3" "2" "1" \skip 1*6
  \repeat unfold 3 { \skip 1 \skip 2 "4"8 "3" "2" "1" } \skip 1*2
  \repeat unfold 3 { \skip 1 \skip 2 \skip 8 "3"8 "2" "1" } \skip 1*2
  \repeat unfold 3 { \skip 1 \skip 2. "2"8 "1" } \skip 1*2
  \repeat unfold 3 { \skip 1 \skip 2.. "1"8 } \skip 1*2
}
propreBassA = #(define-music-function (ending last) (ly:music? ly:music?)
  #{ \propre-bass-pattern $ending \propre-bass-pattern $ending
     \propre-bass-pattern $last \propre-bass-A-tail #})

propre-bass-B = {
  \repeat volta 2 {
  \grace s16 d,4 r8 ef,8 d,4 df,4 |  % 9
  \time 3/4 d,8. ef,16 r8 f,8 ef,4 |  % 10
  \time 4/4 d,4 r8 ef,8 d,4 df,4 |  % 11
  \time 3/4 d,8. ef,16 r8 g,8 ef,4 |  % 12
  }
  \repeat volta 2 {
  \time 4/4 d,4 r8 ef,8 d,4 df,4 |  % 13
  \time 3/4 d,8. ef,16 r8 f,8 ef,4 |  % 14
  \time 4/4 d,4 r8 ef,8 d,4 df,4 |  % 15
  d,8. ef,16 r8 f,8 r16 g,16 r8 a,4 |  % 16
  }
}

propre-bass-C = {
  ef,1~ |  % 17
  ef,1 |  % 18
  d,1~ |  % 19
  d,1 |  % 20
  ef,1~ |  % 21
  ef,1 |  % 22
  f,1~ |  % 23
  f,1 |  % 24
}

% ---- percussion ---------------------------------------------------------------
% Bass drum: a hit on every tuba attack, and on every beat of the score's
% countdown bar (pre ante pen ulti); where the tuba holds or ties over,
% the drum rests (drum notes are not split at bar lines, so nothing here may
% cross a half bar, which is a bar line in the score).
% Snare: displaced against the tuba in the A grooves, rests elsewhere; the
% tied sn8~ sn2 is a roll (score: r2 sn4 r4 | r2 sn8 sn r4 | r4 r8 sn sn4 sn4~ | sn1).
#(define (to-bass-drum m)
   (music-map
     (lambda (x)
       (if (and (music-is-of-type? x 'note-event) (ly:pitch? (ly:music-property x 'pitch)))
           (make-music 'NoteEvent 'drum-type 'bassdrum
                       'duration (ly:music-property x 'duration)
                       'articulations (ly:music-property x 'articulations))
           x))
     m))
toBassDrum = #(define-music-function (m) (ly:music?) (to-bass-drum m))

propre-bd-pattern      = \drummode { bd8 r8 r4 bd16 bd r8 r8. bd16 | }
propre-bd-pattern-tied = \drummode { r4 r4 bd16 bd r8 r8. bd16 | }  % after the tie of pass 3
propre-bd-five  = \drummode { bd16 bd r8 r8 bd8 bd8 bd bd bd | }
propre-bd-four  = \drummode { bd16 bd r8 r4 bd8-> bd bd bd | }
propre-bd-three = \drummode { bd16 bd r8 r4 bd8 bd bd bd | }
propre-bd-two   = \drummode { bd16 bd r8 r4 bd8 bd bd bd | }
propre-bd-one   = \drummode { bd16 bd r8 r4 bd8 bd bd bd | }
propre-bd-tail      = \drummode { bd16 bd r8 r8. bd16 bd4 r8. bd16 | bd4 r4 bd2 | }
propre-bd-tail-tied = \drummode { r16 bd16 r8 r8. bd16 bd4 r8. bd16 | bd4 r4 bd2 | }
propre-bd-B = \toBassDrum \propre-bass-B
propre-bd-C = \drummode { \time 4/4 \repeat unfold 4 { bd2 r2 | R1 | } }
propreBdA = #(define-music-function (ending) (ly:music?)
  #{ \time 4/4 \propre-bd-pattern $ending \propre-bd-pattern $ending \propre-bd-pattern $ending \propre-bd-tail #})

% The roll moves with the tuba's held note (score values):
%   A1 bar 3 beat 4 (tied over), A2 bar 4 beat 1 (accented), A3 beat 2 (tied
%   into the next bar, like the tuba), A4 beat 3, A5 beat 4.
propre-sn-one  = \drummode { r4 sn8 r8 r4 sn16 sn r8 | }
propre-sn-one-tied = \drummode { sn8:32 r8 sn8 r8 r4 sn16 sn r8 | }
propre-sn-five  = \drummode { r8 r16 sn16 sn8 sn8:32~ sn2:32 | }
propre-sn-four  = \drummode { r8 r16 sn16 sn8 r8 sn2:32-> | }
propre-sn-three = \drummode { r8 r16 sn16 sn8 r8 r8 sn4.:32~ | }
propre-sn-two   = \drummode { r8 r16 sn16 sn8 r8 r4 sn4:32 | }
propre-sn-ulti  = \drummode { r8 r16 sn16 sn8 r8 r4. sn8:32 | }
propreSnA = #(define-music-function (ending) (ly:music?)
  #{ \time 4/4 \propre-sn-one $ending \propre-sn-one $ending \propre-sn-one $ending \drummode { R1*2 } #})
propre-sn-A-ante = { \time 4/4
  \propre-sn-one \propre-sn-three \propre-sn-one-tied \propre-sn-three
  \propre-sn-one-tied \propre-sn-three \drummode { sn8:32 r8 r4 r2 | R1 | } }
propre-sn-B = \drummode {
  \repeat volta 2 { \grace s16 R1 | \time 3/4 R2. | \time 4/4 R1 | \time 3/4 R2. | }
  \repeat volta 2 { \time 4/4 R1 | \time 3/4 R2. | \time 4/4 R1 | R1 | }
}
propre-sn-C = \drummode { \time 4/4 R1*8 }

propre-drum-start = { \time 4/4 \tempo 4 = 100 }
propre-sn = { \propre-drum-start
  \propreSnA \propre-sn-five \propreSnA \propre-sn-four \propre-sn-A-ante
  \propreSnA \propre-sn-two \propreSnA \propre-sn-ulti
  \propre-sn-B \bar "|." }
propre-bd = { \propre-drum-start
  \propreBdA \propre-bd-five
  \propreBdA \propre-bd-four
  \time 4/4 \propre-bd-pattern \propre-bd-three \propre-bd-pattern-tied \propre-bd-three
    \propre-bd-pattern-tied \propre-bd-three \propre-bd-tail-tied
  \propreBdA \propre-bd-two
  \propreBdA \propre-bd-one
  \propre-bd-B \bar "|." }

% ---- the form, for the parts (rehearsal marks in propre-marks) ---------------
propre-markA = #(define-music-function (n) (string?)
  #{ \mark \markup \box \pad-markup #0.3 \bold #n #})
propre-marks = {
  \propre-markA "A1" s1*8 \propre-markA "A2" s1*8 \propre-markA "A3" s1*8
  \propre-markA "A4" s1*8 \propre-markA "A5" s1*8
  \grace s16 \mark #2 s1 s2. s1 s2. s1 s2. s1*2
}
% FORM: A1 A2 A3 A4 A5 B.  (propre-*-C is not in the form.)
%   A1  snare and bass drum (the bass drum carries the tuba's rhythm); trombone 2
%       and tuba enter for the last two bars (score 13-16)
%   A2  tuba and trombone 2 join, the "pre-" pass: whole notes, accented hit on 1
%   A3  trumpet 2 + trombone 1 in triplets, first note dropped; trumpet 1 hits;
%       trombone 2 with the tuba
%   A4  as A3, trumpet 1 plays the dropped notes, straight
%   A5  all: trumpets split the triplet chords, trombones in unison
propre-tacet-A = { R1*8 }
% A1 bars 7-8 (score 13-16): trombone 2 and tuba bring in the end of the figure.
propre-mid-A-first = { R1*6 d2 g2 | bf1 | }
propre-bass-A-first = { R1*6 \propre-bass-A-tail }
propre-high-one = { \clef treble \propre-start
  \propre-tacet-A \propre-tacet-A \propre-high-A-one-hits \propre-high-A-one-fill \propre-high-A-one
  \propre-high-B \bar "|." }
propre-high-two = { \clef treble \propre-start
  \propre-tacet-A \propre-tacet-A \propre-high-A-two-drop \propre-high-A-two-drop \propre-high-A-two
  \propre-high-B \bar "|." }
propre-mid-one = { \clef bass \propre-start
  \propre-tacet-A \propre-tacet-A \propre-mid-A-trip \propre-mid-A-trip \propre-mid-A-ulti
  \propre-mid-B \bar "|." }
propre-mid-two = { \clef bass \propre-start
  \propre-mid-A-first \propre-mid-A-four \propre-mid-A-ante \propre-mid-A-pen \propre-mid-A-ulti
  \propre-mid-B \bar "|." }
propre-bass = { \clef bass \propre-start
  \propre-bass-A-first
  \propreBassA \endFour \endFour
  \propreBassA \endThree \endThree
  \propreBassA \endTwo \endTwo
  \propreBassA \endOne \endOne
  \propre-bass-B \bar "|." }

\language "nederlands"
