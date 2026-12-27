\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key d \major \time 3/2 \autoBeamOff \tempoMarkup "[no tempo]"
  a'1^\partSc a2
  h1 h2
  h1.
  a2 r r
}

text = \lyricmode {
  San -- ctus,
  san -- ctus,
  san --
  ctus,
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
