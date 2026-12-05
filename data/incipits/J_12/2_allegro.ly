\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key es \major \time 3/8 \tempoMarkup "Allegro"
    es'8( d) r
    c( b) r
    as( g f)
    es r r
    R4.
    r8 r d'
    es16 b( a b) b8\trill
    f'16 b,( a b) b8\trill
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key es \major \time 3/8 \tempoMarkup "Allegro"
    R4.*3
    es'8( d) r
    c( b) r
    as( g f)
    es4 g16 as
    b8 r b,
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key es \major \time 3/8 \tempoMarkup "Allegro"
    es8 b' b,
    as es' es,
    f g16( as) b8
    es, b'16( as) b8
    as es'16( f) g8
    as,4 b8
    es g es
    d b d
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
