\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \key d \minor \time 3/4 \tempoMarkup "Adagio"
    R2.*4
    r8 a'( b a d f)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Adagio"
    d'4 cis a
    c h g
    b a f
    g8 b a g f e
    f e d4 r
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 3/4 \tempoMarkup "Adagio"
    d4-! a'( g)
    fis-! g( f)
    e-! f( d)~
    d cis2
    d r4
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
