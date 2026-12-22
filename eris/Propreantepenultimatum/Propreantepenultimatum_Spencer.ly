\version "2.24.0"
% Spencer Hitchcock's Propreantepenultimatum as he played it in (MusicXML from
% Logic, propreantepenultimatum.xml), cleaned up for reading. The music below is
% in his note values and 4/4 bars; the score doubles every duration and sets
% cut time, so each of his bars is two 2/2 bars. Concert pitch.
% Drums were exported as pitches (General MIDI note numbers); spencerDrums maps
% them: snare E -> snare, D -> acoustic snare; kick/tom F -> bass drum,
% G -> high floor tom; cymbal C-sharp -> crash, B-flat -> open hi-hat.
\include "../Global.ly"

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "Spencer's version, in cut time" composer = "Spencer Hitchcock" }

spencer-tpt-one = \relative f' {
  % quarter-note triplets in trumpet 2's rhythm (score: 4. 8~ 4 4)
  R1*2 |  % 1-2
  f8. f16~ f8 f8 bes8. a16~ a8 bes8 |  % 3
  c8. bes16 ~ bes8 g16 f16 r2 |  % 4
  d'8. d16~ d8 d8 es8. d16~ d8 d8 |  % 5
  c8. d16 ~ d8 es16 d16 r2 |  % 6
  es8. d16~ d8 c8 d8. c16~ c8 bes8 |  % 7
  c8. es16~ es8 e8 f2 |  % 8
  f16 es16 ~ es8 f16 es16 ~ es8 d8 cis8 d8 cis8 |  % 9
  c8 bes8 a8 gis8 \tuplet 3/2 { g8 f8 es8 } d4 |  % 10
  d1 ~ |  % 11
  d2. fis4 |  % 12
  d16 es16 ~ es8 f16 fis16 ~ fis8 g8 gis8 a8 bes8 |  % 13
  c8 cis8 d8 es8 f8 f8 f8 f8 |  % 14
  es1 ~ |  % 15
  es2 d2 |  % 16
  es1 ~ |  % 17
  es1 |  % 18
  d1 ~ |  % 19
  d1 |  % 20
  es1 ~ |  % 21
  es1 |  % 22
  c1 ~ |  % 23
  c1 |  % 24
}  % 24 bars

spencer-tpt-two = \relative d' {
  % quarter-note triplets rewritten in the rhythm of bar 2 (score: 4. 8~ 4 4)
  d8. d16~ d8 d8 es8. d16~ d8 d8 |  % 1
  c8. d16~ d8 es16 d16 r2 |  % 2
  d8. d16~ d8 d8 es8. d16~ d8 d8 |  % 3
  c8. d16~ d8 es16 d16 r2 |  % 4
  d8. d16~ d8 d8 es8. d16~ d8 d8 |  % 5
  c8. d16~ d8 es16 d16 r2 |  % 6
  d8. f16~ f8 g8 es8. g16~ g8 bes8 |  % 7
  a8. g16~ g8 bes8 b2 |  % 8
  f'16 es16 ~ es8 f16 es16 ~ es8 d8 cis8 d8 cis8 |  % 9
  c8 bes8 a8 gis8 \tuplet 3/2 { g8 f8 es8 } d4 |  % 10
  d1 ~ |  % 11
  d2. fis4 |  % 12
  d16 es16 ~ es8 f16 fis16 ~ fis8 g8 gis8 a8 bes8 |  % 13
  c8 cis8 d8 es8 d8 d8 d8 d8 |  % 14
  fis,1 ~ |  % 15
  fis2 g2 |  % 16
  cis,1 ~ |  % 17
  cis1 |  % 18
  d1 ~ |  % 19
  d1 |  % 20
  cis1 ~ |  % 21
  cis1 |  % 22
  es1 ~ |  % 23
  es1 |  % 24
}  % 24 bars

