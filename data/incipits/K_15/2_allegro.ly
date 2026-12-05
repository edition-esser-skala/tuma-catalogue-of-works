\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key es \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 es8\p b'4 as
    \grace as8 g4 r8 es'8\f
    d c~ c16 d h8
    c c, r d\p
    f4 es
    \grace es8 d4 r8 d'\f
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key es \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 es8\p g4 f
    es r8 g\f
    f es d4
    c r
    d4.\p c8
    b4 r8 f'\f
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key es \major \time 2/4 \tempoMarkup "Allegro"
    \partial 8 r8 r es4\p d8
    es b' es es,\f
    f4 g
    c, r
    r8 b4\p a8
    b f' b b,\f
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
