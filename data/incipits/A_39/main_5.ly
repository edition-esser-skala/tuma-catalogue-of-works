\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef treble
  \twofourtime \key d \major \time 2/4 \tempoMarkup "Andante"
  h''16^\partVi a g fis d' cis h ais
  \grace ais8 h8. g16 \grace g8 fis8. h,16 \gotoBar "15"
  \clef soprano \autoBeamOff
    h16[^\partSs a g fis] d'[ cis] h[ ais]
  h8 fis r h
}

text = \lyricmode {
  \skips 12
  Be -- _ ne --
  di -- ctus, qui
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
