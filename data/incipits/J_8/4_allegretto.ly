\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key b \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 f8 g( f) b( d)
    \grace es16 d8\trill c r f,
    g( f) c' es
    \grace f16 es8 d r g
    a, b r g'
    a, b r c16 d
    es c( b c) d b( a b)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key b \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 r8 R2
    r16 f g f f'4
    R2
    r16 b, c b b'4
    r8 d,16 b b'4
    r8 d,16 b b'4
    R2
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key b \major \time 2/4 \tempoMarkup "Allegretto"
    \partial 8 r8 b4 d8 b
    f'4 r
    a,4. f8
    b4 r8 es~
    es d r es~
    es d r4
    c8 a b4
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
