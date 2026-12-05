\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 6/8 \tempoMarkup "Gigue"
    \partial 8 e8 a8. h16 a8 cis e e,
    a8. e16 cis8 a4 a''8
    a( gis) fis-! \grace fis e4 fis8
    fis( e) d-! cis4 fis8
    dis8. fis16 h,8 gis'8. h16 e,8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 6/8 \tempoMarkup "Gigue"
    \partial 8 e8 a8. h16 a8 cis e e,
    a8. e16 cis8 a4 cis8
    cis e d cis4 d8
    d( cis) h-! a4 fis''8
    dis8. fis16 h,8 gis'8. h16 e,8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 6/8 \tempoMarkup "Gigue"
    \partial 8 r8 a4. a'4 gis8
    a8. e16 cis8 a4.
    a a
    a a4 fis8
    h4 dis8 e4 gis8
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
