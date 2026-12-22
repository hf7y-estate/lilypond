\version "2.24.0"
% FORM: A1 snare | A2 + trombone | A3 + winds (one staff, Spencer's trumpet
% melody in 6/8) | A4 trombone, winds and trumpet 2 (snare out) | A5 tutti:
% + trumpet 1, tuba, kick, cymbal, snare | B = Spencer's bars 9-24. Each A is
% Spencer's bars 1-8; the snare and trombone lines there are rewritten, and the
% kick follows the tuba and trumpets.
%
% Spencer Hitchcock's Propreantepenultimatum as he played it in (MusicXML from
% Logic, propreantepenultimatum.xml), cleaned up for reading. The music below is
% in his note values and 4/4 bars; the score doubles every duration and sets
% cut time, so each of his bars is two 2/2 bars. Concert pitch.
% Drums were exported as pitches (General MIDI note numbers); spencerDrums maps
% them: snare E -> snare, D -> acoustic snare; kick/tom F -> bass drum,
% G -> high floor tom; cymbal C-sharp -> crash, B-flat -> open hi-hat.
\include "../Global.ly"

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "Spencer's version, in cut time" composer = "Spencer Hitchcock" }

% trumpet 1 A (A5 only; score): d2 r2 | es2 r2 | c4 r4 r4 d4 | d4 d8 d d4 d8 d8 |,
% four times
spencer-tpt-one-A = {
  \repeat unfold 4 {
    d''4 r4 ees''4 r4 |
    c''8 r8 r8 d''8 d''8 d''16 d'' d''8 d''16 d''16 |
  }
}

spencer-tpt-one-B = {
  f''16 ees''16 ~ ees''8 f''16 ees''16 ~ ees''8 d''8 cis''8 d''8 cis''8 |  % 9
  c''8 bes'8 a'8 gis'8 \tuplet 3/2 { g'8 f'8 ees'8 } d'4 |  % 10
  d'1 ~ |  % 11
  d'2. fis'4 |  % 12
  d'16 ees'16 ~ ees'8 f'16 fis'16 ~ fis'8 g'8 gis'8 a'8 bes'8 |  % 13
  c''8 cis''8 d''8 ees''8 f''8 f''8 f''8 f''8 |  % 14
  ees''1 ~ |  % 15
  ees''2 d''2 |  % 16
  ees''1 ~ |  % 17
  ees''1 |  % 18
  d''1 ~ |  % 19
  d''1 |  % 20
  ees''1 ~ |  % 21
  ees''1 |  % 22
  c''1 ~ |  % 23
  c''1 |  % 24
}

% trumpet 2 A: Spencer's line without the first note of each (score) bar
spencer-tpt-two-A = {
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 1
  r8. d'16 ~ d'8 ees'16 d'16 r2 |  % 2
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 3
  r8. d'16 ~ d'8 ees'16 d'16 r2 |  % 4
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 5
  r8. d'16 ~ d'8 ees'16 d'16 r2 |  % 6
  r8. f'16 ~ f'8 g'8 r8. g'16 ~ g'8 bes'8 |  % 7
  r8. g'16 ~ g'8 bes'8 r2 |  % 8
}
% trumpet 2 A5: the phrase ends tie over into a whole note, like the winds
spencer-tpt-two-A-five = {
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 1
  r8. d'16 ~ d'8 ees'16 d'16 ~ d'2 |  % 2
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 3
  r8. d'16 ~ d'8 ees'16 d'16 ~ d'2 |  % 4
  r8. d'16 ~ d'8 d'8 r8. d'16 ~ d'8 d'8 |  % 5
  r8. d'16 ~ d'8 ees'16 d'16 ~ d'2 |  % 6
  r8. f'16 ~ f'8 g'8 r8. g'16 ~ g'8 bes'8 |  % 7
  r8. g'16 ~ g'8 bes'8 r2 |  % 8
}

spencer-tpt-two-B = {
  f''16 ees''16 ~ ees''8 f''16 ees''16 ~ ees''8 d''8 cis''8 d''8 cis''8 |  % 9
  c''8 bes'8 a'8 gis'8 \tuplet 3/2 { g'8 f'8 ees'8 } d'4 |  % 10
  d'1 ~ |  % 11
  d'2. fis'4 |  % 12
  d'16 ees'16 ~ ees'8 f'16 fis'16 ~ fis'8 g'8 gis'8 a'8 bes'8 |  % 13
  c''8 cis''8 d''8 ees''8 d''8 d''8 d''8 d''8 |  % 14
  fis'1 ~ |  % 15
  fis'2 g'2 |  % 16
  cis'1 ~ |  % 17
  cis'1 |  % 18
  d'1 ~ |  % 19
  d'1 |  % 20
  cis'1 ~ |  % 21
  cis'1 |  % 22
  ees'1 ~ |  % 23
  ees'1 |  % 24
}

