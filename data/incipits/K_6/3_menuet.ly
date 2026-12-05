\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    \tuplet 3/2 4 { a'8 h cis } e,2
    \tuplet 3/2 4 { h'8 cis d } e,2
    \tuplet 3/2 4 { cis'8 d e } d cis h a
    gis h e,2
    \tuplet 3/2 4 { fis'8 gis a } a,2
    e'8 a a,2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    \tuplet 3/2 4 { a'8 h cis } e,2
    \tuplet 3/2 4 { h'8 cis d } e,2
    \tuplet 3/2 4 { cis'8 d e } d cis h a
    gis h e,2
    \tuplet 3/2 4 { fis'8 gis a } a,2
    e'8 a a,2
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    cis4 cis2
    h4 gis h
    e fis8 e d cis
    h4 gis a
    fis h d
    cis h a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/4 \tempoMarkup "Menuet"
    a'4 a, a'
    gis e gis
    a d d,
    e e8 d cis4
    d fis d
    cis h a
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
        \set Staff.instrumentName = "vla"
        \Viola
      }
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
}
