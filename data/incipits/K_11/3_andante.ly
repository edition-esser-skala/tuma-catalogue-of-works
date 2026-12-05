\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Andante"
    r2 r8 c''16 b a8 r
    r2 r8 g16 f e8 r
    r2 r4 r8 f16 g,
    g4 r8 f'16 g, g4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Andante"
    r2 r8 a''16 g f8 r
    r2 r8 e16 d c8 r
    R1*2
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key f \major \time 4/4 \tempoMarkup "Andante"
    c'8-\solo a16 f d'8 e, \appoggiatura e f4 r8 c
    f16( a) g( b) a c b a a8\trill g r c16 b
    a c f,8~ f16 a d, f h, d g,8 \appoggiatura g'8 f4\trill
    e16 g c e, \appoggiatura g8 f8.\trill e32 d e16 c' c, d \appoggiatura e8 d4\trill
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 4/4 \tempoMarkup "Andante"
    f,4\p b8 c f,4 r8 e'
    f e f b, c4 r8 e
    f f f f g4 a,8 h
    c4 a8 h c e f g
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
