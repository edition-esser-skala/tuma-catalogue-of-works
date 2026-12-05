\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key es \major \time 4/4 \tempoMarkup "Andante"
    es'4. d16 c b es c b \grace b8 as4\trill
    g r8 es' es8. f16 \grace g8 f8.\trill es32 f
    g8 es16 f g8 b \grace b8 as2\trill
    g4 r8 g~ g c, f4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key es \major \time 4/4 \tempoMarkup "Andante"
    R1
    es'4. d16 c b es c b \grace b8 as4\trill
    g r8 es' es8.( f16) \grace g8 f8.(\trill es32 f)
    g8 es16 f g8 b \grace b as2\trill
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key es \major \time 4/4 \tempoMarkup "Andante"
    es8 f g as g es4 d8
    es f g as g es4 d8
    es4. g8 c,4 d
    es4. es8 c4 d8 c
  }
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff \with { \smallGroupDistance } <<
        \set GrandStaff.instrumentName = "vl"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolinoI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolinoII
        }
      >>
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
