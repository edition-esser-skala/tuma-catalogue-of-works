\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \minor \time 6/8 \tempoMarkup "Siciliana"
    \partial 8 e'8\p \grace d c8. h16 a8 f'4 f8
    f4 e8 e4 b'8
    cis,4 d8 f8. g16 e8
    d4.~ d4 a'8
    fis4 fis8 fis8. g16 a8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \minor \time 6/8 \tempoMarkup "Siciliana"
    \partial 8 r8 e4.\p c'4 c8
    h4. b
    e,4 a8 d4 cis8
    d4.~ d4 r8
    d4 d8 dis4 dis8
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \minor \time 6/8 \tempoMarkup "Siciliana"
    \partial 8 r8 a4.\p c4 c8
    d4. cis
    b4 a8 a4 a8
    a4 g8 f4 a'8
    a4 a8 a8. g16 fis8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \minor \time 6/8 \tempoMarkup "Siciliana"
    \partial 8 r8 a4.\p a'4 a8
    gis4. g
    g4 f8 a4 g8
    f4 e8 d4 r8
    c4 c8 c4.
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
        \set Staff.instrumentName = "vla"
        \Viola
      }
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
}
