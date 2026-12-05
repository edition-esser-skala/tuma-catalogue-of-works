\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Adagio"
    R1*4
    r2 f'4. g16( f)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 4/4 \tempoMarkup "Adagio"
    b'4. c16( b) b4. es16( d)
    d4. g16( f) f8 b, \grace f' es4
    d8 a'16( b) b,8 b b a'16( b) b,8 b
    b a'16( b) b,8 b a c16( d) es( c) d( b)
    a8 c16( d) es( c) d( b) \grace b8 a4 r8 d
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 4/4 \tempoMarkup "Adagio"
    b8 c d es d b g a
    b c d es d4 g8 a
    b4. b8 g4. g8
    d4 es8 e f f, r f'
    f f, r f' f, f'16 g a8 b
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
