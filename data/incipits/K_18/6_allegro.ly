\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key c \dorian \time 2/4 \tempoMarkup "Allegro"
    \partial 8 g''16( c,) c4. g8
    es c r g''16( d)
    d4~ d16 as' g f
    es d c8 r g16\p as
    b4~ b16 des c b
    as g f8 r a16 b
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key c \dorian \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 es4. d8
    c4 c'~
    c8 h16 a h4
    c c-!\p
    c-! c-!
    c8 c, d'4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key c \dorian \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 c d es h
    c d es es
    f f g g,
    c c es\p es
    e e e e
    f f fis fis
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
