\version "2.24.0"
\include "../Global.ly"
\include "Propreantepenultimatum.ly"

\header { title = \markup \fontsize #-3 "Propreantepenultimatum" subtitle = "for Eris" composer = "raw potato" }

\book { \bookOutputSuffix "Bb-high-1" \header { instrument = "B♭ Trumpet / Clarinet 1" }
  \score { \new Staff << \propre-marks \transpose bes c' \propre-high-one >> } }
\book { \bookOutputSuffix "Bb-high-2" \header { instrument = "B♭ Trumpet / Clarinet 2" }
  \score { \new Staff << \propre-marks \transpose bes c' \propre-high-two >> } }
\book { \bookOutputSuffix "C-mid-1"   \header { instrument = "Trombone / Baritone 1" }
  \score { \new Staff << \propre-marks \propre-mid-one >> } }
\book { \bookOutputSuffix "C-mid-2"   \header { instrument = "Trombone / Baritone 2" }
  \score { \new Staff << \propre-marks \propre-mid-two >> } }
\book { \bookOutputSuffix "C-bass"   \header { instrument = "Tuba" }
  \score { \new Staff << \propre-marks \propre-bass >> } }
\book { \bookOutputSuffix "Perc"     \header { instrument = "Snare Drum / Bass Drum" }
  \score { <<
    \new DrumStaff \with { instrumentName = "S.D." drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
      << \propre-marks \propre-sn >>
    \new DrumStaff \with { instrumentName = "B.D." drumStyleTable = #percussion-style \override StaffSymbol.line-count = #1 }
      \propre-bd
    \new Lyrics \with { \override LyricText.font-series = #'bold } \propre-count
  >> } }
