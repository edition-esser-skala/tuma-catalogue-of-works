\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "Allegretto"
    R2*5
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 d'8^\partVi cis d e f
    e a, r d16 c
    b( a g) d'-! \grace d8 c8. b16
    a( g f) a-! \grace c8 b8. a16
    g( f e) b'-! \grace b8 a8. g16
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key d \minor \time 2/4 \tempoMarkup "Allegretto"
    d8 a'4. d,8
    a' a16 g f8 d
    g f e c
    f e d b
    e d c a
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
