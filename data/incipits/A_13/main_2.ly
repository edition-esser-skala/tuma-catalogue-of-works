\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
  r4^\partSs r8 d' e[ c16 h] a8 h
  c c16 c c8 c16 c h8 c16 c c8 h
  c g g a a g4 fis8
}

text = \lyricmode {
  Lau -- da -- _ mus
  te, be -- ne -- di -- ci -- mus te, ad -- o -- ra -- mus
  te, glo -- ri -- fi -- ca -- _ mus
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
