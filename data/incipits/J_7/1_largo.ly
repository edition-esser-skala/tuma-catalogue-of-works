\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Largo"
    R2.
    e'2 es4
    d2.
    c
    h2 b4
    a2.
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Largo"
    d'2.~
    d4 cis c~
    c h b~
    b a2~
    a4 gis g~
    g f e
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 3/4 \tempoMarkup "Largo"
    d4 f d
    g a g
    fis g f
    e f e
    dis e d
    cis d c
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
