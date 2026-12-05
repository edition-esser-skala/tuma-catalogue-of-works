\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegro"
    \partial 8 g'16 a b4 r8 b16 c
    d4 r8 g
    \grace g16 fis8 g b a
    \grace a g4 r8 b16( es,)
    es4 r8 b'16(a)
    a4 r8 a16( d,)
    d4 r8 a'16( g)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 r d d4
    r8 g16 a b8 b
    a g4 fis8
    r b16 a b8 b
    r b es4~
    es8 d16 c d4
    r8 a d4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key g \minor \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 r g'16 fis g8 g,
    r g'16 fis g8 g,
    d' b c d
    g, g'16 fis g8 g,
    g' g g g
    f! f f f
    f f f f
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
