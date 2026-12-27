\version "2.24.2"
\include "header.ly"

notes = \relative c {
  \clef bass
  \key d \major \time 3/4 \tempoMarkup "Allegro"
  d8^\partOrg fis16 e d8 fis16 e d e fis g
  a8 cis16 h a8 cis16 h a h cis a
  \clef soprano d'4.^\partSc d8 d4
}

text = \lyricmode {
  \skips 20
  Glo -- ri -- a
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
