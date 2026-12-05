\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 g''8 fis g r es
    \grace es d4. g,8
    \grace g fis4. c'8
    b16( a g8) r b
    \grace b a4. es'8
    d16( c b8) r d
    \grace d cis4. g'8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 g'' fis( g) r es
    \grace es d d, d'4
    r8 a, fis'4
    g8 g, r4
    r8 f'! c'4
    r8 f, d'4
    r8 a e'4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 b8 a4 a
    b b
    c a
    b r8 d
    c4 a
    b r8 b'
    e,4 a,
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key g \minor \time 2/4 \tempoMarkup "Andante"
    \partial 8 g8 d'4 c
    b b'
    a d,
    g r8 b,
    f'4 f,
    b f'8 g
    a4 a,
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
