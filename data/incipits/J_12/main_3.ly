\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key c \minor \time 2/4 \tempoMarkup "Larghetto overo Andante"
  \partial 8 g'8^\partVi c g es' d
  c4 r8 g
  c b \grace b as4
  g r
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