% trombone A (score): d2 r2 | e2 r2 | f2.( fis4) | R1 | three times, then
% g4 r4 r2 | a1( | b2) r4 cis | cis4 cis8 cis cis4 cis8 cis8 | (the snare's rhythm)
spencer-tbn-A = {
  \repeat unfold 3 { d4 r4 e4 r4 | f4.( fis8) r2 | }  % 1-6
  g8 r8 r4 a2( |  % 7
  b4) r8 cis'8 cis'8 cis'16 cis' cis'8 cis'16 cis'16 |  % 8
}
% trombone A5 (score): d8 d r4 a2 | r2 e2 | r4. f8 r4 fis4-> | R1 |, three times,
% then the A tail
spencer-tbn-A-five = {
  \repeat unfold 3 { d16 d r8 a4 r4 e4 | r8. f16 r8 fis8-> r2 | }  % 1-6
  g8 r8 r4 a2( |  % 7
  b4) r8 cis'8 cis'8 cis'16 cis' cis'8 cis'16 cis'16 |  % 8
}

spencer-tbn-B = {
  a2 gis2 |  % 9
  g2 f4 d4 |  % 10
  d8. d16 r8 d8 ees4 ees8 ees8 |  % 11
  f8. g16 ~ g8 gis8 b4 c'4 |  % 12
  d2 f2 |  % 13
  g2 gis4 a4 |  % 14
  \tuplet 3/2 { c'4 c'4 c'4 } \tuplet 3/2 { bes4 a4 g4 } |  % 15
  f8. ees16 ~ ees8 f8 d2 |  % 16
  bes1 ~ |  % 17
  bes1 |  % 18
  a1 ~ |  % 19
  a1 |  % 20
  bes1 ~ |  % 21
  bes1 |  % 22
  g1 ~ |  % 23
  g1 |  % 24
}

% tuba A (A5 only; score): \grace es8( d1) | \grace es8( d1) | des2 r4 c4 |
% c4 c8 c c4 c8 c8 |, four times
spencer-tuba-A = {
  \grace ees,16( d,2) \grace ees,16( d,2) |
  des,4 r8 c,8 c,8 c,16 c, c,8 c,16 c,16 |
  \grace ees,16( d,2) \grace ees,16( d,2) |
  % score bar 72: c4 \grace d8( c4) c4 \grace d8( c4)
  des,4 r8 c,8 c,8 \grace d,16( c,8) c,8 \grace d,16( c,8) |
  \repeat unfold 2 {
    \grace ees,16( d,2) \grace ees,16( d,2) |
    des,4 r8 c,8 c,8 c,16 c, c,8 c,16 c,16 |
  }
}

spencer-tuba-B = {
  d,4 r8 ees,8 d,4 cis,4 |  % 9
  d,8. ees,16 r8 f,8 ees,4 d,4 |  % 10
  d,4 r8 ees,8 d,4 cis,4 |  % 11
  d,8. ees,16 r8 g,8 ees,4 d,4 |  % 12
  d,4 r8 ees,8 d,4 cis,4 |  % 13
  d,8. ees,16 r8 f,8 ees,4 d,4 |  % 14
  d,4 r8 ees,8 d,4 cis,4 |  % 15
  d,8. ees,16 r8 f,8 r16 g,16 r8 a,4 |  % 16
  ees,1 ~ |  % 17
  ees,1 |  % 18
  d,1 ~ |  % 19
  d,1 |  % 20
  ees,1 ~ |  % 21
  ees,1 |  % 22
  f,1 ~ |  % 23
  f,1 |  % 24
}

spencer-cym-A = {
  R1 |  % 1
  R1 |  % 2
  R1 |  % 3
  R1 |  % 4
  R1 |  % 5
  R1 |  % 6
  R1 |  % 7
  r2 r4 cis4 |  % 8
}

spencer-cym-B = {
  R1 |  % 9
  R1 |  % 10
  R1 |  % 11
  R1 |  % 12
  R1 |  % 13
  R1 |  % 14
  R1 |  % 15
  R1 |  % 16
  R1 |  % 17
  r2 r4 r8 bes,8 |  % 18
  R1 |  % 19
  r2 r4 bes,8 bes,8 |  % 20
  R1 |  % 21
  r2 r4 r8 bes,8 |  % 22
  R1 |  % 23
  r2 bes,4 bes,4 |  % 24
}

% snare A (score): sn8 sn r4 sn2 | r2 sn2 | r4. sn8 r4 sn4 | r4 \tuplet 3/2 { sn8 sn sn } r2 |
% three times, then sn8 sn r4 sn2 | r2 sn2 | r4. sn8 r4 sn4 | sn4 sn8 sn sn4 sn8 sn8 |
spencer-snare-A = {
  \repeat unfold 3 {
    e,16 e, r8 e,4 r4 e,4 |
    r8. e,16 r8 e,8 r8 \tuplet 3/2 { e,16 e, e, } r4 |
  }  % 1-6
  e,16 e, r8 e,4 r4 e,4 |  % 7
  r8. e,16 r8 e,8 e,8 e,16 e, e,8 e,16 e,16 |  % 8
}

spencer-snare-B = {
  r4 e,4 r4 e,8 e,8 |  % 9
  r8. e,16 r8 e,8 r8 e,16 d,16 e,8 e,8 |  % 10
  r4 e,4 r4 e,8 e,8 |  % 11
  r8. e,16 r8 e,8 r8 e,16 d,16 e,8 e,8 |  % 12
  r4 e,4 r4 e,8 e,8 |  % 13
  r8. e,16 r8 e,8 r8 e,16 d,16 e,8 e,8 |  % 14
  r4 e,4 r4 e,8 e,8 |  % 15
  r8. e,16 r8 e,8 r8 e,16 d,16 e,4 |  % 16
  r4 e,4 r4 e,4 |  % 17
  r4 e,4 r4 e,8 e,8 |  % 18
  r4 e,4 r4 e,4 |  % 19
  r4 e,4 r4 e,8 e,8 |  % 20
  r4 e,4 r4 e,4 |  % 21
  r4 e,4 r4 e,8 e,8 |  % 22
  r4 e,4 r4 e,4 |  % 23
  r4 e,4 r4 e,8 e,8 |  % 24
}

% kick A (A5 only): every fourth score bar takes the tuba's 4 8 8 4 8 8
spencer-kick-A = {
  f,16 f,16 r8 r4 f,16 f,16 r8 r8. f,16 |  % 1
  f,8. f,16 r8 f,16 f,16 f,8 f,16 f, f,8 f,16 f,16 |  % 2
  f,16 f,16 r8 r4 f,16 f,16 r8 r8. f,16 |  % 3
  f,8. f,16 r8 f,16 f,16 f,8 f,16 f, f,8 f,16 f,16 |  % 4
  f,16 f,16 r8 r4 f,16 f,16 r8 r8. f,16 |  % 5
  f,8. f,16 r8 f,16 f,16 f,8 f,16 f, f,8 f,16 f,16 |  % 6
  f,16 f,16 r8 r8. f,16 f,4 r8. f,16 |  % 7
  f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 |  % 8
}

spencer-kick-B = {
  g,8 g,8 < f, g, >8 g,8 g,16 f,16 g,8 < f, g, >8 g,8 |  % 9
  g,8 g,16 < f, g, >16 r8 g,8 < f, g, >4 < f, g, >8 g,8 |  % 10
  g,8 g,8 < f, g, >8 g,8 g,16 f,16 g,8 < f, g, >8 g,8 |  % 11
  g,8 g,16 < f, g, >16 r8 g,8 < f, g, >4 < f, g, >8 g,8 |  % 12
  g,8 g,8 < f, g, >8 g,8 g,16 f,16 g,8 < f, g, >8 g,8 |  % 13
  g,8 g,16 < f, g, >16 r8 g,8 < f, g, >4 < f, g, >8 g,8 |  % 14
  g,8 g,8 < f, g, >8 g,8 g,16 f,16 g,8 < f, g, >8 g,8 |  % 15
  g,8 g,16 < f, g, >16 r8 g,8 < f, g, >4 < f, g, >4 |  % 16
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 17
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 18
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 19
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 20
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 21
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 22
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 23
  < f, g, >8 g,8 g,8 g,8 < f, g, >8 g,8 g,8 g,8 |  % 24
}

#(define spencer-drum-map
   '(((2 . 0) . snare) ((1 . 0) . acousticsnare)
     ((3 . 0) . bassdrum) ((4 . 0) . highfloortom)
     ((0 . 1/2) . crashcymbal) ((6 . -1/2) . openhihat)))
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
spencer-winds-one-six = {
  r4. r4. | r4. r4. |
  f'8[ f' f'] bes'[ a' bes'] | c''8[ bes' g'16 f'] r4. |
  d''8[ d'' d''] es''[ d'' d''] | c''8[ d'' es''16 d''] r4. |
  es''8[ d'' c''] d''[ c'' bes'] | c''8[ es'' e''16 f''~] f''4. |
}
spencer-winds-two-six = {
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'] r4. |
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'] r4. |
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'] r4. |
  d'8[ f' g'] es'[ g' bes'] | a'8[ g' bes'16 b'~] b'4. |
}
% A5: every phrase end ties over, like the last bar (c8 d es16 d~ d4.)
spencer-winds-one-six-tied = {
  r4. r4. | r4. r4. |
  f'8[ f' f'] bes'[ a' bes'] | c''8[ bes' g'16 f'~] f'4. |
  d''8[ d'' d''] es''[ d'' d''] | c''8[ d'' es''16 d''~] d''4. |
  es''8[ d'' c''] d''[ c'' bes'] | c''8[ es'' e''16 f''~] f''4. |
}
spencer-winds-two-six-tied = {
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'~] d'4. |
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'~] d'4. |
  d'8[ d' d'] es'[ d' d'] | c'8[ d' es'16 d'~] d'4. |
  d'8[ f' g'] es'[ g' bes'] | a'8[ g' bes'16 b'~] b'4. |
}
tptSix = #(define-music-function (m) (ly:music?)
  #{ \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 $m \set Staff.timeSignatureFraction = 2/2 #})
sixBars = { s1*32 \repeat unfold 24 { s1 \once \override Staff.BarLine.stencil = ##f
                                       \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
tacetA = { R1*8 }
% the tuba's grace notes on A5's downbeats: a grace skip in every staff, so the
% bar line comes before the grace
graceSync = { s1*64 \repeat unfold 4 { \grace s8 s1 \grace s8 s1 s1*2 } }
spencer-words = \lyricmode {
  \override LyricText.extra-spacing-width = #'(-0.5 . 0.5)
  \skip 1*7 \skip 4. pro8 -- pre8 -- an16 -- te16 -- pen8 -- ul16 -- ti16 -- matum4
}
spencer-form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff \tempo 2 = 100
  \mark \markup \box \pad-markup #0.3 \bold "A1" \repeat unfold 4 { s1*4 \break }
  \mark \markup \box \pad-markup #0.3 \bold "A2" \repeat unfold 4 { s1*4 \break }
  \mark \markup \box \pad-markup #0.3 \bold "A3" \repeat unfold 4 { s1*4 \break }
  \mark \markup \box \pad-markup #0.3 \bold "A4" \repeat unfold 4 { s1*4 \break }
  \grace s8 \mark \markup \box \pad-markup #0.3 \bold "A5" s1*4 \break \repeat unfold 3 { \grace s8 s1*4 \break }
  \mark \markup \box \pad-markup #0.3 \bold "B" \repeat unfold 7 { s1*4 \break } s1*4
}

spencerScore = <<
  \new StaffGroup <<
    % A3-A5: the winds, both lines on one staff, in 6/8
    \new Staff \with { instrumentName = "Winds" shortInstrumentName = "Winds" midiInstrument = "clarinet" }
      << \graceSync \sixBars { \clef treble \key d \minor \cut { \tacetA \tacetA }
           \repeat unfold 2 { \tptSix \partCombine \spencer-winds-one-six \spencer-winds-two-six }
           \tptSix \partCombine \spencer-winds-one-six-tied \spencer-winds-two-six-tied
           \cut { \tacetA \tacetA } } >>
    % trumpet 2 above trumpet 1, next to the winds
    \new Staff \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      << \graceSync { \clef treble \key d \minor \cut { \tacetA \tacetA \tacetA \spencer-tpt-two-A \spencer-tpt-two-A-five \spencer-tpt-two-B } } >>
    \new Staff \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" midiInstrument = "trumpet" }
      << \graceSync { \clef treble \key d \minor \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tpt-one-A \spencer-tpt-one-B } \bar "|." } >>
    \new Staff \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" midiInstrument = "trombone" }
      << \graceSync { \clef bass \key d \minor \cut { \tacetA \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A-five \spencer-tbn-B } } >>
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      << \graceSync { \clef bass \key d \minor \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tuba-A \spencer-tuba-B } } >>
  >>
  \new StaffGroup <<
    \new DrumStaff \with { instrumentName = "Cymbal" shortInstrumentName = "Cym" }
      << \graceSync { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-cym-A \spencer-cym-B } } >>
    \new DrumStaff \with { instrumentName = "Snare" shortInstrumentName = "S.D." }
      << \graceSync \spencer-form \cut \spencerDrums { \spencer-snare-A \spencer-snare-A \spencer-snare-A \tacetA \spencer-snare-A \spencer-snare-B } >>
    \new Lyrics { \shiftDurations #-1 #0 \spencer-words }
    \new DrumStaff \with { instrumentName = "Kick / Tom" shortInstrumentName = "B.D." }
      << \graceSync { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-kick-A \spencer-kick-B } } >>
  >>
>>

\score {
  \spencerScore
  \layout { indent = 22\mm short-indent = 10\mm
    \context { \Score \undo \omit BarNumber }
    % doubled notes and rests are split at the bar lines and tied
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    % French score: a staff that rests for a whole system is left out of it
    \context { \Staff \RemoveAllEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
    \context { \DrumStaff \RemoveAllEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
  }
}
\score { \unfoldRepeats \spencerScore \midi { } }
