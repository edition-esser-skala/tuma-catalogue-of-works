\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Adagio"
    e'1~
    e4 dis d cis~
    cis h2 a4
    g2 fis
    e8 h' h h e, cis' cis4\trill
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Adagio"
    r8 cis' cis cis r h h h
    r a a a r gis gis gis
    r fis fis fis r eis fis fis
    r e e e e d d d
    d4 r cis8 a' a4\trill
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Adagio"
    r8 a' a a r gis gis gis
    r fis fis fis r e e e
    r d d d r cis cis cis
    r cis cis h ais h h a
    gis4 r a r8 dis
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
