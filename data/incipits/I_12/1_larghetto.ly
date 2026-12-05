\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \dorian \time 3/4 \tempoMarkup "Larghetto"
    R2.
    e'~
    e4 d8 c b a
    g4 g'2~
    g4 f8 e d c
    b4 b'2~
    b4 a8 g f e
    e4 d2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \dorian \time 3/4 \tempoMarkup "Larghetto"
    d'2.~
    d4 cis8 b a g
    f4 f'2~
    f4 e8 d c! b
    a4 a'2~
    a4 g8 f e d
    cis?4 e d8 cis
    d2 r4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \dorian \time 3/4 \tempoMarkup "Larghetto"
    d4 f d
    a' cis a
    d, f d
    e g e
    f a f
    g b g
    a cis a
    d d,2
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
