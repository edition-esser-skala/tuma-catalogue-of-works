\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key d \minor \time 4/4 \tempoMarkup "Presto"
  d'8^\partVii a d a d a r a
  f a e a f d \fC f'16^\partVi e f g
  e d e f d c d e c b c d b a b c
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
