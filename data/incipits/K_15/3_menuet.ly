\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \minor \time 3/4 \tempoMarkup "Menuet"
    d'4 c8( b) a( g)
    es'4 \grace es d2
    g4 \grace g fis2
    b4 \grace b a2
    d4 b8( a) g( f)
    es d c4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \minor \time 3/4 \tempoMarkup "Menuet"
    d'4 c8( b) a( g)
    es'4 \grace es d2
    g4 \grace g fis2
    b4 \grace b a2
    d4 b8( a) g( f)
    es d c4 r
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key g \minor \time 3/4 \tempoMarkup "Menuet"
    g'2 r4
    a b b,
    g'8 a b c d4
    g,,8 a b c d4
    b2 h4
    c2 es8 d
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
