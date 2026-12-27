\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
  c'4^\partSc h8 c c c c h
  c4 d8 d e[ d] c4
  h h8 h h h h h
}

text = \lyricmode {
  Cre -- do in u -- num Do -- mi --
  num Je -- sum Chri -- stum,
  Fi -- li -- um De -- i u -- "ni -"
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
}
