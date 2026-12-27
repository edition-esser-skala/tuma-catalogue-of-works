\version "2.24.2"
\include "header.ly"

notes = \relative c {
  \clef bass
  \key e \minor \time 4/4 \tempoMarkup "Tempo moderato"
  e8^\partOrg e' r16 e c16. h32 ais8 h h,16 d' h16. a32 \gotoBar "3"
  \clef soprano \autoBeamOff h'4^\partSc e e8[ d16 cis] d4~
  d8 c16[ h] c4 h8 h c h16 h
}

text = \lyricmode {
  \skips 11
  Be -- ne -- di -- ctus,
  qui ve -- nit in no -- mi -- ne
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
