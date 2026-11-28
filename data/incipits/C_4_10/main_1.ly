\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \dorian \time 3/4 \tempoMarkup "Andante" \autoBeamOff
  c'4.^\partSc d8 es4
  d c h
  c g r
  as as as
  as4. g8 g4
}

text = \lyricmode {
  Lau -- _ _
  da -- te, lau --
  da -- te,
  lau -- da -- te
  Do -- mi -- num
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