spencer-tbn = \relative d {
  % bars 1-8 (score): d1( | e2) r2 | f2. fis4-> | R1 | twice, then
  % d1( | e2) r2 | f1( | fis1 | g4) r4 r2 | a1( | b2) r4 cis | cis cis cis cis |
  \repeat unfold 2 { d2( e4) r4 | f4. fis8-> r2 | }  % 1-4
  d2( e4) r4 |  % 5
  f2( fis2 |  % 6
  g8) r8 r4 a2( |  % 7
  b4) r8 cis8 cis8 cis cis cis |  % 8
  a2 gis2 |  % 9
  g2 f4 d4 |  % 10
  d8. d16 r8 d8 es4 es8 es8 |  % 11
  f8. g16 ~ g8 gis8 b4 c4 |  % 12
  d,2 f2 |  % 13
  g2 gis4 a4 |  % 14
  \tuplet 3/2 { c4 c4 c4 } \tuplet 3/2 { bes4 a4 g4 } |  % 15
  f8. es16 ~ es8 f8 d2 |  % 16
  bes'1 ~ |  % 17
  bes1 |  % 18
  a1 ~ |  % 19
  a1 |  % 20
  bes1 ~ |  % 21
  bes1 |  % 22
  g1 ~ |  % 23
  g1 |  % 24
}  % 24 bars

spencer-tuba = \relative d, {
  % bars 1-6 (score: d8 d r4 r2 | d8 d r4 r4. d8 | d4 r4 r4 c4 | R1):
  % Spencer's figure, his pickup (c, e-flat, c) on beat 4 of the third bar
  d16 d r8 r4 d16 d r8 r8. d16 |  % 1
  d8 r8 r8 c8 r2 |  % 2
  d16 d r8 r4 d16 d r8 r8. d16 |  % 3
  d8 r8 r8 es8 r2 |  % 4
  d16 d r8 r4 d16 d r8 r8. d16 |  % 5
  d8 r8 r8 c8 r2 |  % 6
  d16 d16 r8 r8. es16 es4 r8. e16 |  % 7
  e4 r4 f2 |  % 8
  d4 r8 es8 d4 cis4 |  % 9
  d8. es16 r8 f8 es4 d4 |  % 10
  d4 r8 es8 d4 cis4 |  % 11
  d8. es16 r8 g8 es4 d4 |  % 12
  d4 r8 es8 d4 cis4 |  % 13
  d8. es16 r8 f8 es4 d4 |  % 14
  d4 r8 es8 d4 cis4 |  % 15
  d8. es16 r8 f8 r16 g16 r8 a4 |  % 16
  es1 ~ |  % 17
  es1 |  % 18
  d1 ~ |  % 19
  d1 |  % 20
  es1 ~ |  % 21
  es1 |  % 22
  f1 ~ |  % 23
  f1 |  % 24
}  % 24 bars

spencer-cym = \relative cis {
  R1*7 |  % 1-7
  r2 r4 cis4 |  % 8
  R1*2 |  % 9-10
  R1*2 |  % 11-12
  R1*2 |  % 13-14
  R1*2 |  % 15-16
  R1 |  % 17
  r2 r4 r8 bes8 |  % 18
  R1 |  % 19
  r2 r4 bes8 bes8 |  % 20
  R1 |  % 21
  r2 r4 r8 bes8 |  % 22
  R1 |  % 23
  r2 bes4 bes4 |  % 24
}  % 24 bars

