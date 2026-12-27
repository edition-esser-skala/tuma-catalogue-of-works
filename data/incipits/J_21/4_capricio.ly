\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Capricio"
    r8 a' \grace h8 a8.\trill gis32( a)
    e'8 a, \grace h8 a8.\trill gis32( a)
    fis'8 a, \grace h8 a8.\trill gis32( a)
    \tuplet 3/2 4 { e'8 d cis d[ cis h]
    cis h a } a'[ fis]
    \tuplet 3/2 4 { e d cis d[ cis h] }
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Capricio"
    r8 e cis a
    r e' cis a
    r fis' d a
    a'4. gis8
    a4 r8 a
    a4. gis8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \twofourtime \key a \major \time 2/4 \tempoMarkup "Capricio"
    a8 a a a
    cis cis cis cis
    d d d d
    cis a' h, gis'
    a,4 r8 d
    cis a' h, gis'
  }
}

BassFigures = \figuremode {
%tacet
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
    \new FiguredBass { \BassFigures }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
