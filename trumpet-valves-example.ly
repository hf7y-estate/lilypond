\version "2.24.0"
% trumpet-valves-example.ly: a concert B-flat scale as valve numbers (see trumpet-valves.ily)
\include "trumpet-valves.ily"
\score {
  \new Staff \with { \valveStaff instrumentName = "Tpt (B♭)" }
    \valveRow \transpose bes c' { \time 4/4 bes4 c' d' ees' | f' g' a' bes'~ | bes'1 \bar "|." }
  \layout { indent = 20\mm }
}
