\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Allegro"
    d8 d'4 cis8 d g4 fis8
    e a16 d, a' c h8 cis32( h) a16 d8 d,, g'~
    g16 e fis d e4\trill d r
    r8 g,4\p fis8 e fis gis a
    gis gis'32(\f fis) e16 a8 r r2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Allegro"
    r8 a' h e, d h' cis d
    cis d fis, d' e fis32( e) d16 d,8 h'
    a d4 cis8 d4 r
    R1
    r8 h32( a) gis16 cis8 r r2
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    R1*2
    r2 r8 d'4^\solo cis8
    d h cis[ d] cis d d[ cis]
    h4 r8 cis d fis e4
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri --
  e e -- lei -- son, e -- lei --
  son, Chri -- ste e -- "lei -"
}

Organo = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \tempoMarkup "Allegro"
    d8-\solo fis g a h e, a d,
    a' fis16 e d8 g g fis r e16 d
    cis8 d a' a, d fis g a
    h e, a d, a' d, e a
    e d cis a' d, d' cis16 h a gis?
  }
}

BassFigures = \figuremode {
  r8 <6> r2.
  r8 <6>2..
  r2 r8 <6>4.
  r4 <7>2 <7 _+>4
  r8 <4\+> r2 <6>4
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff <<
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
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
