\version "2.24.0"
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
#(set-global-staff-size 18)  % C may run onto page 2

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" composer = "raw potato" }

% trumpet 1 A (A5 only; score): d2 r2 | es2 r2 | c4 r4 r4 d4 | d4 es8 d d4 es8 d |,
% four times
spencer-tpt-one-A = {
  \repeat volta 3 { d''4 r4 ees''4 r4 | c''8 r8 r8 d''8 d''8 ees''16 d'' d''8 ees''16 d''16 | }
  d''8 r8 r4 ees''2( | c''4) r8 d''8 |  % score 13-15: d4 r4 r2 | es1( | c2) r4 d4, the trombone's rhythm
}

spencer-tpt-one-B = {
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 83 and 91 in the trombone's bar-87 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8. a'16 r8 aes'8 \time 1/2 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 84: a half bar)
  R1 |  % 11 (low block)
  r2 \time 1/2 r4 \time 2/2 |  % 12 (low block) (score 88: a half bar)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  c''8. d''16 r8 ees''8 \time 1/2 f''8 f''8 \time 2/2 |  % 14 (score 92: a half bar)
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}


spencer-tpt-two-B = {
  % score 81-84: f8 es4. f8 es4. | d2 r4 c4 | b4. a8 r4 aes4 | \time 1/2 \tuplet 3/2 { g4 f es } |
  % (bars 83 and 91 in the trombone's bar-87 rhythm)
  f''16 ees''8. f''16 ees''8. d''4 r8 c''8 |  % 9
  b'8. a'16 r8 aes'8 \time 1/2 \tuplet 3/2 { g'8 f'8 ees'8 } \time 2/2 |  % 10 (score 84: a half bar)
  R1 |  % 11 (low block)
  r2 \time 1/2 r4 \time 2/2 |  % 12 (low block) (score 88: a half bar)
  d'16 ees'8. f'16 fis'8. g'4 r8 bes'8 |  % 13 (89-91 in the rhythm of 81-83)
  c''8. d''16 r8 ees''8 \time 1/2 d''8 d''8 \time 2/2 |  % 14 (score 92: a half bar)
  R1 |  % 15 (low block)
  R1 |  % 16 (low block)
}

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

