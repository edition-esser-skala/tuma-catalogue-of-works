\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Andante"
    d4 d' r8 r16 d,
    d4 d' r8 r16 d,
    d4 d' r8 r16 d,
    d4 d' r8 r16 d
    cis8. a,32 h cis8. cis32 d e8. fis32 gis
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Andante"
    f16 f f f f f f f f f f f
    fis fis fis fis fis fis fis fis fis fis fis fis
    g g g g g g g g g g g g
    gis gis gis gis gis gis gis gis gis gis gis gis
    a8. a,32 h cis8. cis32 d e8. fis32 gis
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key d \minor \time 3/4 \tempoMarkup "Andante"
    a16 a a a a a a a a a a a
    a a a a a a a a a a a a
    b b b b b b b b b b b b
    d d d d f f f f e e d d
    e8. a,32 h cis8. cis32 d e8. fis32 gis
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 3/4 \tempoMarkup "Andante"
    d16 d d d d d d d d d d d
    c c c c c c c c c c c c
    b b b b b b b b b b b b
    b b b b b b b b b b b b
    a8. a32 h cis8. cis32 d e8. fis32 gis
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
