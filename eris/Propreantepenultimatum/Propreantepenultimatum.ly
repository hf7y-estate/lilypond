\version "2.24.0"
% Concert pitch. From Spencer Hitchcock's propreantepenultimatum-C.ly (Eris Composition Collab, Dec 8 2026).
% Spencer writes flats in English (ef, bf). The Eris books read Dutch (es, bes),
% so this file switches to English and back.
\language "english"

propre-high = {
  \clef treble
  \key d \minor \time 4/4 \tempo 4 = 100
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
  \bar "|."
}

propre-mid = {
  \clef bass
  \key d \minor \time 4/4 \tempo 4 = 100
  d4 r4 \grace { d16 } ef4 r4 |  % 1
  \grace { ef16 } f16 f16 r8 r4 \grace { gf16 } gf4 r4 |  % 2
  d4 r4 \grace { d16 } ef4 r4 |  % 3
  \grace { ef16 } f16 f16 r8 r4 \grace { af16 } af4 r4 |  % 4
  d4 r4 \grace { d16 } ef4 r4 |  % 5
  \grace { ef16 } f16 f16 r8 r4 \grace { gf16 } gf4 r4 |  % 6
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
  \bar "|."
}

propre-bass = {
  \clef bass
  \key d \minor \time 4/4 \tempo 4 = 100
  d,4 r4 \grace { d,16 } d,4 r4 |  % 1
  \grace { d,16 } d,16 d,16 r8 r4 \grace { d,16 } d,4 r4 |  % 2
  d,4 r4 \grace { d,16 } d,4 r4 |  % 3
  \grace { d,16 } d,16 d,16 r8 r4 \grace { d,16 } d,4 r4 |  % 4
  d,4 r4 \grace { d,16 } d,4 r4 |  % 5
  \grace { d,16 } d,16 d,16 r8 r4 \grace { d,16 } d,4 r4 |  % 6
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
  \bar "|."
}

\language "nederlands"
