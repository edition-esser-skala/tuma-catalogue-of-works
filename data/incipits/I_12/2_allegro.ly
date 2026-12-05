\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \dorian \time 4/4 \tempoMarkup "Allegro"
    d'4. d8 cis e a,4
    c4. c8 h d g,4
    b4. b8 a e' f e16 d
    cis4. cis8 d2
    r8 f c d e4 r
    r8 e h cis? d4 r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \dorian \time 4/4 \tempoMarkup "Allegro"
    R1*4
    a'4. a8 gis h e,4
    g4. g8 fis a d,4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \dorian \time 4/4 \tempoMarkup "Allegro"
    R1*6
  }
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff \with { \smallGroupDistance } <<
        \set GrandStaff.instrumentName = "vl"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolinoI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolinoII
        }
      >>
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
}