spencer-snare = \relative e, {
  r4 e4 r4 e4 |  % 1
  r8. e16 r8 e8 r8. e16 e16 e16 r8 |  % 2  (score bar 3: last note on beat 4)
  r4 e4 r4 e4 |  % 3
  r8. e16 r4 r8. e16 e16 e16 r8 |  % 4
  r4 e4 r4 e4 |  % 5
  r8. e16 r4 r8. e16 e16 e16 r8 |  % 6
  r4 e4 r4 e4 |  % 7
  r4 e4 e4 \tuplet 3/2 { e16 e16 e16 } r8 |  % 8
  r4 e4 r4 e8 e8 |  % 9
  r8. e16 r8 e8 r8 e16 d16 e8 e8 |  % 10
  r4 e4 r4 e8 e8 |  % 11
  r8. e16 r8 e8 r8 e16 d16 e8 e8 |  % 12
  r4 e4 r4 e8 e8 |  % 13
  r8. e16 r8 e8 r8 e16 d16 e8 e8 |  % 14
  r4 e4 r4 e8 e8 |  % 15
  r8. e16 r8 e8 r8 e16 d16 e4 |  % 16
  r4 e4 r4 e4 |  % 17
  r4 e4 r4 e8 e8 |  % 18
  r4 e4 r4 e4 |  % 19
  r4 e4 r4 e8 e8 |  % 20
  r4 e4 r4 e4 |  % 21
  r4 e4 r4 e8 e8 |  % 22
  r4 e4 r4 e4 |  % 23
  r4 e4 r4 e8 e8 |  % 24
}  % 24 bars

spencer-kick = \relative f, {
  f16 f r8 r4 f16 f r8 r8. f16 |  % 1  (score bars 1-2: the tuba's rhythm)
  f8. f16 r8 f16 f16 r2 |  % 2  (score bar 3: the trumpets' rhythm, the tie a rest)
  f16 f r8 r4 f16 f r8 r8. f16 |  % 3
  f8. f16 r8 f16 f16 r2 |  % 4
  f16 f r8 r4 f16 f r8 r8. f16 |  % 5
  f8. f16 r8 f16 f16 r2 |  % 6
  f16 f r8 r8. f16 f4 r8. f16 |  % 7  (tuba's rhythm)
  f8. f16 r8 f8 f4 r4 |  % 8  (trumpet 2's rhythm)
  g8 g8 <f g>8 g8 g16 f16 g8 <f g>8 g8 |  % 9
  g8 g16 <f g>16 r8 g8 <f g>4 <f g>8 g8 |  % 10
  g8 g8 <f g>8 g8 g16 f16 g8 <f g>8 g8 |  % 11
  g8 g16 <f g>16 r8 g8 <f g>4 <f g>8 g8 |  % 12
  g8 g8 <f g>8 g8 g16 f16 g8 <f g>8 g8 |  % 13
  g8 g16 <f g>16 r8 g8 <f g>4 <f g>8 g8 |  % 14
  g8 g8 <f g>8 g8 g16 f16 g8 <f g>8 g8 |  % 15
  g8 g16 <f g>16 r8 g8 <f g>4 <f g>4 |  % 16
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 17
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 18
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 19
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 20
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 21
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 22
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 23
  <f g>8 g8 g8 g8 <f g>8 g8 g8 g8 |  % 24
}  % 24 bars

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

spencerScore = <<
  \new StaffGroup <<
    \new Staff \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" midiInstrument = "trumpet" }
      { \clef treble \key d \minor \tempo 2 = 100 \cut \spencer-tpt-one \bar "|." }
    \new Staff \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      { \clef treble \key d \minor \cut \spencer-tpt-two }
    \new Staff \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" midiInstrument = "trombone" }
      { \clef bass \key d \minor \cut \spencer-tbn }
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      { \clef bass \key d \minor \cut \spencer-tuba }
  >>
  \new StaffGroup <<
    \new DrumStaff \with { instrumentName = "Cymbal" shortInstrumentName = "Cym" }
      { \cut \spencerDrums \spencer-cym }
    \new DrumStaff \with { instrumentName = "Snare" shortInstrumentName = "S.D." }
      { \cut \spencerDrums \spencer-snare }
    \new DrumStaff \with { instrumentName = "Kick / Tom" shortInstrumentName = "B.D." }
      { \cut \spencerDrums \spencer-kick }
  >>
>>

\score {
  \spencerScore
  \layout { indent = 22\mm short-indent = 10\mm
    \context { \Score \undo \omit BarNumber }
    % doubled notes and rests are split at the bar lines and tied
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
    \context { \DrumStaff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
  }
}
\score { \unfoldRepeats \spencerScore \midi { } }
