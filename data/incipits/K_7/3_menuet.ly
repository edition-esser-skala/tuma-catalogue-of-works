\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    e'4 \grace e d2
    cis4 h a
    h a gis
    a2 fis'4~
    fis8 dis e4 a~
    a gis fis
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    e'4 \grace e d2
    cis4 h a
    h a gis
    a2 fis'4~
    fis8 dis e4 a~
    a gis fis
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    a'4 h e,
    a r cis,
    d2 e4
    cis a a'~
    a gis fis
    fis8 dis e4 a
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
