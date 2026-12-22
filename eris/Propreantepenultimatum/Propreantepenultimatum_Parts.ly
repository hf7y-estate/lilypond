\version "2.24.0"
\include "../Global.ly"
\include "Propreantepenultimatum.ly"

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "for Eris" composer = "raw potato" }

\book { \bookOutputSuffix "Bb-high"  \header { instrument = "B♭ Trumpet / Clarinet" }
  \score { \new Staff << \propre-marks \transpose bes c' \propre-high >> } }
\book { \bookOutputSuffix "C-mid"    \header { instrument = "Trombone / Baritone" }
  \score { \new Staff << \propre-marks \propre-mid >> } }
\book { \bookOutputSuffix "C-bass"   \header { instrument = "Tuba" }
  \score { << \new Staff << \propre-marks \propre-bass >>
    \new Lyrics \with { \override LyricText.font-series = #'bold } \propre-count
    \new Lyrics \propre-words >> } }
