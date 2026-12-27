\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 3/2 \autoBeamOff \tempoMarkup "Andante"
  a'1^\partSc a2
  a1 gis2
  a4 c d c d c
  h2 c4 h c h
}

text = \lyricmode {
  Pax ho --
  mi -- ni --
  bus bo -- nae _ vo -- _
  lun -- ta -- _ _ \hy
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
