\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Adagio"
    c'8-! f,-! r4 d'8-! f,-! r4
    c'8-! f,-! r4 b8-! e,-! r4
    a16 b c b a g a b g e c' b a g a b
    g8 c, c4 c'8\p f, r4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key f \major \time 4/4 \tempoMarkup "Adagio"
    r4 c'8-! f,-! r4 d'8-! f,-!
    r4 c'8-! f,-! r4 b8-! e,-!
    f16 g a g f e f g e c a' g f e f g
    \appoggiatura f8 e2 r4 c'8\p f,
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key f \major \time 4/4 \tempoMarkup "Adagio"
    f16( g a g) f( g a f) b( c d c) b( c d b)
    a( b c b) a( f g a) g( b g f) e( f g c,)
    f8 f, r4 r8 c' f f,
    c'2 f16( g a g) f( g a g)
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
