\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
  c'4^\partSc h c8 c \grace e d4
  e e^\partSs d4. c16[ h]
  c8 a d4 c4. h16[ a]
}

text = \lyricmode {
  Ky -- ri -- e e -- lei --
  _ son, e -- lei --
  _ son, e -- lei \hy
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
