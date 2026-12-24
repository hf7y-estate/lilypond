\version "2.24.0"
\language "english"

\header {
  title = "propreantepenultimatum"
  subtitle = \markup \concat { "Parts in E" \hspace #0.1 \raise #0.5 \small \flat }
  composer = "raw potato"
  tagline = ##f
}

#(set-default-paper-size "letter")

global = {
  \time 4/4 \key d \minor \tempo 4 = 100 s1 |  % 1
  s1 |  % 2
  s1 |  % 3
  s1 |  % 4
  s1 |  % 5
  s1 |  % 6
  s1 |  % 7
  s1 |  % 8
  s1 |  % 9
  s1 |  % 10
  s1 |  % 11
  s1 |  % 12
  s1 |  % 13
  s1 |  % 14
  s1 |  % 15
  s1 |  % 16
  s1 |  % 17
  s1 |  % 18
  s1 |  % 19
  s1 |  % 20
  s1 |  % 21
  s1 |  % 22
  s1 |  % 23
  s1 |  % 24
  \bar "|."
}

% High: Logic tracks 1 "Trumpet 1", 2 "Trumpet 2"
highPart = {
  \clef treble
  \tuplet 3/2 { d'4 d'4 d'4 } \tuplet 3/2 { ef'4 d'4 d'4 } |  % 1
  c'8. d'16~ d'8 ef'16 d'16 r2 |  % 2
  \tuplet 3/2 { <d' f'>4 <d' f'>4 <d' f'>4 } \tuplet 3/2 { <ef' bf'>4 <d' a'>4 <d' bf'>4 } |  % 3
  <c' c''>8. <d' bf'>16~ <d' bf'>8 <ef' g'>16 <d' f'>16 r2 |  % 4
  \tuplet 3/2 { <d' d''>4 <d' d''>4 <d' d''>4 } \tuplet 3/2 { <ef' ef''>4 <d' d''>4 <d' d''>4 } |  % 5
  <c' c''>8. <d' d''>16~ <d' d''>8 <ef' ef''>16 <d' d''>16 r2 |  % 6
  \tuplet 3/2 { <d' ef''>4 <f' d''>4 <g' c''>4 } \tuplet 3/2 { <ef' d''>4 <g' c''>4 bf'4 } |  % 7
  \tuplet 3/2 { <a' c''>4 <g' ef''>4 <bf' e''>4 } <b' f''>2 |  % 8
  f''16 ef''8. f''16 ef''8. d''8 df''8 d''8 df''8 |  % 9
  c''8 bf'8 a'8 af'8 \tuplet 3/2 { g'8 f'8 ef'8 } d'4 |  % 10
  d'1~ |  % 11
  d'2. gf'4 |  % 12
  d'16 ef'8. f'16 gf'8. g'8 af'8 a'8 bf'8 |  % 13
  c''8 df''8 d''8 ef''8 <d'' f''>8 <d'' f''>8 <d'' f''>8 <d'' f''>8 |  % 14
  <gf' ef''>1~ |  % 15
  <gf' ef''>2 <g' d''>2 |  % 16
  <df' ef''>1~ |  % 17
  <df' ef''>1 |  % 18
  <d' d''>1~ |  % 19
  <d' d''>1 |  % 20
  <df' ef''>1~ |  % 21
  <df' ef''>1 |  % 22
  <ef' c''>1~ |  % 23
  <ef' c''>1 |  % 24
}

% Mid: Logic tracks 3 "Trombone"
midPart = {
  \clef bass
  d4 r4 ef4 r4 |  % 1
  f4 r8. gf16 r2 |  % 2
  d4 r4 ef4 r4 |  % 3
  f4 r8. af16 r2 |  % 4
  d4 r4 ef4 r4 |  % 5
  f4 r8. gf16 r2 |  % 6
  d2 g2 |  % 7
  bf1 |  % 8
  a2 af2 |  % 9
  g2 f4 d4 |  % 10
  d8. d16 r8 d8 ef4 ef8 ef8 |  % 11
  f8. g16~ g8 af8 b4 c'4 |  % 12
  d2 f2 |  % 13
  g2 af4 a4 |  % 14
  \tuplet 3/2 { c'4 c'4 c'4 } \tuplet 3/2 { bf4 a4 g4 } |  % 15
  f8. ef16~ ef8 f8 d2 |  % 16
  bf1~ |  % 17
  bf1 |  % 18
  a1~ |  % 19
  a1 |  % 20
  bf1~ |  % 21
  bf1 |  % 22
  g1~ |  % 23
  g1 |  % 24
}

% Bass: Logic tracks 4 "Tuba"
bassPart = {
  \clef bass
  d,16 d,16 r8 r4 d,16 d,16 r8 r8. d,16 |  % 1
  d,4 r8. c,16 r2 |  % 2
  d,16 d,16 r8 r4 d,16 d,16 r8 r8. d,16 |  % 3
  d,4 r8. ef,16 r2 |  % 4
  d,16 d,16 r8 r4 d,16 d,16 r8 r8. d,16 |  % 5
  d,4 r8. c,16 r2 |  % 6
  d,16 d,16 r8 r8. ef,16 ef,4 r8. e,16 |  % 7
  e,4 r4 f,2 |  % 8
  d,4 r8 ef,8 d,4 df,4 |  % 9
  d,8. ef,16 r8 f,8 ef,4 d,4 |  % 10
  d,4 r8 ef,8 d,4 df,4 |  % 11
  d,8. ef,16 r8 g,8 ef,4 d,4 |  % 12
  d,4 r8 ef,8 d,4 df,4 |  % 13
  d,8. ef,16 r8 f,8 ef,4 d,4 |  % 14
  d,4 r8 ef,8 d,4 df,4 |  % 15
  d,8. ef,16 r8 f,8 r16 g,16 r8 a,4 |  % 16
  ef,1~ |  % 17
  ef,1 |  % 18
  d,1~ |  % 19
  d,1 |  % 20
  ef,1~ |  % 21
  ef,1 |  % 22
  f,1~ |  % 23
  f,1 |  % 24
}

\score {
  <<
  \new StaffGroup <<
    \new Staff \with {
      instrumentName = \markup \concat { "High in E" \hspace #0.2 \raise #0.6 \small \flat }
      shortInstrumentName = "High"
    } \transpose ef c' << \global \highPart >>
    \new Staff \with {
      instrumentName = \markup \concat { "Mid in E" \hspace #0.2 \raise #0.6 \small \flat }
      shortInstrumentName = "Mid"
    } \transpose ef c' << \global \midPart >>
    \new Staff \with {
      instrumentName = \markup \concat { "Bass in E" \hspace #0.2 \raise #0.6 \small \flat }
      shortInstrumentName = "Bass"
    } \transpose ef c' << \global \bassPart >>
  >>
  >>
  \layout {
    \context { \Score
      \override RehearsalMark.self-alignment-X = #LEFT
      \override RehearsalMark.break-align-symbols = #'(staff-bar key-signature clef time-signature)
    }
  }
}
