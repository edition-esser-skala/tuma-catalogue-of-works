\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key d \minor \time 3/4 \tempoMarkup "Largo"
  d'2.^\partVii
  \fC e2^\partVi es4
  d2.
  c
  h2 b4
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
