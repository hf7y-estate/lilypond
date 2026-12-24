\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Tbn.ly: the trombone part.
\include "Propreantepenultimatum_Spencer_Parts.ily"
\include "Propreantepenultimatum_Spencer_Winds.ily"  % the cue scores

% trombone A: passes 2-5; its first three passes one line, its last (a5) another
#(define tbn-passes (a-passes 'tbn))
#(define tbn-early (filter (lambda (n) (< n spencer-a-count)) tbn-passes))
tbnA = {
  \time 2/2 \bpm \tempo 2 = 100 \markA
  \counted \repeat volta #(length tbn-passes) {
    \passBracket #(times-label tbn-passes tbn-early) \dbl $(a-body spencer-tbn-A)
    \passBracket #(times-label tbn-passes (list spencer-a-count)) \dbl $(a-body spencer-tbn-A-five)
    \dbl $(a-tail spencer-tbn-A) }
}
\book { \paper { \partPaper } \header { instrument = "Trombone" }
  \score { \new Staff { \clef bass \tbnA \bar "||" } \layout { \partLayoutTied } }
  \cueTptOneB
  \score { \new Staff { \clef bass \time 2/2 \mark \markup \box \bold "B2"
      \dbl $(make-sequential-music (cdddr (source-bars spencer-tbn-B-played))) \bar "||" }
    \layout { \partLayoutTied } }
  \score { \new Staff { \clef bass \time 2/2 \markC \cFold #(list spencer-tbn-C) \bar "|." }
    \layout { \partLayoutTied } }
}
