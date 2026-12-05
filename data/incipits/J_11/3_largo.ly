\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
      \key b \major \time 3/4 \tempoMarkup "Largo"
    b'2.
    c2~ c8 d16 es
    d8 f b a b b,
    b4\trill a r
    r8 f' b a b as %5
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key b \major \time 3/4 \tempoMarkup "Largo"
    b'2.~
    b4 a8 g a4
    b r r
    r8 c f( e) f( es)
    es4 d r
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key b \major \time 3/4 \tempoMarkup "Largo"
    b4 d b
    es c f
    b, d b
    f' f a
    b d, b
  }
}

BassFigures = \figuremode {
  r2.
  <6 5>
  r
  <5 4>4 <\t 3> <5->
  <4> <3> <7->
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
