\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Allegro"
    b'4. b'8 b,4. b'8
    b,4~ b16 c d b f'8 f f,4
    f'~ f16 g a f b8 b b,4
    b'16 g f e f4 b16 g f e f4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Allegro"
    R1*4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key b \major \time 4/4 \tempoMarkup "Allegro"
    r8 g' f es d es d c
    b f' es d c d c b
    a c a' g f g f es
    d4 r r2
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 4/4 \tempoMarkup "Allegro"
    r2 r8 g' f es
    d d c b a b a g
    f f' f es d es d c
    b b' a16( g) f8 r b a16( g) f8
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
