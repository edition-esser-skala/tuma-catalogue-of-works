\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r8 g''\p r gis r a r a
    r a r a r gis r gis
    r gis r gis r a r a
    r a r c r dis, r e
    r e r dis r e r e
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r8 e'\p r d r e r c
    r e r d r e r e
    r h r h r e r e
    r c r e r fis, r g
    r fis r fis r g r h
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    e'4^\solo d c c8 e
    a, a16 a gis8 a h4 h
    r e8 gis, a4 a
    r c8 a a4 g8.[ a16]
    \grace g8 fis2\trill e4 r
  }
}

SopranoLyrics = \lyricmode {
  A -- gnus De -- i, qui
  tol -- lis pec -- ca -- ta mun -- di:
  Mi -- se -- re -- re,
  mi -- se -- re -- re
  no -- bis.
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    c4-\solo h a2
    f' e4 e
    d2 c4 c
    a a h2~
    h e8 r g, r
  }
}

BassFigures = \figuremode {
  r4 <6\\>2.
  <7>4 <6> <_+>2
  <4\+ 2> <6>
  r <7 _+>4 <6 4>
  <5 \t> <\t _+>2 <6>4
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
}
