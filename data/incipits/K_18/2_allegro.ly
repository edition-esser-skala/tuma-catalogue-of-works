\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \dorian \time 4/4 \tempoMarkup "Allegro moderato"
    c'4 c' r8 c,16 d es8 fis
    g4-! b-! r8 b,16 c des8 e
    f4-! as-! r8 c,16( h) r8 b
    r b16( a) r8  as g c16 d \grace es d4\trill
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \dorian \time 4/4 \tempoMarkup "Allegro moderato"
    R1*4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key c \dorian \time 4/4 \tempoMarkup "Allegro moderato"
    r8 as' g f es c c'4~
    c8 b16 a g8 a b4 r8 b~
    b as16 g f8 f g4 e
    f d es8 es f g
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
