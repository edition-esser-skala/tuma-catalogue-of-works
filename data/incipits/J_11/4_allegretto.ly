\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 d'8 g g g f16 es
    d8 d d es
    d g,16 a b8 a
    g4 r16 c b c
    d4 r16 g, fis g
    g,4 r8 d''
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 r8 R2*2
    r4 r8 d'
    g g g f16 es
    d8 d d es
    d g,16 a b8 a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 r8 g4 a
    b4. c8
    b c d d,
    g4 a
    b4. c8
    b c d d,
  }
}

BassFigures = \figuremode {
  r8 r4 <7>8 <6!>
  <5>4 <6>
  r <6 4>8 <5 _+>
  r4 <7>8 <6>16 <5>
  <5>4 <6>
  r <6 4>8 <5 _+>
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
    \new FiguredBass { \BassFigures }
  >>
}
