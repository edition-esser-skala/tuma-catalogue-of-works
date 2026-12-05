\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key es \major \time 4/4 \tempoMarkup "Andante"
  es'4.^\partVi d16 c b es c b \grace b8 as4
  g r8 es' es8. f16 \grace g8 f8. es32 f
  g8 es16 f g8 b \grace b8 as2
}

\score {
  <<
    \new Voice = "incipit" { \notes }
  >>
}
