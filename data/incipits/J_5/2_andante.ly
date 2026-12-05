\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \minor \time 2/4 \tempoMarkup "Andante"
    e8 a4 gis8
    e c'4 h8
    e a,4 gis8
    a a, r4
    g'!8 c4 h8
    g e'4 d8
    g c,4 h8
    c4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \minor \time 2/4 \tempoMarkup "Andante"
    R2
    e8 a4 gis8
    a4 r
    r8 a,16 c e8-! a-!
    R2*3
    r8 c,16 e g8-! c-!
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \minor \time 2/4 \tempoMarkup "Andante"
    c4 h
    c e
    r8 c h4
    a r
    e' d
    r8 c' h4
    e, d
    c r
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \minor \time 2/4 \tempoMarkup "Andante"
    a4 e'
    a e
    c d8 e
    a,4 r
    c g'
    c g
    e f8 g
    c,4 r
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
