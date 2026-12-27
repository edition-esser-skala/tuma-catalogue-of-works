\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef tenor
  \key d \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
  a4^\partTc fis r8 h g e
  r e' d cis16[ h] \clef soprano d'4^\partSc h
  r8 e d cis d4 cis
}

text = \lyricmode {
  Cre -- do in u -- num,
  in u -- num Pa -- trem
  o -- mni -- po -- ten -- tem,
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
