\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twotwotime \key a \major \time 2/2 \tempoMarkup "Boure"
    \partial 4 e'4 \appoggiatura d8 cis4 h8 a gis4 d'
    \appoggiatura d8 cis2. e4
    \appoggiatura d8 cis4 h8 a d4 cis
    cis\trill h r e
    \appoggiatura d8 cis4 h8 a a'4 dis,
    e2 a4 dis,
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twotwotime \key a \major \time 2/2 \tempoMarkup "Boure"
    \partial 4 r4 e a h, gis'
    a2 r
    e4 a gis a
    a gis r gis
    e2 r4 fis
    gis8( fis) gis4 r fis
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twotwotime \key a \major \time 2/2 \tempoMarkup "Boure"
    \partial 4 r4 a2 e'
    a4 e a, r
    a2 e'4 a
    e4. fis8 gis4 e
    a2 r4 a
    gis8 fis e4 r a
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
