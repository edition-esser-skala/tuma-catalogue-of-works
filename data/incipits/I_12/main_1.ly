\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key d \dorian \time 3/4 \tempoMarkup "Larghetto"
  d'2.^\partVii
  \fC e2.~^\partVi
  e4 d8 c b a
  g4 g'2~
  g4 f8 e d c
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
