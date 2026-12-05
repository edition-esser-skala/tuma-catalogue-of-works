\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \minor \time 4/4 \tempoMarkup "Ouverture"
    d'4~ d16 b'( a g) \grace g8 fis4. g8
    g4. g,,8 g4 r16 f''( es d)
    \grace d8 es4. c,8 c4 r16 es'( d c)
    \grace c8 d4. b,8 b4. g''8
    \grace g fis4. g8 a4. b8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \minor \time 4/4 \tempoMarkup "Ouverture"
    b'2 c
    d4. g,,8 g4. g'8
    g2 c,4. f8
    f2 b,4. d'8
    c4 b d4. g8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key g \minor \time 4/4 \tempoMarkup "Ouverture"
    g2 a
    b h
    c a
    b2. b4
    a g fis g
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
