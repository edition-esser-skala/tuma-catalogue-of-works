\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twotwotime \key d \minor \time 2/2 \tempoMarkup "Tempo moderato"
    \partial 4 r4 R1
    r4 a' a'2
    R1
    r4 c, f2
    R1*2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twotwotime \key d \minor \time 2/2 \tempoMarkup "Tempo moderato"
    \partial 4 d'4 cis a2 f'4
    e a, r d
    b g2 c4
    a f r b
    g e2 a4
    f d a'' a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twotwotime \key d \minor \time 2/2 \tempoMarkup "Tempo moderato"
    d4 a' h cis d
    a g f d
    g f e c
    f e d b
    e d cis a
    d f cis a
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
