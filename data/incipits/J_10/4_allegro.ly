\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    b'8 b'4
    a16( g) f( es) d( c)
    d b b'4
    a16( g) f( es) d( c)
    d( c) b4
    f8-! g( f)
    d'16 f f,4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    b'8 b'4
    a16( g) f( es) d( c)
    d b b'4
    a16( g) f( es) d( c)
    d( c) b4
    f8-! g( f)
    d'16 f f,4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    d8 f g
    c,4 f8
    f4 g8
    c,4 f8
    f4 r8
    R4.
    r8 a b
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 3/8 \tempoMarkup "Allegro"
    b8 d es
    f g a
    b d, es
    f g a
    b b, r
    R4.
    r8 f g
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
