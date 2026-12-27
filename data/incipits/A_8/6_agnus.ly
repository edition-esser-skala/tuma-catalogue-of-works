\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r8 e' c'( e,) r d h'( d,)
    r d h'( d,) r c a'( c,)
    r a a'( dis,) r e gis( e)
    r h' d( gis,) r a f( d)
    \appoggiatura c16 h8 a' h,( gis') a c a( e)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r8 c' e( c) r h d( h)
    r h d( h) r a c( a)
    r a a'( dis,) r e h( gis)
    r f' d( f) r e a,( f')
    h,2\trill a8 a' e( c)
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    c'4 c h2
    h4 h h a8 a
    a4 a gis gis
    gis4. gis8 a4 a
    a gis a r
  }
}

SopranoLyrics = \lyricmode {
  A -- gnus De --
  i, qui tol -- lis pec --
  ca -- ta mun -- di:
  Mi -- se -- re -- re
  no -- _ bis.
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    a'4 a f2
    e4 e e e8 e
    e4 d8 dis e4 e
    f4. f8 e4 f
    e2 e4 r
  }
}

AltoLyrics = \lyricmode {
  A -- gnus De --
  i, qui tol -- lis pec --
  ca -- _ ta mun -- di:
  Mi -- se -- re -- re
  no -- bis.
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    e4 e d2
    d4 d c c8 c
    c4 h8[ a] h4 h
    h4. h8 c4 h
    h2 a4 r
  }
}

TenoreLyrics = \lyricmode {
  A -- gnus De --
  i, qui tol -- lis pec --
  ca -- ta mun -- di:
  Mi -- se -- re -- re
  no -- bis.
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    a4 a a2
    gis4 gis a a8 a
    f'4 f e e
    d4. d8 c4 d
    e2 a,4 r
  }
}

BassoLyrics = \lyricmode {
  A -- gnus De --
  i, qui tol -- lis pec --
  ca -- ta mun -- di:
  Mi -- se -- re -- re
  no -- bis.
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    a8-\tutti a a a a a a a
    gis gis gis gis a a a a
    f' f f f e e e e
    d d d d c c d d
    e e e e a,4 r
  }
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

      \new Staff {
        \set Staff.instrumentName = "A"
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics

      \new Staff {
        \set Staff.instrumentName = "T"
        \new Voice = "Tenore" { \dynamicUp \Tenore }
      }
      \new Lyrics \lyricsto Tenore \TenoreLyrics

      \new Staff {
        \set Staff.instrumentName = "B"
        \new Voice = "Basso" { \dynamicUp \Basso }
      }
      \new Lyrics \lyricsto Basso \BassoLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
  >>
}
