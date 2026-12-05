\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    e'8 a, gis
    a e4
    a16 h cis8 h
    \grace h cis4.
    a'8 a a
    a a,4
    a8 a a
    a a,4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    e'8 a, gis
    a e4
    a16 h cis8 h
    \grace h cis4.
    a'8 a a
    a a,4
    a8 a a
    a a,4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    cis4 d8
    e4.
    cis16 d e8 gis
    e4 r8
    cis e fis
    e4 r8
    e fis e
    fis e4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/8 \tempoMarkup "Allegro"
    a'8 cis h
    a cis, h
    a4 e'8
    a e16 d cis h
    a8 cis d
    cis4 r8
    cis d cis
    d cis16 h cis8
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
