\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allamanda"
    \partial 8. a''16 gis a a,4~ a16 a' gis a a,4~ a16 a' gis a
    fis d h a gis fis' e d d8\trill cis r16 a' gis a
    fis d h a gis fis' e d d8\trill cis e d16 cis
    cis8\trill h r16 e d e e,4~ e16 e' d e
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allamanda"
    \partial 8. r16 r8 e e e4 fis8 fis e4
    a8 gis16 fis e8 e e4 r8 e
    a fis e e e4 cis'8 h16 a
    a8\trill gis r4 cis,16 a cis a cis a cis a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Allamanda"
    \partial 8. r16 r8 a' a gis gis fis fis cis cis
    d d e gis a a,16. h32 cis8 cis
    d d e gis a a, a d
    e e, d' d cis cis cis cis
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
