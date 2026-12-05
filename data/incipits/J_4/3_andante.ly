\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key a \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 r4 r8 gis''
    a a, r a'
    g! d' r g,
    f c' r f,
    e h' r a,
    gis4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key a \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 e'8 c16 a( gis a) c a d a
    e' a,( gis a) f' a, f' a,
    f' g,( fis g) e' g, e' g,
    e' f,( e f) d' f, d' f,
    d' e,( dis e) c' a dis a
    e' e,( dis e) c' a dis a
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key a \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 r8 a4 a8 h
    c4 d8 c
    h4 c8 h
    a4 h8 a
    gis4 a8 f
    e4 a8 f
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
