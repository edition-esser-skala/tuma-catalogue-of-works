\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    \tuplet 3/2 { e'8 d cis } fis4 gis,
    a e2
    fis8 gis a h cis d
    \appoggiatura cis h2 r4
    d8 cis cis2
    \tuplet 3/2 { fis8 e d } e4 a,
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    \tuplet 3/2 { e'8 d cis } fis4 gis,
    a e2
    fis8 gis a h cis d
    \appoggiatura cis h2 r4
    d8 cis cis2
    \tuplet 3/2 { fis8 e d } e4 a,
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    a4 d e
    cis h a
    d h a
    e' gis e
    fis e2
    d4 cis r
  }
}

BassFigures = \figuremode {
  %tacet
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
