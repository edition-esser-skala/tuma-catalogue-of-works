\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \key e \minor \time 4/4 \tempoMarkup "[no tempo]"
  h''4~^\partVi h16 h g dis e dis e8~ e16 g e h
  c h c8~ c16 e c gis \gotoBar "7"
    \clef alto \autoBeamOff h4.^\partAs g16[ fis]
  e[ dis] e4 g16 e c[ h] c4 a'8
}

text = \lyricmode {
  \skips 16
  Be -- ne --
  di -- ctus, be -- ne -- di -- ctus, qui
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
