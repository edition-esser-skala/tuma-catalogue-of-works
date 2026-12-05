\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key es \major \time 3/4 \tempoMarkup "Menuet"
    b'4 \grace b as2
    b,4 as'( g)
    b \grace b as2
    f'4 as,( g)
    c c4. d16( es)
    f4 f4. g16( a)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key es \major \time 3/4 \tempoMarkup "Menuet"
    b'4 \grace b as2
    b,4 as'( g)
    b \grace b as2
    f'4 as,( g)
    c c4. d16( es)
    f4 f4. g16( a)
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key es \major \time 3/4 \tempoMarkup "Menuet"
    r4 es f
    d2 es4
    r es f
    d2 es4
    r es es
    d d c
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
