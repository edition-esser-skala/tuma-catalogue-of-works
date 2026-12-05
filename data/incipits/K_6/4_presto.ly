\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Presto"
    a''8. h16 a8
    a,4.
    a'8. h16 a8
    a,4.
    a'8. h16 a8
    a,4.
    d16 cis h a gis d'
    cis d cis h cis a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Presto"
    cis'4 r8
    cis, e cis
    d fis r
    fis a fis
    e a r
    a, cis a
    e' gis h~
    h a cis
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 3/8 \tempoMarkup "Presto"
    e4 r8
    e,4 a8
    fis a r
    a4.
    a4 r8
    e4 e8
    gis h e~
    e4 e8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/8 \tempoMarkup "Presto"
    a4 r8
    a cis a
    d4 r8
    d fis d
    cis4 r8
    cis e cis
    h4 e,8
    a4 a8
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
