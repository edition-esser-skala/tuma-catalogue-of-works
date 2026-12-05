\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \minor \time 4/4 \tempoMarkup "Adagio"
    d'8-! es-! r r16 c c8-! d-! r r16 b
    b8( c) r r16 a a8( b) r r16 g
    g8( as) r g fis16 es'( d8) fis,16 es'( d8)
    g,16 es'( d8) g8. \tuplet 3/2 { f32( es d) } es16 fis, g c \grace b8 a4\trill
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \minor \time 4/4 \tempoMarkup "Adagio"
    d'8 es r r16 c c8( d) r r16 b
    b8( c) r r16 a a8( b) r r16 g
    g8( as) r g fis16 es'( d8) fis,16 es'( d8)
    g,16 es'( d8) g8. \tuplet 3/2 { f32( es d) } es16 fis, g c \grace b8 a4\trill
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key g \minor \time 4/4 \tempoMarkup "Adagio"
    r4 g'8 a r8. fis16 fis8( g)
    r8. es16 es8( f) r8. d16 d8( es)
    r8. c16 c8 cis d d c c
    b b b b c c d d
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
