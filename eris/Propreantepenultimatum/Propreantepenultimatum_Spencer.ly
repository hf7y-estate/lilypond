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

% trumpet 1 A (A5 only; score): d2 r2 | es2 r2 | c4 r4 r4 d4 | d4 es8 d d4 es8 d |,
% four times
spencer-tpt-one-A = {
\repeat volta 3 { d''4 r4 ees''4 r4 | c''8 r8 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 | }
  d''4 r4 ees''4 r4 | c''8 r8 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 |
}

spencer-tpt-one-B = {
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4 r4 a4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8 r8 a'8 aes'8 \time 1/2 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 84: a half bar)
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


spencer-tpt-two-B = {
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4 r4 a4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8 r8 a'8 aes'8 \time 1/2 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 84: a half bar)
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
\repeat volta 3 { d4 r4 e4 r4 | f4.( fis8) r2 | }
  g8 r8 r4 a2( | b4) r8 cis'8 cis'8 cis'16 cis' cis'8 cis'16 cis'16 |
}
% trombone A5 (score): d'8 d' r4 d2 | r2 es2 | r4. f8 r4 fis4 | R1 |, three times,
% then the A tail
spencer-tbn-A-five = {
\repeat volta 3 { d'16 d' r8 d4 r4 ees4 | r8. f16 r8 fis8 r2 | }
  g8 r8 r4 a2( | b4) r8 cis'8 cis'8 cis'16 cis' cis'8 cis'16 cis'16 |
}

