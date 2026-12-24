\version "2.24.0"
% Propreantepenultimatum_Spencer_Parts-Ww.ly: the winds part.
\include "Propreantepenultimatum_Spencer_Parts.ily"

% ---- Winds: one part for all three players --------------------------------
% A in 6/8 on three staves (Ww 3 top, Ww 1 bottom: the chord's notes), printed
% after the snare's pass and the trombone's, each on its own staff, once: then
% the winds under a repeat for their passes (3x), the staggered entry
% (winds-entries) written out. B and C as chords on one staff, C folded
% into the short score's repeats.
wwStaffA = #(define-music-function (p) (integer?)
  (let ((body (restsNearNotes (windsPlayer p winds-body)))
        (tail (restsNearNotes (windsPlayer p #{ \keepWithTag #'part \windsTail #}))))
    #{ \time 6/8
       \repeat volta #(length (a-passes 'winds)) {
       $(make-sequential-music
          (map (lambda (k)
                 (let ((m (if (memv k (assoc-get p winds-entries)) (ly:music-deep-copy body) #{ R2.*2 #})))
                   (if (= k 2) #{ $m \break #} m)))  ; two systems: times 1-2, then 3 and the tail
               '(1 2 3)))
       $tail } #}))
% staves closer than systems; sections (scores) at least as far apart as systems
% in 2/2, a rest a whole note long fills its bar: print it as a bar rest (R1)
wholeRestsAsBarRests = #(define-music-function (m) (ly:music?)
  (music-map
    (lambda (x)
      (let ((d (ly:music-property x 'duration #f)))
        (if (and (music-is-of-type? x 'rest-event) d (= (ly:duration-log d) 0) (= (ly:duration-dot-count d) 0))
            (make-music 'MultiMeasureRestMusic 'duration d)
            x)))
    m))
% the cue scores: repeat counts at cue size
% named staves: LilyPond's default indent for the names (partLayoutTied has none)
namedLayout = \layout { \partLayoutTied indent = 15\mm }
cueLayout = \layout { \namedLayout ragged-right = ##f
  \context { \Score \override TextMark.font-size = #-3 } }
\book { \paper { \partPaper
    system-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1))
    score-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 4) (stretchability . 1))
    top-margin = 8\mm bottom-margin = 8\mm }
  \header { instrument = "Winds" }
  % A1 and A2 at cue size; a whole rest there (r1) is a bar rest (R1)
  % A: who plays before the winds, one pass each (a1 snare, a2 trombone), in 2/2 as written
  \score { \new DrumStaff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = "Snare" drumStyleTable = #percussion-style
                                   \override StaffSymbol.line-count = #1 }
      { \bpm \tempo 2 = 100 \mark \markup \box \bold "A1"
        \counted \cut \spencerDrums \spencer-snare-A \bar "||" }
    \layout { \cueLayout } }
  % A2, with the winds' lead under the trombone's last three bars: Ww 3's tail,
  % at full size, in 6/8 over the 2/2 bars as in the short score
  % bar lines run through both staves where the lead plays (not across the
  % lead's hidden half-way line, nor before it starts)
  \score { \new StaffGroup \with { \omit SystemStartBracket } <<
      \new Staff \with { \magnifyStaff #(magstep -3) \override InstrumentName.font-size = #2 instrumentName = "Trombone"
          \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (padding . 2.5)) }
        << { \clef bass \key d \minor \mark \markup \box \bold "A2" \counted \wholeRestsAsBarRests \cut \spencer-tbn-A \bar "||" }
           { \override Staff.BarLine.allow-span-bar = ##f s1*5
             \revert Staff.BarLine.allow-span-bar \once \override Staff.BarLine.allow-span-bar = ##f s1 s1 } >>
      \new Staff \with { \override Beam.stencil = #beam-rest-stub }
        << { \stopStaff s1*4 \once \override Staff.BarLine.stencil = ##f \startStaff
             s1 \once \override Staff.BarLine.stencil = ##f s1 s1 }
           { \once \omit Staff.Clef \once \omit Staff.KeySignature \once \omit Staff.TimeSignature
             \key d \minor \stopStaff s1*4 \startStaff \set Staff.forceClef = ##t
             \clef treble \key d \minor <>^\markup \italic "lead"
             \tptSix $(restsNearNotes (windsPlayer 3 #{ \keepWithTag #'score \windsTail #})) } >>
    >> \layout { \cueLayout } }
  \score { <<
      \new Staff \with { instrumentName = "3" \override Beam.stencil = #beam-rest-stub }
        { \clef treble \key d \minor \cutToSix
          \mark \markup \box \bold #(let ((ps (a-passes 'winds))) (format #f "A~a–~a" (car ps) (last ps)))
          \counted \wwStaffA 3 }
      \new Staff \with { instrumentName = "2" \override Beam.stencil = #beam-rest-stub } { \clef treble \key d \minor \wwStaffA 2 }
      \new Staff \with { instrumentName = "1" \override Beam.stencil = #beam-rest-stub } { \clef treble \key d \minor \wwStaffA 1 }
    >> \layout { \namedLayout
         \context { \Staff \override VerticalAxisGroup.staff-staff-spacing = #'((basic-distance . 9) (minimum-distance . 8) (padding . 1)) }
         \context { \Score \override SpacingSpanner.spacing-increment = #2 } } }
  \score { \new Staff \with { instrumentName = "1+2+3" } { \clef treble \key d \minor \sixToCut \mark \markup \box \bold "B" \B-winds \bar "||" }
    \layout { \namedLayout } }
  \score { \new Staff { \clef treble \key d \minor \time 2/2 \mark \markup \box \bold "C"
      \cFold #(list spencer-tpt-two-C spencer-tpt-one-C) \bar "|." }
    \layout { \partLayoutTied } }
}
