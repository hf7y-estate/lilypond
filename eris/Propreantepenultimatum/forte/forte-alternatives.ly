\version "2.24.0"
% Forte alternatives for the marked short score (deep2-forte.pdf), concert pitch.
% The piece's two families: F1 3-7 (025) and F2 3-1..3-5 (012 013 014 015 016),
% the A-B-flat cells. Each entry: the sounding notes as written, then one pitch changed (red).
\header { title = "Propreantepenultimatum: Forte alternatives" subtitle = "one pitch change each, concert pitch · numbers as in the marked short score" tagline = ##f }
#(set-global-staff-size 16)
\paper { #(set-paper-size "letter") markup-system-spacing.padding = #2 score-markup-spacing.padding = #3 }
\layout { indent = 0 ragged-right = ##t
  \context { \Staff \remove Time_signature_engraver }
  \context { \Score \remove Bar_number_engraver \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/32) }
  \context { \Voice \textLengthOn } }
chg = \tweak color #red \etc
pair = #(define-music-function (hi lo hi2 lo2 was now) (ly:music? ly:music? ly:music? ly:music? string? string?)
  #{ \new PianoStaff <<
       \new Staff { \cadenzaOn $hi ^\markup \center-column { "as written" \bold #was } \bar "|" s1 $hi2 ^\markup \center-column { "alternative" \bold \with-color #red #now } \bar "||" }
       \new Staff { \clef bass \cadenzaOn $lo s1 $lo2 } >> #})
entry = #(define-scheme-function (n text) (string? string?)
  #{ \markup \line { \with-color #red \bold \circle #n \hspace #1 \wordwrap-string #text } #})

\markup \entry "1" "Bars 45 and 60, beat 3 (the trombone's tail bar 15, printed at 30): trombone G3 against the winds' A4 and B4. Trombone G3 → G♯3."
\score { \pair <a' b'>1 g1 <a' b'>1 \chg gis1 "3-6 {G A B}" "3-2 {G♯ A B}" }

\markup \entry "2" "Bars 37, 41 and 52 (and 56, 71): the winds' and trumpet 2's time-2 and time-3 line, G D C. D → C♯."
\score { \new Staff { \time 3/8 r8^\markup "as written: 3-9 {C D G}" g' d'16 c' \bar "||" r8^\markup \with-color #red "alternative: 3-5 {C C♯ G}" g' \chg cis'16 c' \bar "||" } }

\markup \entry "3" "Bar 74 (A5 tail): trumpet 1's B♭4 (written A♯) against the winds' E and G. Trumpet 1 B♭4 → A4. Beat 3's {E F♯ B♭} 3-8 becomes {E F♯ A} 3-7 too."
\score { \pair <e' g' ais' e''>1 e1 <e' g' \chg a' e''>1 e1 "3-10 {E G B♭}" "3-7 {E G A}" }

\markup \entry "4" "Bar 82, beat 4: trombone E♭3 over the tuba's C2 and the trumpets' and winds' A. Trombone E♭3 → D3."
\score { \pair <a a'>1 <c, ees>1 <a a'>1 <c, \chg d>1 "3-10 {C E♭ A}" "3-7 {C D A}" }

\markup \entry "5" "Bar 85, beat 1: tuba A1 under the trombone's D3 and the trumpets' and winds' G. Tuba A1 → A♭1."
\score { \pair <g' g''>1 <a,, d>1 <g' g''>1 <\chg aes,, d>1 "3-9 {D G A}" "3-5 {D G A♭}" }

\markup \entry "6" "Bar 87, beats 3-4: trombone G3 under trumpet 1's B♭4 and the winds' C♯4. Trombone G3 → A♭3."
\score { \pair <cis' bes' bes''>1 g1 <cis' bes' bes''>1 \chg aes1 "3-10 {D♭ G B♭}" "3-7 {D♭ A♭ B♭}" }

\markup \column { \vspace #1 \small \wordwrap-string "Families (the sweep of 2026-12-26): F1 3-7 (025), the spine of C and of A's winds; F2 3-1 to 3-5 (012-016), the A-B♭ cells of every A loop. Together they cover 74% of the piece's three-or-more-note sonorities. Left out: places a single pitch change does not fix (bars 84, 88, 90 and B's stepwise lines), and Spencer's own B triads (3-9, 3-10), which a third family would cover." }
