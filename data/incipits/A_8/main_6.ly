\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
  c'4^\partSc c h2
  h4 h h a8 a
  a4 a gis gis
}

text = \lyricmode {
  A -- gnus De --
  i, qui tol -- lis pec --
  ca -- ta mun -- di:
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
