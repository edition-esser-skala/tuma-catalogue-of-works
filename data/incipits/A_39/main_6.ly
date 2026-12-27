\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
  a'4^\partSc a h2
  ais r4 a
  a a8 a g[ a] h4
  h ais h2
}

text = \lyricmode {
  A -- gnus De --
  i, qui
  tol -- lis pec -- ca -- ta
  mun -- _ di:
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
