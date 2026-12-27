\version "2.24.2"
\include "header.ly"

ClarinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r2 g''4 r
    g r g r
    g r d r
    d r r2
    \pao d4 r c r
  }
}

ClarinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r2 e'4 r
    e r e r
    d r g, r
    g r r2
    d'4 r e, r
  }
}

Timpani = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    r2 c4 r
    c r c r
    g r r2
    g4 r r2
    R1
  }
}

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    c'8(\f e) e([ g)] c g16( f) e( g) a( f)
    g8 g16( f) e( g) a( f) g8 g16( e) e( c) c( c')
    \sbOn \appoggiatura c h g g16.\trill fis64( g) d16.\trill c64( d) h16.\trill a64( h) \sbOff g8([ h)] h([ d)]
    g h16( a) g( h) c( a) h8 h16( a) gis( a) h( a)
    gis( h) h( gis) gis( e) e( h') \sbOn c a a16.\trill gis64( a) e16.\trill d64( e) c16.\trill h64( c) \sbOff
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    c'8(\f e) e([ g)] c e,16( d) c( e) f( d)
    e8 e16( d) c( e) f( d) e8 e16( c) c( g) g( e')
    \sbOn d g g16.\trill fis64( g) d16.\trill c64( d) h16.\trill a64( h) \sbOff g8([ h)] h([ d)]
    g d16( c) h( d) e( c) d8 d16( c) h( c) d( c)
    d2 \sbOn c16 a' a16.\trill gis64( a) e16.\trill d64( e) c16.\trill h64( c) \sbOff
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    c'8([ e)] e([ g)] c,[ e16( d)] c([ e) f( d)]
    e8[ e16( d)] c([ e) f( d)] e2
    d4 r g,8([ h)] h([ d)]
    g[ d16( c)] h([ d) e( c)] d8[ d16( c)] h([ c) d( c)]
    d2 c4 r
  }
}

SopranoLyrics = \lyricmode {
  San -- ctus, san -- _
  _ _ _
  ctus, san -- ctus,
  san -- _ _ _
  _ ctus,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 g'8[ g16( f)] e([ g) a( f)]
    g8[ g16( f)] e([ g) a( f)] g2
    g4 r r2
    h8[ h16( a)] g([ h) c( a)] h8[ h16( a)] gis([ a) h( a)]
    gis2 a4 r
  }
}

AltoLyrics = \lyricmode {
  San -- _
  _ _ _
  ctus,
  san -- _ _ _
  _ ctus
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 c~
    c1
    h4 r r2
    g2 h~
    h4 e e r
  }
}

TenoreLyrics = \lyricmode {
  San --
  ctus,
  san -- _
  _ ctus,
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 c~
    c1
    g4 r r2
    g'2 f!
    e a,4 r
  }
}

BassoLyrics = \lyricmode {
  San --

  ctus,
  san -- _
  _ ctus,
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    c4-\solo r c-\tutti r
    c r c r
    g r g r
    g' r f! r
    e r a, r
  }
}

\score {
  <<
    \new StaffGroup <<
      \new Staff <<
        \set Staff.instrumentName = \markup \center-column { "clno" "1, 2" }
        \partCombine #'(0 . 10) \ClarinoI \ClarinoII
      >>
    >>
    \new Staff {
      \set Staff.instrumentName = "timp"
      \Timpani
    }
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
