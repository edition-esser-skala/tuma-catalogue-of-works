\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
  d'4.^\partSs d8 \grace c8 h4 h
  d2 d8 d16 d c8 h
  c4 c c4. e8
}

text = \lyricmode {
  A -- gnus De -- i,
  qui tol -- lis pec -- ca -- ta
  mun -- di: Mi -- "se -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
