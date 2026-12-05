\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 3/4 \tempoMarkup "Largo"
    f4 f f
    b2.~
    b4 c8 b c g
    a2.
    b4 f b~
    b8 c \grace b a2
    b4 c d
    es2 r4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 3/4 \tempoMarkup "Largo"
    R2.
    b4 b b
    es2.~
    es4 f8( es) f( c)
    d2 d4
    c \grace d8 c2\trill
    d4 es f
    g2 c4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key b \major \time 3/4 \tempoMarkup "Largo"
    R2.*5
    f,4 f f
    b2.
    b4 c8( b) c( g)
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 3/4 \tempoMarkup "Largo"
    R2.*6
    b4 b b
    es2.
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
        \set Staff.instrumentName = "vla"
        \Viola
      }
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
}
