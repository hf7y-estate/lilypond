\version "2.24.0"
% repeat-bars-example.ly: an explicit \bar where a repeat ends (see repeat-bars.ily);
% each case with barsClobberRepeats = ##f (left, the include's default) and ##t (right, stock)
\include "repeat-bars.ily"
\paper { tagline = ##f }

side-by-side =
#(define-scheme-function (title music) (markup? ly:music?)
   #{ \markup \column {
        \vspace #1 \bold #title
        \fill-line {
          \score { #music \layout { indent = 0 line-width = 88\mm ragged-right = ##t
                     \context { \Score barsClobberRepeats = ##f } } }
          \score { #music \layout { indent = 0 line-width = 88\mm ragged-right = ##t
                     \context { \Score barsClobberRepeats = ##t } } } } } #})

\markup \fill-line { \bold "barsClobberRepeats = ##f" \bold "barsClobberRepeats = ##t" }

\side-by-side "\"||\" where a repeat ends: :|."
  { \repeat volta 2 { c'1 d'1 } \bar "||" e'1 }

\side-by-side "\"|.\" where the last repeat ends: :|."
  { c'1 \repeat volta 2 { d'1 e'1 } \bar "|." }

\side-by-side "\"||\" where one repeat ends and the next starts: :..:"
  { \repeat volta 2 { c'1 d'1 } \bar "||" \repeat volta 2 { e'1 f'1 } }

\side-by-side "\\alternative: \"||\" at the end of the first ending: :|."
  { \repeat volta 2 { c'1 } \alternative { { d'1 \bar "||" } { e'1 } } \bar "|." }

\side-by-side "two staves, \"||\" in the top one: :|. on both"
  << \new Staff { \repeat volta 2 { c'1 d'1 } \bar "||" e'1 }
     \new Staff { \repeat volta 2 { c1 d1 } e1 } >>

% any other bar type keeps the repeat sign and warns (expected here, so not printed)
#(ly:expect-warning "repeat-bars.ily")
\side-by-side "\"!\" where a repeat ends: :|. and a warning"
  { \repeat volta 2 { c'1 d'1 } \bar "!" e'1 }

\side-by-side "\\unfoldRepeats: no repeat, the \"||\" stays"
  \unfoldRepeats { \repeat volta 2 { c'1 d'1 } \bar "||" e'1 }
