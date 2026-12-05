\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 e'8 gis,( a) r fis
    \appoggiatura gis fis e r d'
    \appoggiatura e d( cis) r fis
    gis,( a) e cis'
    h4 r
    R2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 R2*4
    r8 e' e e
    dis16( e) dis( e) d( e) d( e)
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 a8 e'4 d
    cis h
    a d~
    d8 cis h a
    e'4 gis8 e
    fis4 gis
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
