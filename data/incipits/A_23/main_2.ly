\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
  g'8^\partSs a16 h c8 h16[ a] h8 g d' e16[ fis]
  g8 e c4 h r
}

text = \lyricmode {
  Glo -- ri -- a in ex -- cel -- sis, in ex --
  cel -- sis De -- o.
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
