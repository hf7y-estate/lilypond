\version "2.24.0"
\include "../Global.ly"
% Sketch, issue #40: section C (bars 17-24) with feathered trombone glissandi.
% Concert pitch except the B-flat trumpet. Trumpet, baritone and tuba are bars
% 17-24 of Propreantepenultimatum.ly as they stand; only the trombones are new.
%
% Each two-bar unit is one downward glide, handed from player to player at a
% matched pitch:
%   Tbn 1, 4th partial: the held note -> F3 (6th position), beats 1-3, fades on beat 4
%   Tbn 2, 3rd partial: enters F3 (1st position) on beat 4, -> C3 (6th), beats 5-7, fades on beat 8
%   Tbn 3, F attachment, 3rd partial on the F side: enters C3 (trigger 1st) on beat 8,
%          -> Bb2 (trigger 3rd) on the next downbeat, after bars 20 and 22 only, where Bb2
%          fits the next bar; after 21-22 the three together glide Bb3 -> Bb2.
% No 7th position anywhere: positions above the notes, T = trigger (F side).
\language "english"

pos = #(define-event-function (s) (markup?) #{ ^\markup \teeny #s #})
niente = \once \override Hairpin.circled-tip = ##t

global = {
  \key d \minor \time 4/4 \tempo 4 = 100
  \set Score.currentBarNumber = #17
  \set Score.barNumberVisibility = #all-bar-numbers-visible
  \override Score.BarNumber.break-visibility = ##(#f #t #t)
  \set Score.rehearsalMarkFormatter = #format-mark-padded-box-letters
  \mark #3
  \override Glissando.thickness = #2
  s1*4 \break s1*4 \bar "|."
}

trumpet = {
  <df' ef''>1~ | <df' ef''>1 | <d' d''>1~ | <d' d''>1 |
  <df' ef''>1~ | <df' ef''>1 | <ef' c''>1~ | <ef' c''>1 |
}

baritone = {
  \clef bass
  bf1~ | bf1 | a1~ | a1 | bf1~ | bf1 | g1~ | g1 |
}

tbnI = {
  \clef bass
  bf2.\mf\pos "1" \glissando \niente f4\pos "6" \> | r1\! |
  a2.\mf\pos "2" \glissando \niente f4\pos "6" \> | r1\! |
  bf2.\mf\pos "1" \glissando \niente f4\pos "6" \> | r1\! |
  g2.\mf\pos "4" \glissando \niente f4\pos "6" \> | r1\! |
}

tbnII = {
  \clef bass
  r2. \niente f4\pos "1" \< | f2.\mf \glissando \niente c4\pos "6" \> |
  r2.\! \niente f4\pos "1" \< | f2.\mf \glissando \niente c4\pos "6" \> |
  r2.\! \niente f4\pos "1" \< | f2.\mf \glissando \niente c4\pos "6" \> |
  r2.\! \niente f4\pos "1" \< | f2.\mf \glissando
  << c4\pos "6" { \niente s8\> s16. s32\! } >> |
}

tbnIII = {
  \clef bass
  R1 | R1 | R1 |
  r2. \niente c4\pos "T1" \< ~ | c4\mf \glissando \niente bf,4\pos "T3" \> r2\! |
  r2. \niente c4\pos "T1" \< ~ | c4\mf \glissando \niente bf,4\pos "T3" \> r2\! |
  R1 |
}

tuba = {
  \clef bass
  ef,1~ | ef,1 | d,1~ | d,1 | ef,1~ | ef,1 | f,1~ | f,1 |
}

\header {
  title = \markup \fontsize #-3 "Propreantepenultimatum"
  subtitle = "section C, trombone glissandi — sketch"
  composer = "raw potato"
}

\markup \small \column {
  \line { "Concert pitch except the B♭ trumpet." }
  \line { "Trombones: breath (untongued) entrances from nothing; keep the air moving through each glide;" }
  \line { "arrive in 6th position on beat 4 (Tbn 1) or beat 8 (Tbn 2), at the pitch the next player is entering on." }
  \line { "Tbn 3 needs an F attachment (or plays bass trombone); without one it is tacet." }
}

\score {
  <<
    \new Staff \with { instrumentName = "B♭ Tpt" shortInstrumentName = "Tpt" }
      << \global \transpose bf c' \trumpet >>
    \new Staff \with { instrumentName = "Baritone" shortInstrumentName = "Bar" }
      << \global \baritone >>
    \new StaffGroup \with { systemStartDelimiter = #'SystemStartSquare } <<
      \new Staff \with { instrumentName = "Tbn 1" shortInstrumentName = "Tbn 1" }
        << \global \tbnI >>
      \new Staff \with { instrumentName = "Tbn 2" shortInstrumentName = "Tbn 2" }
        << \global \tbnII >>
      \new Staff \with { instrumentName = \markup \center-column { "Tbn 3" \small "(F att.)" }
                         shortInstrumentName = "Tbn 3" }
        << \global \tbnIII >>
    >>
    \new Staff \with { instrumentName = "Tuba" shortInstrumentName = "Tba" }
      << \global \tuba >>
  >>
  \layout { indent = 22\mm short-indent = 12\mm
    \context { \Score \undo \omit BarNumber } }
}

\language "nederlands"
