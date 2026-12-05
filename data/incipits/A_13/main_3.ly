\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
  c'8^\partSc c16 c h8 h c c r4
  r c8 c c h16[ a] h8 h
  e d c d16 c h a g8 h a16 h
}

text = \lyricmode {
  Pa -- trem o -- mni -- po -- ten -- tem,
  et ex Pa -- tre na -- tum
  an -- te o -- mni -- a sae -- cu -- la, De -- um de
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
