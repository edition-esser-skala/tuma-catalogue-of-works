\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Intrada"
    a''8 e4 fis16( gis) a a, gis a a' a, gis a
    d8 cis4 d16( e) fis a, gis a e' a, gis a
    d8 cis cis16 e fis gis a4 a16 gis a h
    gis fis e8 r4 e8 h'4 a16( gis)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Intrada"
    R1*3
    e'8 h4 cis16 dis e e, dis e gis e dis e
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Intrada"
    a4 r a'8 cis4 h16 a
    h e, dis e a8 h16( cis) d8 cis4 h16( a)
    h e, dis e a4 cis,16 h cis a cis8. d16
    e4 gis8 fis e gis4 fis16( e)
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
