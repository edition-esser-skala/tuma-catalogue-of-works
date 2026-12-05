\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key a \minor \time 3/2 \autoBeamOff \tempoMarkup "Andante"
  r2^\partSs e' c
  d c h
  c4 h c2 r
  r e e
  f e d %5
}

text = \lyricmode {
  Be -- ne --
  di -- ctus, qui
  ve -- _ nit,
  be -- ne --
  di -- ctus, qui
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
