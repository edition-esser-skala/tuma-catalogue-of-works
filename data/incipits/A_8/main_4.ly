\version "2.24.2"
\include "header.ly"

notes = \relative c' {
  \clef soprano
  \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
  c'8[^\partSc e] e[ g] c,[ e16 d] c[ e f d]
  e8[ e16 d] c[ e f d] e2
  d4 r g,8[ h] h[ d]
}

text = \lyricmode {
  San -- ctus, san -- _
  _ _ _
  ctus, san -- ctus,
}

\score {
  <<
    \new Voice = "incipit" { \notes }
    \new Lyrics \lyricsto "incipit" { \text }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/8) }
}
