\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 3/2 \tempoMarkup "Andante"
    r4 a''-! a,( a') c,( a')
    r a-! d,( a') h,( gis')
    a e-! f( e) f( e)
    r d-! e( d) e( d)
    c a'-! a,( a') a,( a')
    r a-! fis( a) dis,( a')
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 3/2 \tempoMarkup "Andante"
    r4 a''-! a,( a') c,( a')
    r a-! d,( a') h,( gis')
    a c,-! d( c) d( c)
    r h-! c( h) c( h)
    a a'-! a,( a') a,( a')
    r a-! fis( a) h,( dis)
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    a'1 a2
    a1 gis2
    a4 c d c d c
    h2 c4 h c h
    a2 c e
    e1 dis2
  }
}

SopranoLyrics = \lyricmode {
  Pax ho --
  mi -- ni --
  bus bo -- nae _ vo -- _
  lun -- ta -- _ _ _
  tis, ad -- o --
  ra -- mus
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    e2 f1
    f e2
    e4 e f e f e
    d2 e4 d e d
    c2 e e
    a fis fis
  }
}

AltoLyrics = \lyricmode {
  Pax ho --
  mi -- ni --
  bus bo -- nae _ vo -- _
  lun -- ta -- _ _ _
  tis, be -- ne --
  di -- ci -- mus
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    c1 c2
    h1 h2
    c a1
    a2 gis1
    a2 a c
    c c h
  }
}

TenoreLyrics = \lyricmode {
  Et in
  ter -- ra
  pax ho --
  mi -- ni --
  bus, be -- ne --
  di -- ci -- mus
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    a'2 f e
    d h e
    a, r r
    R1.
    a2 a' g!
    fis a h
  }
}

BassoLyrics = \lyricmode {
  Et in __ _
  ter -- _ ra
  pax,

  lau -- da -- _
  _ _ mus
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 3/2 \tempoMarkup "Andante"
    a'2-\tutti f e
    d h e
    a, \clef tenor a'1
    a2 gis1
    \clef bass a,2 a' g!
    fis a h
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
