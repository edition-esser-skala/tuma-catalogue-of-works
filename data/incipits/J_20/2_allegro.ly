\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 c''8 a f e
    \grace e f4 c8
    \tuplet 3/2 8 { d16[ e f] } c8 b
    \grace c8 b a f
    f c g'~
    g c, a'
    \tuplet 3/2 8 { a16[ b c] } b8 a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 r8 r a' b
    c16 b a8 a
    b a g
    \grace g f4 r8
    R4.*3
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 3/8 \tempoMarkup "Allegro"
    \partial 8 r8 f4 g8
    a4 r8
    b, c4
    f,8 r r
    f4 r8
    e'4 r8
    f4 f,8
  }
}

BassFigures = \figuremode {
  %tacet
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
    \new FiguredBass { \BassFigures }
  >>
}
