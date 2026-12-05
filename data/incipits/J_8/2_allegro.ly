\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 r8 R4.*6
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 b'8 b b, b'
    b4 d16 es
    f8 f, es'
    \grace f16 es8(\trill d) g,16[ a]
    b8 b, g''16[ a]
    b8 b, f'
    es16 g c, es d f
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 r8 r r b'
    b b, b'
    a4 g16 a
    b8 b, es
    d4 es'8
    d4 d,8
    c a b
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
