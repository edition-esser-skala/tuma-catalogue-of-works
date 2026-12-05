\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 2/2 \tempoMarkup "Gavotta"
    \partial 2 a'4 cis
    e a h gis
    a2 fis4 a8 d,
    e4 a8 cis, d4 h
    a2 cis8 a cis d
    e2 h'4 cis
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 2/2 \tempoMarkup "Gavotta"
    \partial 2 e4 a a2 fis4 h
    cis2 d
    cis gis
    a r
    gis8 e gis a h4 a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 2/2 \tempoMarkup "Gavotta"
    \partial 2 a2 cis d4 e
    a a, d2
    cis h4 e
    a,2 a'
    gis fis4 a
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
