\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 a'8 h16 gis a8 e a
    h16 gis a8 r h16 cis
    d8 d e, d'
    d16 h cis8 r cis16 dis
    e8 h a e'
    a,16 fis gis8 cis8.( dis32 e)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 r8 R2
    r8 a'' a,4
    R2
    r8 a' a,4
    R2
    r8 e' e,4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 a8 d cis r cis
    d cis r4
    h8 a gis4
    a a'
    gis fis
    e a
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
