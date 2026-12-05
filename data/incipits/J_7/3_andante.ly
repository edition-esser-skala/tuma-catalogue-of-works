\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
  \twofourtime \key f \major \time 2/4 \tempoMarkup "Andante"
  \partial 8 c'8^\partVi f a,4 f8
  c'16( h) c8 r c
  f16( e) f8 r f
  c'16 h c8 r g,\p
  as16( g) as8 r h
  c16( h) c8 r g'\f
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key f \major \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 a'4 r
    r8 c, e16 c c'8
    r f, a16 f h8
    r c e16 c c'8
    r f,,\p as16 f h8
    r e, e'16 c c'8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key f \major \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 f f f f
    e e e e
    d d d d
    c c c c
    f\p f des des
    c c c c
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
