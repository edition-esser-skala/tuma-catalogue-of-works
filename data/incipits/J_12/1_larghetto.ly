\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key es \major \time 4/4 \tempoMarkup "Larghetto"
    R1*3
    r2 f'4. b16( b,)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key es \major \time 4/4 \tempoMarkup "Larghetto"
    b'4. es16( es,) c'8 b4 es16( es,)
    as8 g4 c8~ c16 a b8~ b16 g as8~
    as16 f g8~ g16 c f, es d b es'( d) f( es) as( g)
    f( b,) es,( d) f( es) as( g) f8 b, b'4~
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key es \major \time 4/4 \tempoMarkup "Larghetto"
    es8 f g es as g16 f g8 g
    f es16 d es8 es' d4 c
    b as b8 b b, b
    b b b d16 es b8 c d d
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
}