spencer-tbn-B = {
  R1 |  % 9 (high block)
  r2 \time 1/2 r4 \time 2/2 |  % 10 (high block; score 84: a half bar)
  d8 d d d ees4 ees8 ees8 |  % 11 (first bar: four quarters, the bass drum's rhythm)
  f8. g16 r8 gis8 \time 1/2 b4 \time 2/2 |  % 12 (score 87: f4. g8 r4 gis4; 88: a half bar)
  R1 |  % 13 (high block)
  r2 \time 1/2 r4 \time 2/2 |  % 14 (high block; score 92: a half bar)
  c'8 c' c' c' bes4 a8 g8 |  % 15 (first bar: four quarters, as bar 11)
  f8. ees16 r8 f8 c8 d16 c c8 d16 c16 |  % 16 (score 96: c4 d8 c c4 d8 c, the tuba's A bar 4)
}

% tuba A (score): es8 d4. r2 | es8 d4. r4. d8 | des2 r4 c4 | c4 d8 c c4 d8 c |
% (no slurs, no tie)
spencer-tuba-A = {
  \repeat volta 3 { ees,16 d,8. r4 ees,16 d,8. r8. d,16 | des,4 r8 c,8 c,8 d,16 c, c,8 d,16 c,16 | }
  ees,16 d,8. r4 ees,16 d,8. r8. d,16 | des,4 r8 c,8 |
}

spencer-tuba-B = {
  R1 |  % 9 (B's first four bars: tuba tacet)
  r2 \time 1/2 r4 \time 2/2 |  % 10 (a half bar)
  d,4 r8 ees,8 d,4 cis,4 |  % 11
  d,8. ees,16 r8 g,8 \time 1/2 ees,4 \time 2/2 |  % 12 (score 88: a half bar)
  d,4 r8 ees,8 d,4 cis,4 |  % 13
  d,8. ees,16 r8 f,8 \time 1/2 ees,4 \time 2/2 |  % 14 (score 92: a half bar)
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
  r2 \time 1/2 r4 \time 2/2 |  % 10 (score 84: a half bar)
  R1 |  % 11
  r2 \time 1/2 r4 \time 2/2 |  % 12 (score 88: a half bar)
  R1 |  % 13
  r2 \time 1/2 r4 \time 2/2 |  % 14 (score 92: a half bar)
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
  r2 \time 1/2 r4 \time 2/2 |  % 10 (a half bar)
  r4 e,4 r4 e,8 e,8 |  % 11
  r8. e,16 r8 e,8 \time 1/2 r8 e,16 d,16 \time 2/2 |  % 12 (score 88: a half bar)
  r4 e,4 r4 e,8 e,8 |  % 13
  r8. e,16 r8 e,8 \time 1/2 r8 e,16 d,16 \time 2/2 |  % 14 (score 92: a half bar)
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
  r2 \time 1/2 r4 \time 2/2 |  % a half bar
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 \time 1/2 f,4 \time 2/2 |  % score 88: a half bar
  f,8 f, f, f, f,4 f,4 |
  f,8. f,16 r8 f,8 \time 1/2 f,4 \time 2/2 |  % score 92: a half bar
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
% Trumpet 2 A, in 6/8 under the winds: the winds' lower line without the first
% note of each group, the rest beamed in (r8[ d d]); the phrase ends tie over.
spencer-tpt-two-six-A-five = {
  \repeat volta 3 { r8[ d' d'] r[ d' d'] | r8[ d' es'16 d'] r4. | }
  r8[ f' g'] r[ g' bes'] | \set Staff.timeSignatureFraction = 3/8 r8[ g' bes'] |
}
% Winds (score and MIDI), on one staff with trumpet 2: the repeat's passes stacked
% as chords, bars 13-16 as chords too, without the lower octave's d, es, c
% (trumpet 2 has the lower line's 2nd and 3rd notes)
spencer-winds-tail-chords = {
  r8[ <f' d''> <g' c''>] r[ <g' c''> bes'] |
  \set Staff.timeSignatureFraction = 3/8 r8[ <g' es''> <bes' e''>] |
}
spencer-winds-A-tied-print = {
  \repeat volta 3 {
    r8[ <f' d''> q] r[ <a' d''> <bes' d''>] |
    r8[ <bes' d''> <g' es''>16 <f' d''>] r4. |
  }
  \spencer-winds-tail-chords
}
% tuba B on the page: printed with the trombone (85-88, 93-96); it plays throughout
spencer-tuba-B-print = {
  R1 | r2 \time 1/2 r4 \time 2/2 |
  d,4 r8 ees,8 d,4 cis,4 |
  d,8. ees,16 r8 g,8 \time 1/2 ees,4 \time 2/2 |  % score 88: a half bar
  R1 | r2 \time 1/2 r4 \time 2/2 |
  d,4 r8 ees,8 d,4 cis,4 |
  d,8. ees,16 r8 f,8 c,8 d,16 c, c,8 d,16 c,16 |  % score 96: c4 d8 c c4 d8 c, as A bar 4
}
% winds and trumpet 2 written as one voice (printed score): trumpet 2's notes
% join the winds' chords; in bars 13-15 they double winds notes already there
spencer-winds-tpt-print = {
  \repeat volta 3 {
    r8[ <d' f' d''> q] r[ <d' a' d''> <d' bes' d''>] |
    r8[ <d' bes' d''> <es' g' es''>16 <d' f' d''>] r4. |
  }
  \spencer-winds-tail-chords
}
tptSix = #(define-music-function (m) (ly:music?)
  #{ \set Staff.timeSignatureFraction = 6/8 \scaleDurations 8/3 $m \unset Staff.timeSignatureFraction #})  % unset: the score's meter (2/2, 1/2) shows again
sixBarsOneA = { s1*30 \repeat unfold 3 { \repeat unfold 7 { s1 \once \override Staff.BarLine.stencil = ##f \once \override Staff.BarLine.allow-span-bar = ##f s1 } s1 } }
sixBarsTptOneA = { s1*45 \repeat unfold 2 { \repeat unfold 7 { s1 \once \override Staff.BarLine.stencil = ##f \once \override Staff.BarLine.allow-span-bar = ##f s1 } s1 } }
sixBars = { \sixBarsOneA \sixBarsOneA s1*14 s2 \sixBarsOneA \sixBarsOneA s1*14 s2 s1*16 \sixBarsOneA }
sixBarsTpt = { \sixBarsTptOneA \sixBarsTptOneA s1*14 s2 \sixBarsTptOneA \sixBarsTptOneA s1*14 s2 s1*16 \sixBarsTptOneA }
tacetA = { \repeat volta 3 { R1*2 } R1 R2 }  % an A, folded: 3x bars 1-4, then 13-15
tacetB = { \repeat unfold 3 { R1 R2 \time 1/2 R4 \time 2/2 } R1*2 }  % B (81-96), with its half bars 84, 88, 92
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
spencer-form = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff \tempo 2 = 100
  \spencer-form-A \spencer-form-A \spencer-form-B \spencer-form-A \spencer-form-A \spencer-form-B \spencer-form-C \spencer-form-A
}

% FORM (the MIDI and audit scores): A A B A A B C A, each A its five passes
through-winds = { \cut { \tacetA \tacetA } \repeat unfold 3 { \tptSix \spencer-winds-A-tied-print } }
B-winds = { \cut \spencer-tpt-two-B }
C-winds = { \cut \tacetC }
form-winds = { \through-winds \through-winds \B-winds \through-winds \through-winds \B-winds \C-winds \through-winds }
through-tptTwo = { \cut { \tacetA \tacetA \tacetA } \repeat unfold 2 { \tptSix \spencer-tpt-two-six-A-five } }
B-tptTwo = { \cut \spencer-tpt-one-B }
C-tptTwo = { \cut \spencer-tpt-two-C }
form-tptTwo = { \through-tptTwo \through-tptTwo \B-tptTwo \through-tptTwo \through-tptTwo \B-tptTwo \C-tptTwo \through-tptTwo }
through-tptOne = { \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tpt-one-A } }
B-tptOne = { \cut \spencer-tpt-one-B }
C-tptOne = { \cut \spencer-tpt-one-C }
form-tptOne = { \through-tptOne \through-tptOne \B-tptOne \through-tptOne \through-tptOne \B-tptOne \C-tptOne \through-tptOne }
through-tbn = { \cut { \tacetA \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A \spencer-tbn-A-five } }
B-tbn = { \cut \spencer-tbn-B }
C-tbn = { \cut \spencer-tbn-C }
form-tbn = { \through-tbn \through-tbn \B-tbn \through-tbn \through-tbn \B-tbn \C-tbn \through-tbn }
through-tuba = { \cut { \tacetA \tacetA \tacetA \tacetA \spencer-tuba-A } }
B-tuba = { \cut \spencer-tuba-B }
C-tuba = { \cut \spencer-tuba-C }
form-tuba = { \through-tuba \through-tuba \B-tuba \through-tuba \through-tuba \B-tuba \C-tuba \through-tuba }
through-cym = { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-cym-A } }
B-cym = { \cut \spencerDrums \spencer-cym-B }
C-cym = { \cut \spencerDrums \spencer-cym-C }
form-cym = { \through-cym \through-cym \B-cym \through-cym \through-cym \B-cym \C-cym \through-cym }
through-snare = { \cut \spencerDrums { \spencer-snare-A \spencer-snare-A \spencer-snare-A \tacetA \spencer-snare-A } }
B-snare = { \cut \spencerDrums \spencer-snare-B }
C-snare = { \cut \spencerDrums \spencer-snare-C }
form-snare = { \through-snare \through-snare \B-snare \through-snare \through-snare \B-snare \C-snare \through-snare }
through-kick = { \cut \spencerDrums { \tacetA \tacetA \tacetA \tacetA \spencer-kick-A } }
B-kick = { \cut \spencerDrums \spencer-kick-B }
C-kick = { \cut \spencerDrums \spencer-kick-C }
form-kick = { \through-kick \through-kick \B-kick \through-kick \through-kick \B-kick \C-kick \through-kick }

spencerScore = <<
  \new StaffGroup <<
    \new Staff = "Winds" \with { instrumentName = "Winds" shortInstrumentName = "Winds" midiInstrument = "clarinet" }
      << \sixBars { \clef treble \key d \minor \form-winds } >>
    \new Staff = "Trumpet 2" \with { instrumentName = "Trumpet 2" shortInstrumentName = "Tpt 2" midiInstrument = "trumpet" }
      << \sixBarsTpt { \clef treble \key d \minor \form-tptTwo } >>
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
    \new DrumStaff = "Kick" \with { instrumentName = "Kick / Tom" shortInstrumentName = "B.D." }
      { \form-kick }
  >>
>>

% ---- the printed score -------------------------------------------------------
% A1-A5 share their music, so the page prints them once, with a cue box for who
% plays each time (the trombone shows its A2-A4 line; the A5 figure is for the
% parts), then B. (The MIDI score
% below plays the passes written out, each with its own players.)
% Cue box and repeat count after muertos/Style.ily's cueBox and numRepeats.
cue-pad = #0.5
cue-offset = #-8
numRepeats = #(define-scheme-function (arg) (markup?)
  #{ \textEndMark \markup { #arg } #})
cueBox = #(define-scheme-function (arg) (markup?)
  #{ \tweak direction #DOWN \tweak Y-offset #cue-offset
     \textEndMark \markup \fill-line { \box \pad-markup #cue-pad \column { \small #arg } } #})
sixBarsPrint = { \repeat unfold 3 { s1 \once \override Staff.BarLine.stencil = ##f
                                      \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
% The rehearsal box sits in the indent, as part of the top staff's name.
% Section letters as watermarks: big grey letters drawn under the staff
% lines and notes, at the upper left of the section in the margin, taking no space. It must
% not reach above its own first staff: an earlier system would be covered.
sectionWatermark = #(define-music-function (letter) (string?)
  #{ \once \override Score.RehearsalMark.layer = #-5
     \once \override Score.RehearsalMark.outside-staff-priority = ##f
     \once \override Score.RehearsalMark.break-align-symbols = #'(left-edge)
     \once \override Score.RehearsalMark.self-alignment-X = #LEFT
     \mark \markup \with-dimensions #'(0 . 0) #'(0 . 0)
       \translate #'(-16 . -30)
       \with-color #(x11-color 'grey85)
       \fontsize #18 \bold #letter #})
% Box and staff names share one vocabulary: snare (S.D.), trombone (Tbn),
% winds (Ww), trumpet 1/2 (Tpt 1/2), tuba (Tba).
% one row of the cue box: the pass number in a fixed-width column, then its
% lines (close together); rows are set apart by \vspace
#(define-markup-command (cueRow layout props num desc) (markup? markup?)
  (interpret-markup layout props
    #{ \markup \line { \pad-to-box #'(0 . 4) #'(0 . 0) \bold #num #desc } #}))
spacingSecondLine = #1.9  % tuned by eye against the first line
cueBoxY = #-18.5  % the middle of A's second system, in staff spaces below its top staff
spencer-form-print-A = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff  % the tempo is on the snare system above
  s1*4 \numRepeats "3×" \break
  % the short line spaced out to about the width of the first line's bars
  \newSpacingSection \override Score.SpacingSpanner.spacing-increment = #spacingSecondLine
  s1*3 \bar "||"  % sections repeat as a rule: the cue box gives the passes
  % the cue box sits to the right of the short last line, centred on it
  % vertically; pass numbers and descriptions in two columns
  \tweak self-alignment-X #LEFT \tweak X-offset #3
  \tweak outside-staff-priority ##f \tweak Y-offset #cueBoxY
  \textEndMark \markup \general-align #Y #CENTER \box \pad-markup #1.5 \small
    \override #'(baseline-skip . 2.3) \column {
      \cueRow "1st" \column { "snare starts" } \vspace #0.7
      \cueRow "2nd" \column { "trombone joins" } \vspace #0.7
      \cueRow "3rd" \column { "winds join" } \vspace #0.7
      \cueRow "4th" \column { "trumpet 2 joins" "snare drops out" } \vspace #0.7
      \cueRow "5th" \column { "all" } }
}
spencer-form-print-B = {
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \autoLineBreaksOff
  \sectionWatermark "B"
  % B: high and low trade 4-bar blocks, one system each, the first three ending in a half bar (84, 88, 92); 96 is a full bar on A bar 4's tuba figure
  s1*3 s2 \break s1*3 s2 \break s1*3 s2 \break s1*4
}
% Printed order: trumpet 1, winds + trumpet 2, trombone, tuba. Trumpet 1 is
% spencer-tpt-one-*, trumpet 2 (on the winds staff) spencer-tpt-two-*.
% In A, trumpet 1's half-way bar lines stop at its staff: they would cross
% the 6/8 staff below; the full 6/8 bar lines cross.
% A and B print as two scores, so A's short second line can be ragged.
midBarsTop = { \repeat unfold 3 { s1 \once \override Staff.BarLine.allow-span-bar = ##f s1 } }
spencerPrintA = \new StaffGroup <<
  % drums are not printed (the cue box names them; the MIDI plays them)
  \new Staff = "Trumpet 1" \with { instrumentName = "Trumpet 1" }
    << \spencer-form-print-A \midBarsTop { \clef treble \key d \minor \cut \spencer-tpt-one-A } >>
  % winds and trumpet 2 on one staff, one voice
  \new Staff = "Winds" \with { instrumentName = \markup \center-column { "Winds" "Trumpet 2" } }
    << \sixBarsPrint { \clef treble \key d \minor \tptSix \spencer-winds-tpt-print } >>
  \new Staff = "Trombone" \with { instrumentName = "Trombone" }
    { \clef bass \key d \minor \cut \spencer-tbn-A }
  \new Staff = "Tuba" \with { instrumentName = "Tuba" }
    { \clef bass \key d \minor \cut \spencer-tuba-A }
>>
% B: trumpets and winds on one staff (their two lines combined), over trombone and tuba
spencerPrintB = \new StaffGroup <<
  \new Staff = "High" \with { instrumentName = \markup \center-column { "Tpt" "Ww" }
                              shortInstrumentName = \markup \center-column { "Tpt" "Ww" } }
    << \spencer-form-print-B { \clef treble \key d \minor \cut \partCombine \spencer-tpt-one-B \spencer-tpt-two-B \bar "|." } >>
  \new Staff = "Trombone" \with { instrumentName = "Tbn" shortInstrumentName = "Tbn" }
    { \clef bass \key d \minor \cut \spencer-tbn-B }
  \new Staff = "Tuba" \with { instrumentName = "Tba" shortInstrumentName = "Tba" }
    { \clef bass \key d \minor \cut \spencer-tuba-B-print \bar "|." }
>>

spencerPrintLayout = \layout { indent = 12\mm short-indent = 12\mm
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
      \override NoteHead.whiteout = #3 \override NoteHead.whiteout-style = #'outline \override NoteHead.layer = #-1
      \override Accidental.whiteout = #3 \override Accidental.whiteout-style = #'outline \override Accidental.layer = #-1
      \override Rest.whiteout = #3 \override Rest.whiteout-style = #'outline \override Rest.layer = #-1
      \override MultiMeasureRest.whiteout = #3 \override MultiMeasureRest.whiteout-style = #'outline \override MultiMeasureRest.layer = #-1
      \override Dots.whiteout = #3 \override Dots.whiteout-style = #'outline \override Dots.layer = #-1
      \override Stem.whiteout = #3 \override Stem.whiteout-style = #'outline \override Stem.layer = #-1
      \override Beam.whiteout = #3 \override Beam.whiteout-style = #'outline \override Beam.layer = #-1
      \override Flag.whiteout = #3 \override Flag.whiteout-style = #'outline \override Flag.layer = #-1
      \override Tie.whiteout = #3 \override Tie.whiteout-style = #'outline \override Tie.layer = #-1
      \override Slur.whiteout = #3 \override Slur.whiteout-style = #'outline \override Slur.layer = #-1 }
    \context { \Score endRepeatBarType = #":|." }  % no flared bracket (Global.ly sets :|])
    % doubled notes and rests are split at the bar lines and tied
    \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
      \remove Rest_engraver \consists Completion_rest_engraver }
    % French score: a staff that rests for a whole system is left out of it
    \context { \Staff \RemoveAllEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 10) (minimum-distance . 9) (padding . 1.5)) }
}
% one page: tighter spacing between systems and between the A and B scores
\paper {
  system-system-spacing = #'((basic-distance . 11) (minimum-distance . 8) (padding . 2) (stretchability . 4))
  score-system-spacing = #'((basic-distance . 12) (minimum-distance . 10) (padding . 3) (stretchability . 4))
  markup-system-spacing.padding = #1
  % Global.ly's page headers without its "2026" watermark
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
% the snare's loop, on its own line above A: it plays passes 1-3, not the 4th
spencerPrintSnare = \new DrumStaff \with { instrumentName = "Snare"
    drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
  { \sectionWatermark "A" \tempo 2 = 100
    \cut \spencerDrums {
      \repeat volta 4 {
        e,16 e, r8 e,4 r4 e,4 |
        r8. e,16 r8 e,8
        % the ultimatum bar: passes 1-3, not the 4th
        \set Score.repeatCommands = #`((volta ,#{ \markup \normal-text \bold "1–3 not 4" #}))
        e,8 e,16 e, e,8 e,16 e,16 |
        \set Score.repeatCommands = #'((volta #f))
      }
    }
    \numRepeats "4×"
  }
\score { \spencerPrintSnare \layout { \spencerPrintLayout ragged-last = ##f ragged-right = ##f } }  % justified
\score { \spencerPrintA \layout { \spencerPrintLayout indent = 20\mm ragged-last = ##t short-indent = 0 } }
\score { \spencerPrintB \layout { \spencerPrintLayout } }  % short names on every system
% C on the page: Spencer's closing long notes as four held chords on one grand
% staff, each written once in a 4x repeat, tied over (trumpets above, trombone
% and tuba below); no names
spencerPrintC = \new PianoStaff
<<
  \new Staff { \clef treble \key d \minor \time 2/2 \sectionWatermark "C"
    \repeat volta 4 { <cis' es''>1\laissezVibrer } \numRepeats "4×"
    \repeat volta 4 { <d' d''>1\laissezVibrer } \numRepeats "4×"
    \repeat volta 4 { <cis' es''>1\laissezVibrer } \numRepeats "4×"
    \repeat volta 4 { <es' c''>1\laissezVibrer } \numRepeats "4×" \bar "|." }
  \new Staff { \clef bass \key d \minor \time 2/2
    \repeat volta 4 { <es, bes>1\laissezVibrer }
    \repeat volta 4 { <d, a>1\laissezVibrer }
    \repeat volta 4 { <es, bes>1\laissezVibrer }
    \repeat volta 4 { <f, g>1\laissezVibrer } \bar "|." }
>>
\score { \spencerPrintC \layout { \spencerPrintLayout indent = 0 } }  % each chord held: once, in a 4x repeat

\score { \unfoldRepeats \spencerScore \midi { } }

% ---- the long score: the whole form written out, every part, drums below -----
% (Propreantepenultimatum_Spencer-full.pdf)
\book {
  \bookOutputSuffix "full"
  \header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "full score: A A B A A B C A" composer = "raw potato" }
  \score {
    \unfoldRepeats \spencerScore
    \layout { indent = 20\mm short-indent = 10\mm
      \context { \Score \undo \omit BarNumber
        barNumberVisibility = #all-bar-numbers-visible
        \override BarNumber.break-visibility = ##(#f #f #t) }
      \context { \Voice \remove Note_heads_engraver \consists Completion_heads_engraver
        \remove Rest_engraver \consists Completion_rest_engraver }
      \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
      \context { \DrumStaff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
    }
  }
}