spencer-tbn-B = {
  a2 gis2 |  % 9
  g2 \time 1/2 f4 \time 2/2 |  % 10 (score 84: a half bar)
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

% tuba A (A5 only; score): es8( d4.) r2 | es8( d4.) r2 | des2 r4 c4 |
% c4 d8 c c4 d8 c |, four times
spencer-tuba-A = {
\repeat volta 3 { ees,16( d,8.) r4 ees,16( d,8.) r4 | des,4 r8 c,8 c,8 d,16 c, c,8 d,16 c,16 | }
  ees,16( d,8.) r4 ees,16( d,8.) r4 | des,4 r8 c,8 c,8 d,16 c, c,8 d,16 c,16 |
}

spencer-tuba-B = {
  d,4 r8 ees,8 d,4 cis,4 |  % 9
  d,8. ees,16 r8 f,8 \time 1/2 ees,4 \time 2/2 |  % 10 (score 84: a half bar)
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
\repeat volta 3 { R1 | R1 | }
  R1 | r2 r4 cis4 |
}

spencer-cym-B = {
  R1 |  % 9
  r2 \time 1/2 r4 \time 2/2 |  % 10 (score 84: a half bar)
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
\repeat volta 3 { e,16 e, r8 e,4 r4 e,4 | r8. e,16 r8 e,8 r8 \tuplet 3/2 { e,16 e, e, } r4 | }
  e,16 e, r8 e,4 r4 e,4 | r8. e,16 r8 e,8 e,8 e,16 e, e,8 e,16 e,16 |
}

spencer-snare-B = {
  r4 e,4 r4 e,8 e,8 |  % 9
  r8. e,16 r8 e,8 \time 1/2 r8 e,16 d,16 \time 2/2 |  % 10 (score 84: a half bar)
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

% kick A (A5 only): every third score bar bd4. bd8 r4 bd4, every fourth
% the tuba's 4 8 8 4 8 8
spencer-kick-A = {
\repeat volta 3 { f,16 f,16 r8 r4 f,16 f,16 r8 r8. f,16 | f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 | }
  f,16 f,16 r8 r8. f,16 f,4 r8. f,16 | f,8. f,16 r8 f,8 f,8 f,16 f, f,8 f,16 f,16 |
}

% kick B (score), with the tuba: bd4 bd bd bd | bd2 bd2 | bd4. bd8 r4 bd4 | bd2 bd2 |,
% through the whole B section (replaces Spencer's kick/tom there)
spencer-kick-B = {
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 \time 1/2 f,4 \time 2/2 |  % score 84: a half bar
  \repeat unfold 7 {
    f,8 f, f, f, f,4 f,4 |
    f,8. f,16 r8 f,8 f,4 f,4 |
  }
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
% Winds A, folded: the repeat's three passes stacked as chords (lower line,
% then the top line's 2nd and 3rd passes; the parts unfold them); bars 13-16
% part-combined. A5 ties each phrase end over (es16 d~ d4.).
spencer-winds-tail-one = { es''8[ d'' c''] d''[ c'' bes'] | c''8[ es'' e''16 f''~] f''4. | }
spencer-winds-tail-two = { d'8[ f' g'] es'[ g' bes'] | a'8[ g' bes'16 b'~] b'4. | }
spencer-winds-A = {
  \repeat volta 3 {
    <d' f' d''>8[ q q] <es' bes' es''>[ <d' a' d''> <d' bes' d''>] |
    <c' c''>8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>] r4. |
  }
  \partCombine \spencer-winds-tail-one \spencer-winds-tail-two
}
spencer-winds-A-tied = {
  \repeat volta 3 {
    <d' f' d''>8[ q q] <es' bes' es''>[ <d' a' d''> <d' bes' d''>] |
    <c' c''>8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>~] q4. |
  }
  \partCombine \spencer-winds-tail-one \spencer-winds-tail-two
}
% Trumpet 2 A, in 6/8 under the winds: the winds' lower line without the first
% note of each group, the rest beamed in (r8[ d d]); A5 ties the phrase ends over.
spencer-tpt-two-six-A = {
  \repeat volta 3 { r8[ d' d'] r[ d' d'] | r8[ d' es'16 d'] r4. | }
  r8[ f' g'] r[ g' bes'] | r8[ g' bes'16 b'] r4. |
}
spencer-tpt-two-six-A-five = {
  \repeat volta 3 { r8[ d' d'] r[ d' d'] | r8[ d' es'16 d'~] d'4. | }
  r8[ f' g'] r[ g' bes'] | r8[ g' bes'16 b'] r4. |
}
% Winds, printed with trumpet 2 on one staff: bars 13-16 as chords too
spencer-winds-tail-chords = {
  <d' es''>8[ <f' d''> <g' c''>] <es' d''>[ <g' c''> bes'] |
  <a' c''>8[ <g' es''> <bes' e''>16 <b' f''>~] q4. |
}
spencer-winds-A-print = {
  \repeat volta 3 {
    <d' f' d''>8[ q q] <es' bes' es''>[ <d' a' d''> <d' bes' d''>] |
    <c' c''>8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>] r4. |
  }
  \spencer-winds-tail-chords
}
spencer-winds-A-tied-print = {
  \repeat volta 3 {
    <d' f' d''>8[ q q] <es' bes' es''>[ <d' a' d''> <d' bes' d''>] |
    <c' c''>8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>~] q4. |
  }
  \spencer-winds-tail-chords
}
tptSix = #(define-music-function (m) (ly:music?)
  #{ \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 $m \set Staff.timeSignatureFraction = 2/2 #})
sixBars = { s1*16 \repeat unfold 12 { s1 \once \override Staff.BarLine.stencil = ##f
                                       \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
tacetA = { \repeat volta 3 { R1*2 } R1*2 }  % an A, folded
tacetB = { R1 R2 \time 1/2 R4 \time 2/2 R1*14 }  % B, with its half bar
spencer-words = \lyricmode {
  \override LyricText.extra-spacing-width = #'(-0.5 . 0.5)
  \skip 1*3 \skip 4. pro8 -- pre8 -- an16 -- te16 -- pen8 -- ul16 -- ti16 -- matum4
}
spencer-form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff \tempo 2 = 100
  % each A folded: bars 1-4 repeated three times, then 13-16; bar numbers as if written out
  \mark \markup \box \pad-markup #0.3 \bold "A1" s1*4 \textEndMark "3×" \set Score.currentBarNumber = #13 s1*4 \break
  \mark \markup \box \pad-markup #0.3 \bold "A2" s1*4 \textEndMark "3×" \set Score.currentBarNumber = #29 s1*4 \break
  \mark \markup \box \pad-markup #0.3 \bold "A3" s1*4 \textEndMark "3×" \set Score.currentBarNumber = #45 s1*4 \break
  \mark \markup \box \pad-markup #0.3 \bold "A4" s1*4 \textEndMark "3×" \set Score.currentBarNumber = #61 s1*4 \break
  \mark \markup \box \pad-markup #0.3 \bold "A5" s1*4 \textEndMark "3×" \set Score.currentBarNumber = #77 s1*4 \break
  \mark \markup \box \pad-markup #0.3 \bold "B" s1*3 s2 \break \repeat unfold 6 { s1*4 \break } s1*4  % bar 84 is a half bar
}

spencerScore = <<
  \new StaffGroup <<
    % A3-A5: the winds, both lines on one staff, in 6/8
    \new Staff = "Winds" \with { instrumentName = "Winds" shortInstrumentName = "Winds" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \key d \minor \cut { \tacetA \tacetA }
           \tptSix \spencer-winds-A \tptSix \spencer-winds-A \tptSix \spencer-winds-A-tied
           \cut \tacetB } >>
    % trumpet 2 above trumpet 1, next to the winds
    \new Staff = "Trumpet 2" \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      << { \clef treble \key d \minor \cut { \tacetA \tacetA \tacetA }
           \tptSix \spencer-tpt-two-six-A \tptSix \spencer-tpt-two-six-A-five \cut \tacetB } >>
    \new Staff = "Trumpet 1" \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" midiInstrument = "trumpet" }
      << { \clef treble \key d \minor \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tpt-one-A }
           % B: both trumpets on this staff
           \set Staff.shortInstrumentName = "Tpt 1, 2"
           \cut \partCombine \spencer-tpt-one-B \spencer-tpt-two-B \bar "|." } >>
    \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" midiInstrument = "trombone" }
      << { \clef bass \key d \minor \cut { \tacetA \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A-five \spencer-tbn-B } } >>
    \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" midiInstrument = "tuba" }
      << { \clef bass \key d \minor \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tuba-A \spencer-tuba-B } } >>
  >>
  \new StaffGroup <<
    \new DrumStaff = "Cymbal" \with { instrumentName = "Cymbal" shortInstrumentName = "Cym" }
      << { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-cym-A \spencer-cym-B } } >>
    \new DrumStaff = "Snare" \with { instrumentName = "Snare" shortInstrumentName = "S.D." }
      << \spencer-form \cut \spencerDrums { \spencer-snare-A \spencer-snare-A \spencer-snare-A \tacetA \spencer-snare-A \spencer-snare-B } >>
    \new Lyrics { \shiftDurations #-1 #0 \spencer-words }
    \new DrumStaff = "Kick" \with { instrumentName = "Kick / Tom" shortInstrumentName = "B.D." }
      << { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-kick-A \spencer-kick-B } } >>
  >>
>>

% ---- the printed score -------------------------------------------------------
% A1-A4 share their music, so the page prints them once, inside a 4x repeat,
% with a cue box for who plays each time; A5 follows, then B. (The MIDI score
% below plays the passes written out, each with its own players.)
% Cue box and repeat count after muertos/Style.ily's cueBox and numRepeats.
cue-pad = #0.5
cue-offset = #-8
numRepeats = #(define-scheme-function (arg) (markup?)
  #{ \textEndMark \markup { #arg } #})
cueBox = #(define-scheme-function (arg) (markup?)
  #{ \tweak direction #DOWN \tweak Y-offset #cue-offset
     \textEndMark \markup \fill-line { \box \pad-markup #cue-pad \column { \small #arg } } #})
sixBarsPrint = { \repeat unfold 8 { s1 \once \override Staff.BarLine.stencil = ##f
                                      \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
spencer-form-print = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff \tempo 2 = 100
  \mark \markup \box \pad-markup #0.3 \bold "A1–A4"
  s1*4 \numRepeats "3×" \set Score.currentBarNumber = #13 \break
  s1*4 \bar "||"  % sections repeat as a rule: no repeat sign here; the cue box gives the passes
  \cueBox \markup \column {
    \line { \bold "1st" "time: snare" }
    \line { \bold "2nd" "time: tbn + sn" }
    \line { \bold "3rd" "time: tbn + sn + winds" }
    \line { \bold "4th" "time: tbn + winds + tpt 2 (sn tacet)" } }
  \set Score.currentBarNumber = #65 \pageBreak
  \mark \markup \box \pad-markup #0.3 \bold "A5"
  s1*4 \numRepeats "3×" \set Score.currentBarNumber = #77 \break \noPageBreak
  s1*4 \bar "||" \pageBreak
  \mark \markup \box \pad-markup #0.3 \bold "B" s1*3 s2 \break \repeat unfold 6 { s1*4 \break } s1*4  % bar 84 is a half bar
}
spencerPrint = \new StaffGroup <<
  \new DrumStaff = "Snare" \with { instrumentName = "Snare" shortInstrumentName = "S.D." }
    << \spencer-form-print \cut \spencerDrums {
         \spencer-snare-A \spencer-snare-A \spencer-snare-B } >>
  \new Lyrics { \shiftDurations #-1 #0 \spencer-words }
  \new Staff = "Trombone" \with { instrumentName = "Trombone" shortInstrumentName = "Tbn" }
    { \clef bass \key d \minor
      % A: the trombone's bar lines do not reach down to the 6/8 staff
      \override Staff.BarLine.allow-span-bar = ##f
      \cut { \spencer-tbn-A \spencer-tbn-A-five }
      \revert Staff.BarLine.allow-span-bar
      \cut \spencer-tbn-B }
  % winds (stems up) and trumpet 2 (stems down) on one staff
  \new Staff = "Winds" \with { instrumentName = \markup \center-column { "Winds" "Tpt 2" }
                                shortInstrumentName = \markup \center-column { "Winds" "Tpt 2" } }
    << \sixBarsPrint { \clef treble \key d \minor s1*32 }
       \new Voice { \voiceOne \tptSix \spencer-winds-A-print \tptSix \spencer-winds-A-tied-print \cut \tacetB }
       \new Voice { \voiceTwo \tptSix \spencer-tpt-two-six-A \tptSix \spencer-tpt-two-six-A-five \cut \tacetB } >>
  \new Staff = "Trumpet 1" \with { instrumentName = "Trumpet 1" shortInstrumentName = "Tpt 1" }
    { \clef treble \key d \minor \cut { \tacetA \spencer-tpt-one-A }
      \set Staff.shortInstrumentName = "Tpt 1, 2"
      \cut \partCombine \spencer-tpt-one-B \spencer-tpt-two-B \bar "|." }
  \new Staff = "Tuba" \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
    { \clef bass \key d \minor \cut { \tacetA \spencer-tuba-A \spencer-tuba-B } }
  \new DrumStaff = "Cymbal" \with { instrumentName = "Cymbal" shortInstrumentName = "Cym" }
    { \cut \spencerDrums { \tacetA \spencer-cym-A \spencer-cym-B } }
  \new DrumStaff = "Kick" \with { instrumentName = "Kick / Tom" shortInstrumentName = "B.D." }
    { \cut \spencerDrums { \tacetA \spencer-kick-A \spencer-kick-B } }
>>

\score {
  \spencerPrint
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
