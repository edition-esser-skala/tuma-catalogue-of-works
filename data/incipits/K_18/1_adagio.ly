\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \dorian \time 3/4 \tempoMarkup "Adagio"
    \partial 16 c'16 c4 c, r8 g'\p
    as( g) c( h) es( d)
    g2.~
    g~
    g4 f8( es) d( c)
    h2.
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \dorian \time 3/4 \tempoMarkup "Adagio"
    \partial 16 c'16 c4 c, r
    R2.
    r8 g'\p as( g) c( h)
    es( d) es( d) c4~
    c2 f,8( es)
    d2 g4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key c \dorian \time 3/4 \tempoMarkup "Adagio"
    \partial 16 c'16 c4 c, r
    R2.*2
    r8 g\p c( h) es( c)
    as'2.~
    as4 g8 f es d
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
