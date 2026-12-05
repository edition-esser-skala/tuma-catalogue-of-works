\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 g'8 d' g,4 es'8
    d g, r d'
    es d4 cis8
    d4 r8 d
    es, c' d, b'
    c, as' r as
    fis g4 fis8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 R2
    r8 g'16 fis g4~
    g8 fis g4
    r8 fis16 e fis8 a
    es4 d
    r8 es16( d) es4
    d es8 a,
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 g4 a
    b r8 b
    c d es4
    d r8 h
    c a b g
    c4 r8 c~
    c b c d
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
