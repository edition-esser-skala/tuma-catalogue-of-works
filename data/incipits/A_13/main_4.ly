\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
  g'2^\partSc a
  g r
  h c
  h r
  h a
  gis a4 a8 a
}

text = \lyricmode {
  San -- _
  ctus,
  san -- _
  ctus,
  san -- _
  ctus Do -- mi -- nus
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
